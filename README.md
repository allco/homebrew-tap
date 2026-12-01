# allco/tap

Homebrew formulas for:

- [tdash](https://github.com/allco/tdash): a terminal dashboard of tables, Markdown and charts,
  described in one JSON file.
- [tglab](https://github.com/allco/tglab): a terminal dashboard for GitLab merge requests.
- [tgit](https://github.com/allco/tgit): a terminal git client with a branch tree and a commit
  graph.

```sh
brew install allco/tap/tdash
brew install allco/tap/tglab
brew install allco/tap/tgit
brew upgrade                    # picks up new releases once the formulas here are bumped
```

The formulas install the prebuilt release archives for macOS and Linux (arm64 and amd64).
A Homebrew install doesn't update itself; `brew upgrade` does that.

## Bumping a formula

```sh
scripts/bump.sh tdash v1.4.2    # reads the release's checksums.txt and rewrites Formula/tdash.rb
git commit -am "tdash v1.4.2" && git push
```

tgit's release workflow does this by itself: after each stable release it opens a pull request
here (it needs the `HOMEBREW_TAP_TOKEN` secret in allco/tgit). `Formula/tgit.rb` appears with
tgit's first release.

CI (`.github/workflows/test.yml`) installs and tests every formula on macOS and Linux on each push.
