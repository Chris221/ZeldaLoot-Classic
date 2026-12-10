// Every translation in Locale/ must define exactly the keys ZL_enUS.lua does.
// ZL_enUS.lua loads first as the fallback, so a missing key would quietly show
// English in that locale; this fails instead so it gets translated.
// Run by build.js and by the Package and Release workflows:
//   node tools/check-locales.js
const fs = require('fs');
const path = require('path');

function checkLocaleKeys(localeDir = path.join(__dirname, '..', 'Locale')) {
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

module.exports = checkLocaleKeys;

if (require.main === module) checkLocaleKeys(process.argv[2]);
