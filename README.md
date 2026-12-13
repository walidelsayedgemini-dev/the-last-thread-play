# الخيط الأخير — Play

[العب الخيط الأخير](https://walidelsayedgemini-dev.github.io/the-last-thread-play/) — لعبة تحقيق مصرية في أبيس والإسكندرية.

This repository hosts the production files for the playable release. The editable game lives in [the-last-thread](https://github.com/walidelsayedgemini-dev/the-last-thread/tree/ux/investigation-first-thread); `SOURCE_COMMIT` identifies the exact revision used. The original game's deployment and source branches are independent of this site.

## Updating this address

1. Test and commit the next version in the source repository. Put its full commit SHA in `SOURCE_COMMIT` here.
2. With Node 22.12+ (22.x), pnpm 10.18.0, Git and Python 3 installed, run `bash tools/build.sh`. For a local checkout, pass its path as the first argument. The script builds with the upstream lockfile; `tools/pages-isolation.patch` keeps browser saves and game caches separate from other games on the shared GitHub Pages hostname.
3. Review the resulting `docs/`, commit it alongside `SOURCE_COMMIT`, and push `main`. Then run `git push origin "$(git subtree split --prefix=docs HEAD)":refs/heads/gh-pages`. GitHub Pages serves the root of `gh-pages`; the split publishes only the built files. Updating the site does not require a running Manus session.

Progress is stored in the player's browser. To bring a profile from another address, use the game's export/import feature. To roll back, revert the release commit on `main` and repeat step 3. The public URL stays the same.
