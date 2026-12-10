/**
 * ZeldaLoot Classic Build Script
 * By: Chris Siena (Chris221)
 * Site: https://ChrisSiena.com/
 * 
 * This script was written for my ZeldaLoot Classic zip-file compiling.
 * Normally working on windows this isn't needed due to not adding extras
 * to the .zip file on creation. Mac unfortunately does not do that..
 * Apple decided to add stupid files like .DS_Store in every folder which
 * serves 0 purpose. They also add __MACOSX folders which seem to just be
 * metadata? either way normal zips are supported and should be the normal
 * 
 * So here we are...
 */
const JSZip = require('jszip');
const path = require('path');
const fs = require('fs');

//Setup for Zip
const zip = new JSZip()
const base = zip.folder("ZeldaLoot_Classic");
const rootDirectoryPath = path.join(__dirname, '');

//Addon Data
const version = fs.readFileSync("ZeldaLoot_Classic.toc").toString().match(/## Version: ([0-9.]+)/)[1];

function getFlavorMetadata(tocFile, flavor) {
  const content = fs.readFileSync(tocFile).toString();
  const interfacePattern = /## Interface: (\d+)(?:, (\d+))?(?:, (\d+))?(?:, (\d+))?(?:, (\d+))?(?:, (\d+))?/;
  return [
    ...content.match(interfacePattern).map((x, index) => index > 0 ? parseInt(x) : null),
  ].filter(x => x).map(interface => ({ flavor: interface >= 38000 && interface < 39000 ? 'titan' : flavor, interface }));
}

const dir = 'build/';
const file_name = `ZeldaLoot_Classic_v${version}.zip`;

//For release
var release_data = {
  releases: [
    {
      name: "ZeldaLoot Classic",
      version: `v${version}`,
      filename: file_name,
      nolib: false,
      metadata: [
        getFlavorMetadata("ZeldaLoot_Classic_Vanilla.toc", "classic"),
        getFlavorMetadata("ZeldaLoot_Classic_TBC.toc", "bcc"),
        getFlavorMetadata("ZeldaLoot_Classic_Wrath.toc", "wrath"),
        getFlavorMetadata("ZeldaLoot_Classic_Cata.toc", "cata"),
        getFlavorMetadata("ZeldaLoot_Classic_Mists.toc", "mists"),
        getFlavorMetadata("ZeldaLoot_Classic_Mainline.toc", "mainline"),
        getFlavorMetadata("ZeldaLoot_Classic_Camelot.toc", "forever")
      ].flat().sort((a, b) => a.interface - b.interface)
    }
  ],
};

//For Zip
const folderPaths = [
  'Locale',
  'Media',
  'Sounds/Sets/ALTTP',
  'Sounds/Sets/OOT',
  'Sounds/Sets/TP',
];

var removeList = [
  //Remove Random Files
  '[]',
  '.DS_Store',
  'IN_GAME_TESTING.md',
  //Remove Git Files
  '.gitignore',
  '.github',
  '.git',
  //Remove Node Files
  'node_modules',
  'package-lock.json',
  'package.json',
  'build.js',
  //Remove Folders
  'Old Sounds',
  'Sounds',
  'Locale',
  'Media',
  'Images',
  'build',
];

//Locale check: every translation must define exactly the keys English does.
//ZL_enUS.lua loads first as the fallback, so a missing key would quietly show
//English in that locale; fail the build instead so it gets translated.
function checkLocaleKeys() {
  const localeDir = path.join(rootDirectoryPath, 'Locale');
  const keysOf = (file) => new Set(
    [...fs.readFileSync(path.join(localeDir, file), 'utf8').matchAll(/^\s*(ZL_[A-Za-z0-9_]+)\s*=/gm)]
      .map(m => m[1])
  );
  const english = keysOf('ZL_enUS.lua');
  const problems = [];

  fs.readdirSync(localeDir)
    .filter(f => /^ZL_[a-z]{2}[A-Z]{2}\.lua$/.test(f) && f !== 'ZL_enUS.lua')
    .forEach(f => {
      const keys = keysOf(f);
      const missing = [...english].filter(k => !keys.has(k));
      const extra = [...keys].filter(k => !english.has(k));
      if (missing.length) problems.push(`${f} is missing: ${missing.join(', ')}`);
      if (extra.length) problems.push(`${f} has keys English lacks: ${extra.join(', ')}`);
    });

  if (problems.length) {
    console.error('Locale keys do not match ZL_enUS.lua:\n  ' + problems.join('\n  '));
    process.exit(1);
  }
  console.log(`Locale keys OK (${english.size} keys)`);
}

checkLocaleKeys();

//Script - Zip
new Promise(res => fs.readdir(rootDirectoryPath, (err, files) => {
  var list = [];

  if (err) {
    return console.error('Unable to scan directory: ' + err);
  }

  files.forEach((file) => {
    list.push(file);
  });

  res(list);
}))
  .then(list => list.filter(x => !removeList.includes(x)).filter(x => x))
  .then(list => {
    console.log('Found under root', list.length, list);

    list.forEach(f => {
      let data = fs.readFileSync(f);
      base.file(f, data);
    });
  })
  .then(async () => {
    await Promise.all(folderPaths.map(f_path =>
      new Promise(res => fs.readdir(rootDirectoryPath + '/' + f_path, (err, files) => {
        var list = [];

        if (err) {
          return console.error('Unable to scan directory: ' + err);
        } 

        files.forEach((file) => {
          list.push(file);
        });

        res(list);
      }))
      .then(list => list.filter(x => !removeList.includes(x)).filter(x => x))
      .then(list => {
        console.log('Found under', f_path, list.length, list);

        list.forEach(async f => {
          let data = await fs.readFileSync(rootDirectoryPath + '/' + f_path + '/' + f);
          await base.file(f_path + '/' + f, data, { createFolders: true });
        });
      })
    ))
  })
  .then(async () => {
    if (!fs.existsSync(dir)){
      fs.mkdirSync(dir);
    }

    await zip.generateNodeStream({ type: 'nodebuffer', streamFiles: true ,compression: "DEFLATE", compressionOptions: { level: 9 } })
      .pipe(fs.createWriteStream(dir + file_name))
      .on('finish', () => console.log(`${file_name} saved!`))

    await fs.writeFile(dir + 'release.json', JSON.stringify(release_data, null, 2), (err) => {
      if (err) return console.error(err);

      console.log('release.json saved!');
    });
  })
  .catch(err => console.error(err));