---
name: zedp-update
description: Rebase ZedP onto a stable Zed release and retire patches already included upstream.
---

In the Zed checkout, inspect status and worktrees. Track missing local `zedp/main` and `zedp/branding` branches from origin. Verify that `zedp/branding` is the first patch on `zedp/main` above a stable release. Its parent is the old base.

Fetch the requested upstream tag or the highest numeric `vX.Y.Z` tag, excluding prereleases. Stop if already current.

On a temporary branch from `zedp/main`, run `git rebase --no-update-refs --onto <new-tag> zedp/branding^`. Review conflict resolutions and compare the series with `git range-diff zedp/branding^..zedp/main <new-tag>..HEAD`. Keep branding first. Confirm the new release provides the behavior of each retired patch.

Run `cargo test --locked -p paths --test zedp -p release_channel --lib`, affected tests and `cargo check --locked -p zed`. Only after success, move `zedp/branding` to the rebased branding commit and `zedp/main` to the tested tip. Preserve other branches and local edits. Remove the temporary branch, report any adapted or retired patches and leave publication separate.
