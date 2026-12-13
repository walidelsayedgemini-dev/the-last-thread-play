# الخيط الأخير — Play

[العب الخيط الأخير](https://walidelsayedgemini-dev.github.io/the-last-thread-play/) — لعبة تحقيق مصرية في أبيس والإسكندرية.

This repository hosts the production files for the playable release. The editable game lives in [the-last-thread](https://github.com/walidelsayedgemini-dev/the-last-thread/tree/ux/investigation-first-thread); `SOURCE_COMMIT` identifies the exact revision used. The original game's deployment and source branches are independent of this site.

## Updating this address

1. Test and commit the next version in the source repository. Put its full commit SHA in `SOURCE_COMMIT` here.
2. With Node 22.12+ (22.x), pnpm 10.18.0, Git and Python 3 installed, run `bash tools/build.sh`. For a local checkout, pass its path as the first argument. The script builds with the upstream lockfile; `tools/pages-isolation.patch` keeps browser saves and game caches separate from other games on the shared GitHub Pages hostname.
3. Review the resulting `docs/`, commit it alongside `SOURCE_COMMIT`, then push this hosting repository's `main`. GitHub Pages serves `main:/docs`. Updating this repository does not require a running Manus session.

Progress is stored in the player's browser. To bring a profile from another address, use the game's export/import feature. A normal Git revert of a release commit restores the prior site files at the same URL.
