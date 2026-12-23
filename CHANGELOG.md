# Changelog

All notable changes to this project will be documented in this file.

## v0.7.1

Internal 1

### Internal

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-tooling-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-tooling-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-tooling-light.png" alt="Tooling" height="18" align="texttop" /></picture> Upgrade Luau toolchain, CI action pins, and workspace packages, and replace Selene with CodeQuality linting. ([#82](https://github.com/flipbook-labs/flipbook-cli/pull/82))

## v0.7.0

Features 5 · Changes 4 · Fixes 1 · Dependencies 4 · Internal 7

### Features

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-comment-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-comment-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-comment-light.png" alt="Comment" height="18" align="texttop" /></picture> Add `--launch-data` to include launch data in storybook preview links. ([#70](https://github.com/flipbook-labs/flipbook-cli/pull/70))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-comment-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-comment-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-comment-light.png" alt="Comment" height="18" align="texttop" /></picture> Customize Storybook preview comments with experience thumbnails and URL template placeholders. ([#61](https://github.com/flipbook-labs/flipbook-cli/pull/61))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-comment-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-comment-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-comment-light.png" alt="Comment" height="18" align="texttop" /></picture> Show Storybook preview links as buttons, with a footer naming the commit and run. ([#77](https://github.com/flipbook-labs/flipbook-cli/pull/77))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-cli-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-cli-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-cli-light.png" alt="CLI" height="18" align="texttop" /></picture> Add `generate`, which draws the preview comment's buttons as light and dark images to commit to your repository. ([#74](https://github.com/flipbook-labs/flipbook-cli/pull/74))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-comment-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-comment-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-comment-light.png" alt="Comment" height="18" align="texttop" /></picture> Show a QR code in Storybook preview comments so reviewers can scan it to join the preview on their phone. ([#76](https://github.com/flipbook-labs/flipbook-cli/pull/76))

<details>
<summary>Details</summary>

The default comment puts the QR code in a collapsed "Preview on mobile" section. Custom templates can place it with the `{{qrCodeUrl}}` and `{{qrCodeMarkdown}}` placeholders.

</details>

### Changes

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-packages-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-packages-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-packages-light.png" alt="Packages" height="18" align="texttop" /></picture> Upgrade the runtime dependencies: FlipbookBatteries `v0.9.0` → `v0.12.0` and Lute `v1.0.1-nightly.20260521` → `v1.0.1-nightly.20260701`. ([#70](https://github.com/flipbook-labs/flipbook-cli/pull/70))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-light.png" alt="Release" height="18" align="texttop" /></picture> Release automation reads the public Flipbook Backend App Client ID from an organization variable. ([#70](https://github.com/flipbook-labs/flipbook-cli/pull/70))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-light.png" alt="Release" height="18" align="texttop" /></picture> Releases are now handled by the changewrite action, which bundles the whole release lifecycle into a single workflow step. ([#70](https://github.com/flipbook-labs/flipbook-cli/pull/70))

<details>
<summary>Details</summary>

The action covers the gate, draft, attach, publish, and version-bump PR steps, replacing the bespoke `release` command and its multi-job workflow.

</details>

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-deploy-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-deploy-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-deploy-light.png" alt="Deploy" height="18" align="texttop" /></picture> Publish places and run Luau Execution tasks through the typed OpenCloud clients. ([#78](https://github.com/flipbook-labs/flipbook-cli/pull/78))

### Fixes

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-light.png" alt="Release" height="18" align="texttop" /></picture> Package the Windows binary in releases by installing `zip` on the Windows runner. ([#70](https://github.com/flipbook-labs/flipbook-cli/pull/70))

### Dependencies

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-contributing-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-contributing-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-contributing-light.png" alt="Contributing" height="18" align="texttop" /></picture> Consume the shared AgentSkills library `v0.3.0` as a dev dependency, with `AGENTS.md` and `CLAUDE.md` routing agents to it. ([#70](https://github.com/flipbook-labs/flipbook-cli/pull/70))

<details>
<summary>Details</summary>

The library installs into `~/.loom/store` for agents to read but is not bundled into the binary.

</details>

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-contributing-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-contributing-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-contributing-light.png" alt="Contributing" height="18" align="texttop" /></picture> Upgrade AgentSkills `v0.3.0` → `v0.4.0`. ([#70](https://github.com/flipbook-labs/flipbook-cli/pull/70))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-packages-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-packages-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-packages-light.png" alt="Packages" height="18" align="texttop" /></picture> Build on Lute `1.0.1-nightly.20261117` with dependencies in `pkg.luau` vendored into `.lpm/`. ([#70](https://github.com/flipbook-labs/flipbook-cli/pull/70))

<details>
<summary>Details</summary>

Load `.env` with FlipbookBatteries `v0.13.1` in place of lute-dotenv.

</details>

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-light.png" alt="Release" height="18" align="texttop" /></picture> Upgrade the changewrite action and CLI `v0.5.0` → `v0.6.0`. ([#70](https://github.com/flipbook-labs/flipbook-cli/pull/70))

<details>
<summary>Details</summary>

The CI changelog check now fetches full git history so `require-entry` can compare the branch against its base.

</details>

### Internal

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-ci-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-ci-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-ci-light.png" alt="CI" height="18" align="texttop" /></picture> Build the macOS, Linux, and Windows binaries on every pull request. ([#70](https://github.com/flipbook-labs/flipbook-cli/pull/70))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-light.png" alt="Release" height="18" align="texttop" /></picture> Upgrade the Changewrite release action to `v0.7.0` and adopt its `publish-lock` check. ([#70](https://github.com/flipbook-labs/flipbook-cli/pull/70))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-light.png" alt="Release" height="18" align="texttop" /></picture> Configure Changewrite kinds so release notes show where each change landed, and collapse the Dependencies and Internal sections. ([#70](https://github.com/flipbook-labs/flipbook-cli/pull/70))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-docs-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-docs-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-docs-light.png" alt="Docs" height="18" align="texttop" /></picture> Rewrite the README around installing and running the CLI, and move the development setup into CONTRIBUTING.md. ([#70](https://github.com/flipbook-labs/flipbook-cli/pull/70))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-packages-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-packages-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-packages-light.png" alt="Packages" height="18" align="texttop" /></picture> Move to Changewrite v0.16.0 and AgentSkills v0.9.0. ([#70](https://github.com/flipbook-labs/flipbook-cli/pull/70))

<details>
<summary>See 2 more</summary>

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-release-light.png" alt="Release" height="18" align="texttop" /></picture> Upgrade the Changewrite release actions and CLI to `v0.12.0`. ([#70](https://github.com/flipbook-labs/flipbook-cli/pull/70))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-tooling-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-tooling-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/flipbook-cli/main/.changes/assets/kind-tooling-light.png" alt="Tooling" height="18" align="texttop" /></picture> Move the CLI into a Lute package workspace member, `workspace/flipbook-cli`. ([#73](https://github.com/flipbook-labs/flipbook-cli/pull/73))

</details>

## v0.6.0

### Changes

- Automate release publishing and preview release notes in the publish PR (#44) ([d8bf232](https://github.com/flipbook-labs/flipbook-cli/commit/d8bf232bbf104285eb579e1ca23f61b413d849fb))



## v0.5.0

### Changes

- Restore create-pull-request action; strip prepare-pr to file edits + JSON output (#41) ([8ff110b](https://github.com/flipbook-labs/flipbook-cli/commit/8ff110b48c07bd0285ab86c95797384b4060e462))

- Update README for correctness and remove the yank command (#42) ([b93dae6](https://github.com/flipbook-labs/flipbook-cli/commit/b93dae6c69d5550bcfdd3c0c80309928f50c2385))

- Explain the likely cause when publishing returns 409 Conflict (#40) ([da2f3be](https://github.com/flipbook-labs/flipbook-cli/commit/da2f3be322594c5e34713bb0ae5a643f21e58503))

- Add `flipbook-cli release` subcommands for the release lifecycle (#38) ([6976536](https://github.com/flipbook-labs/flipbook-cli/commit/6976536b7a9d01df521c6ba310be902d2accef1a))



## v0.4.0

### Changes

- Fix broken release (#35) ([bb04a32](https://github.com/flipbook-labs/flipbook-cli/commit/bb04a321a6c7472762bd36691a50e978b9245c99))

- Generate release notes for just the current release (#34) ([3936620](https://github.com/flipbook-labs/flipbook-cli/commit/3936620af5ef92d25d5b9801d9dbcd1c52128208))



## v0.3.0

### Changes

- Run StyLua on the codebase (#31) ([5a9d599](https://github.com/flipbook-labs/flipbook-cli/commit/5a9d5993ac0b550d420c51324e1e06e31ac01880))

- Tag the publish commit instead of whatever tripped the gate (#32) ([dfd8cdc](https://github.com/flipbook-labs/flipbook-cli/commit/dfd8cdc08ea2b9b8b00b8a11d15a4d26ad891cb6))

- Inject Flipbook via Open Cloud binary input instead of a Rojo overlay (#30) ([026246a](https://github.com/flipbook-labs/flipbook-cli/commit/026246ab01e5f8df1602871d4c384a9405d97a0e))



## v0.2.0

### Changes

- Harden the release workflow gate and tolerate Windows build failures (#26) ([a2dd889](https://github.com/flipbook-labs/flipbook-cli/commit/a2dd8892fa1686905319132a01836935670061dd))

- Finish up the `comment` command so we can use it in Flipbook (#24) ([de52c3a](https://github.com/flipbook-labs/flipbook-cli/commit/de52c3a1f612414002dabaf69f51eb9f31575824))

- Skip publish tag push when tag already exists on origin (#23) ([628f85a](https://github.com/flipbook-labs/flipbook-cli/commit/628f85a88e966aa1a498c7dc2f87b5613bfc598b))

- Try and fix the release workflow yet again (#21) ([48fb606](https://github.com/flipbook-labs/flipbook-cli/commit/48fb606a1aee643b2781fef8f4d9e428f23798c6))



## v0.1.0

### Changes

- Fix release automation (#17) ([de234d5](https://github.com/flipbook-labs/flipbook-cli/commit/de234d5d92c1c5340e8fdf2c910f5c44e02a4626))

- Fix the PR release creation workflow (#14) ([075cccd](https://github.com/flipbook-labs/flipbook-cli/commit/075cccde28b55a10d58aa788b93f5204b47d6420))

- Add release PR automation with git-cliff (#12) ([c4b1851](https://github.com/flipbook-labs/flipbook-cli/commit/c4b1851ef228a0e9082ce621c896a76575b8de8f))

- Add cross-platform release workflow (#9) ([0086d29](https://github.com/flipbook-labs/flipbook-cli/commit/0086d2941e01487d890d6f92b332b8f656643e02))

- Get deployments working (#5) ([bba94d6](https://github.com/flipbook-labs/flipbook-cli/commit/bba94d62d82b8d495a5e71c7973a81203f57cf7a))

- Fix arguments getting parsed twice (#10) ([25b19c8](https://github.com/flipbook-labs/flipbook-cli/commit/25b19c849ac648b2434e29d5053a7cfa9d670326))

- Organize HTTP helpers under requests/ with Async naming (#7) ([5730697](https://github.com/flipbook-labs/flipbook-cli/commit/5730697fee77bad534dda10cc73e121867b69801))

- Build help text from data, not docstrings (#3) ([6848064](https://github.com/flipbook-labs/flipbook-cli/commit/6848064c1f0a8dc95b9eda479987f5c4ed18f217))

- Display help for malformed commands (#2) ([0652674](https://github.com/flipbook-labs/flipbook-cli/commit/06526748c7fa5a2d977090df6c4ace5781de35c7))

- Bump lute version (#1) ([7f6137f](https://github.com/flipbook-labs/flipbook-cli/commit/7f6137ff11e6f81e83159a649b919883c865fbe5))

- Remove another leftover env var ([923f99f](https://github.com/flipbook-labs/flipbook-cli/commit/923f99f99e6aba73118792c79bb115d9ff82bb07))

- Update formatting across commands ([efdece8](https://github.com/flipbook-labs/flipbook-cli/commit/efdece87303f5e7a5d284616aa663e04d9734de1))

- Rename startPlaceId variable to placeId ([b50d9af](https://github.com/flipbook-labs/flipbook-cli/commit/b50d9aff37324f111957ca1b2bfbccb567a3ea56))

- Hoist up constants ([87117bc](https://github.com/flipbook-labs/flipbook-cli/commit/87117bc2e54d02a2d2b386fc3458bcd4aba7edef))

- Remove extraneous environment variables ([14e3131](https://github.com/flipbook-labs/flipbook-cli/commit/14e3131035bbb3b1cc58adc022ea489ce5c26eb9))

- Update README ([bd10b20](https://github.com/flipbook-labs/flipbook-cli/commit/bd10b203c1f01189eecb4f8b15080ecb3426f768))

- Update comment command to resolve place by name ([82e03d8](https://github.com/flipbook-labs/flipbook-cli/commit/82e03d803705a588a51a5b0d5c070bb74a81f3ec))

- Replace prune command with yank ([854c73d](https://github.com/flipbook-labs/flipbook-cli/commit/854c73d334b222d5a7adba53fdb3ccae571b82e6))

- Refactor deploy to Open Cloud publish model ([7ca506c](https://github.com/flipbook-labs/flipbook-cli/commit/7ca506ca62d164bae110d0cd192e2c948f39e85d))

- Give a home to project constants ([c57dbac](https://github.com/flipbook-labs/flipbook-cli/commit/c57dbac8a61b0a5460f340727bafb65fc1cdf6f4))

- Fill out basics for publicizing ([aef1dc6](https://github.com/flipbook-labs/flipbook-cli/commit/aef1dc6622216e67080b73f6d0773b88cd475904))

- Bundle up dependencies when compiling ([d925160](https://github.com/flipbook-labs/flipbook-cli/commit/d9251607b647e9d22bb33bdbe1a6a5f4482c1715))

- Add CI workflow and refactor deployment commands for flipbook-cli ([5b3b5ac](https://github.com/flipbook-labs/flipbook-cli/commit/5b3b5ac63fe9f8dcb71f09815acb48aabebb35eb))

- Initial commit ([940f691](https://github.com/flipbook-labs/flipbook-cli/commit/940f69186520dafb5a3ab4819cfa7b094a8ef38b))
