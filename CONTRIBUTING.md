# Contributing

## Release

1. Bump `## Version:` in all eight `ZeldaLoot_Classic*.toc` files and in `package.json`, and add a section to both `CHANGELOG.md` and the **Changes** list in `README.md` (the README doubles as the CurseForge description). Merge that to `main`.
2. Tag the merge commit with an annotated tag and push it:

       git tag -a v2.5.0 -m "ZeldaLoot Classic 2.5.0"
       git push origin v2.5.0

The tag starts `.github/workflows/release.yml`. The [BigWigs packager](https://github.com/BigWigsMods/packager) zips the addon as `ZeldaLoot_Classic/` (rules in `.pkgmeta`), creates the GitHub release with `ZeldaLoot_Classic-v2.5.0.zip` and `release.json`, and uploads the zip to CurseForge, Wago and WoWInterface with this version's section of `CHANGELOG.md` as its changelog. `tools/release-notes.sh` pulls that section out first, and stops the release if the tag doesn't match `## Version:`, the eight TOCs disagree on `## Version:`, or `CHANGELOG.md` has no `### Changes in <version>` section. A tag containing `beta` or `alpha` goes out as that release type. Each upload needs its repository secret, or that site is skipped: `CF_API_TOKEN` (from curseforge.com/account/api-tokens), `WAGO_API_TOKEN` (from your Wago account) and `WOWI_API_TOKEN` (from your WoWInterface account). The project IDs are the TOCs' `X-Curse-Project-ID`, `X-Wago-ID` and `X-WoWI-ID`.

The packager reads each TOC's game version from its `## Interface:` line. `ZeldaLoot_Classic_Wrath.toc` carries the Titan Reforged interface (3.80.x), so it is uploaded as Titan; `ZeldaLoot_Classic_Camelot.toc` (1.60.x) is uploaded as WoW Forever.

The packager uploads files only: it never changes the project description on CurseForge, Wago or WoWInterface. When the README changes in a way players should see, paste it into each site's description by hand.

Every pull request runs the packager as a dry run (`.github/workflows/package.yml`): the log lists the zip's contents and the zip is kept as a build artifact. You can also start it by hand from the Actions tab.

`npm run build` still builds `build/ZeldaLoot_Classic_v<version>.zip` and `build/release.json` locally, for testing a build by hand.

A daily GitHub Action (`.github/workflows/update-interface.yml`) opens a pull request when Blizzard's live or PTR versions move past the `## Interface:` lines. Test in-game before merging it into a release.
