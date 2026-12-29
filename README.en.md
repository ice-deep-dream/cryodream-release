<p align="center"><a href="README.md">简体中文</a> · <strong>English</strong></p>

![cryodream Release · A commit, a packaged release and a verified download](docs/cover.svg)

<p align="center">
  <a href="https://github.com/ice-deep-dream/cryodream-release/releases/latest/download/cryodream-release.zip"><strong>Download the skill</strong></a>
  · <a href="references/standard.md">Full standard in Chinese</a>
  · <a href="assets/hooks/">Git hooks</a>
  · <a href="https://github.com/ice-deep-dream/cryodream-release/releases">Releases</a>
</p>

# cryodream-release

The last step in shipping a tool is to **download it from the public page and follow your own instructions**.

Use the checklist yourself, give the skill to an agent, or take just the Git hooks. The three parts work independently.

| Goal | Start here | What you get |
| --- | --- | --- |
| Prepare an open-source project | [Release standard v1.0, in Chinese](references/standard.md) | A review of public files, bilingual docs, licensing, packaging and verification |
| Work with an agent | [Skill archive](https://github.com/ice-deep-dream/cryodream-release/releases/latest/download/cryodream-release.zip) · [Agent instructions](SKILL.md) | A read-only review, a local package or an authorized GitHub release |
| Make commits consistent | [Native Git hooks](assets/hooks/) | Automatic emoji for 18 types and a final check before each commit |

## Try a read-only review

Extract the ZIP and put the entire `cryodream-release` folder in your agent’s skills directory. For Codex, you can use `~/.codex/skills/`. Other agents can read the included `SKILL.md` directly. Keep the adjacent resource folders intact. The skill instructions are written in Chinese.

Open a project and ask your agent to do the following.

> Use $cryodream-release to review this project. Which files should stay private? Can a new user run the first example from the README? Rank issues by impact and show the evidence and suggested fixes. Report in English. Do not change files or upload anything.

Expect file locations, missing deliverables and a list of things the agent could not verify. To go further, ask for a local package or specify the repository, version and visibility for publication. Installing the skill leaves Git settings and remotes untouched.

## The release checklist

1. **Select what ships.** Check the target account, history, staged files, metadata and asset rights. Exclude secrets and private material. Use the `cryodream-` prefix for new personal projects.
2. **Show a real outcome.** Lead with a cover, a working example and a download. Keep the Chinese and English pages in sync. Include accurate credits, license and notices.
3. **Prepare one version.** Use `master` for stable versions and `develop` for integration in new projects. Respect existing branch conventions. Package the actual deliverable and link the tag to its source commit.
4. **Verify as a visitor.** Open both pages, download the assets, compare SHA-256 digests, then follow the quick start in a clean directory. Report any checks that remain open.

## Choose a useful README visual

If readers need to know where to return after a review, show the loop in a diagram. If they need to find a button, show a screenshot. For one command, the actual output often says enough.

The ZIP follows the latest published release. To try the latest visual guidance, have the agent read [SKILL.md](SKILL.md) and the [standard](references/standard.md) in this checkout. With [cryodream-illustrated-flow](https://github.com/ice-deep-dream/cryodream-illustrated-flow/blob/main/README.en.md) installed, try the request below. The release workflow also works with plain steps and tables.

> Use $cryodream-release to prepare Chinese and English READMEs. Pick a reproducible example. If readers need to compare paths, use $cryodream-illustrated-flow to show where the paths meet and where revisions go. Keep the edits local.

[View the podcast diagram](https://github.com/ice-deep-dream/cryodream-illustrated-flow/blob/main/docs/podcast.en.svg) · [Download the interactive version](https://github.com/ice-deep-dream/cryodream-illustrated-flow/releases/latest/download/podcast.en.html)

## Optional Git hooks

```text
feat: add offline export    →  ✨ feat: add offline export
fix: handle empty titles    →  🐛 fix: handle empty titles
release: publish v1.0.0     →  🎉 release: publish v1.0.0
```

Write a lowercase type, a colon, one space and a subject. The hooks add the emoji before the editor opens and validate the final title after editing. A matching emoji stays in place. The body and trailers are preserved. Unknown types, empty subjects, mismatched emoji and scoped types such as `feat(core)` are rejected. Edit automatic merge and revert subjects to use `merge: …` or `revert: …`.

<details>
<summary>All 18 types</summary>

| | | |
| --- | --- | --- |
| 📦 init | ✨ feat | 🐛 fix |
| 🎨 style | ⚡️ perf | 🛠️ refactor |
| ✅ test | 🔧 chore | 📝 docs |
| ⚙️ workflow | 🔨 build | 🚀 ci |
| ⏪️ revert | 🚧 wip | 🎉 release |
| 🧩 deps | 🔀 merge | 🔄 sync |

</details>

From the repository root, find the current hook path and inspect any existing hooks.

```sh
git config --show-origin --get core.hooksPath
git rev-parse --git-path hooks
```

Keep existing Husky or team hooks in place. For a repository with no active hooks, put [assets/hooks](assets/hooks/) at the same relative path in the repository and run the following from its root. Use Git Bash on Windows.

```sh
chmod +x assets/hooks/prepare-commit-msg assets/hooks/commit-msg
git config --local core.hooksPath assets/hooks
```

Only Git and a POSIX shell are needed. This setting applies to one clone. If you had no previous local setting, undo it with `git config --local --unset core.hooksPath`. Local checks can be skipped. Remote enforcement requires a separate check. [Git hooks documentation](https://git-scm.com/docs/githooks)

---

Designed and maintained by **[cryodream](https://github.com/ice-deep-dream)**.<br>
**Codex / GPT** assisted with implementation, illustration, verification and documentation.<br>
Released under the [Apache License 2.0](LICENSE). **The MIT License does not apply.** See [NOTICE](NOTICE) for attribution.
