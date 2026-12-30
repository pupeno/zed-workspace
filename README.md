# Pablo's Zed workspace

This workspace is for contributing to [Zed](https://github.com/zed-industries/zed) and maintaining [ZedP](https://github.com/pupeno/zed/tree/zedp/main), my fork of stable Zed.

## Work overview

### Open pull requests

- [#63034](https://github.com/zed-industries/zed/pull/63034) preserves Docker exec argument boundaries for lifecycle commands, fixing [#62964](https://github.com/zed-industries/zed/issues/62964) and its duplicate [#63033](https://github.com/zed-industries/zed/issues/63033).

### Actioned pull requests

- [#63827](https://github.com/zed-industries/zed/pull/63827) merged. Embedding remote server assets in local debug builds fixed [#63828](https://github.com/zed-industries/zed/issues/63828).

### Open issues

- [#61691](https://github.com/zed-industries/zed/issues/61691) Dev container features ignore `installsAfter`, which can break the build.

### Closed issues

- [#63828](https://github.com/zed-industries/zed/issues/63828) Local debug builds failed to connect to dev containers, SSH or WSL. Fixed by [#63827](https://github.com/zed-industries/zed/pull/63827).
- [#63033](https://github.com/zed-industries/zed/issues/63033) Lifecycle commands lost argument boundaries. Closed as a duplicate of [#62964](https://github.com/zed-industries/zed/issues/62964).

## Initial setup

With Git and Python 3 installed on the host, clone the workspace and set up the `zed/` checkout.

```bash
mkdir zed
git clone https://github.com/pupeno/zed-workspace.git zed/workspace
./zed/workspace/setup_third_party_workspace.py
```

Open the outer `zed/` directory in your editor and reopen it in its dev container.

## Development

In each dev container shell, enter the source checkout.

```bash
cd /workspaces/zed/zed
```

Build or rebuild the current branch.

```bash
cargo build
```

Run the current branch.

```bash
cargo run
```

### Maintaining ZedP

`zedp/branding` points to the first commit after the stable Zed release. It gives ZedP its own identity and data directories. `zedp/main` includes that commit and all my changes awaiting upstream releases.

- Switch to the fork with `git switch zedp/main`. Commit directly or squash-merge PRs, keeping one logical change per commit.
- To contribute upstream, cherry-pick the change onto a new branch from `upstream/main`.
- Run [`$zedp-update`](.agents/skills/zedp-update/SKILL.md) to rebase both branches onto stable Zed, retire patches already included upstream and test the result.

After running the checks below, push everyday changes from the Zed checkout.

```bash
git push origin zedp/main
```

After a rebase, review the remote changes before pushing both branches together. **This rewrites the remote history of both ZedP branches.**

```bash
git push --atomic --force-with-lease origin zedp/branding zedp/main
```

## Tests and checks

Check the editor without linking it.

```bash
cargo check --locked -p zed
```

Run all workspace tests.

```bash
cargo test --workspace
```
