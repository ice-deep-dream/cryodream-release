<p align="center"><strong>简体中文</strong> · <a href="README.en.md">English</a></p>

![cryodream Release · 从提交记录到装箱，再到下载验收](docs/cover.svg)

<p align="center">
  <a href="references/standard.md"><strong>阅读发布标准</strong></a>
  · <a href="https://github.com/ice-deep-dream/cryodream-release/releases/latest/download/cryodream-release.zip">下载 Skill</a>
  · <a href="assets/hooks/">查看 Git 钩子</a>
  · <a href="https://github.com/ice-deep-dream/cryodream-release/releases">版本记录</a>
</p>

# cryodream-release

把一个私下好用的工具交给陌生人，最后一步是**自己从公开页面下载一次，照着说明用起来**。

这套 GitHub 发布标准覆盖从挑选公开文件到验收安装包的全过程。你可以自己照着清单做，也可以把它交给智能体。随包提供的 Git 提交钩子能单独使用。

| 你想做什么 | 从这里开始 | 得到什么 |
| --- | --- | --- |
| 自己准备开源 | [发布标准 v1.0](references/standard.md) | 公开边界、双语首页、许可、版本与验收清单 |
| 交给智能体 | [安装包](https://github.com/ice-deep-dream/cryodream-release/releases/latest/download/cryodream-release.zip) · [执行说明](SKILL.md) | 按要求审查、准备本地包或发布到指定仓库 |
| 统一提交记录 | [原生 Git 钩子](assets/hooks/) | 18 种类型，自动加图标，拒绝格式错误的标题 |

## 第一次试用，先做一次只读审查

解压 ZIP，将整个 `cryodream-release` 文件夹放进智能体的技能目录。Codex 可用 `~/.codex/skills/`。其他智能体也可以直接读取解压后的 `SKILL.md`，请保留相邻的资源目录。

打开一个准备发布的项目，发给智能体这段话。

> 用 $cryodream-release 审查当前项目。哪些文件不能公开？新用户能按首页说明跑通第一个例子吗？按影响排序，列出证据和改法。先不改文件，不上传。

你会看到具体的文件位置、缺失的交付物和未验证项目。需要进一步制作时，明确说“只准备本地安装包”或指定要发布的仓库、版本和可见性。安装本身不会创建远程仓库、推送代码或更改 Git 设置。

## 给 README 选一张有用的图

读者想知道“被退回后该改哪一步”，一张带回路的图会比截取整个界面更清楚。读者在找按钮时，用真实截图。读者在确认一条命令的效果时，给出实际输出就够了。

正式版 ZIP 随版本更新。要试用最新配图规则，请让智能体读取本仓库的 [SKILL.md](SKILL.md) 和 [发布标准](references/standard.md)。若已安装 [cryodream-illustrated-flow](https://github.com/ice-deep-dream/cryodream-illustrated-flow)，可以直接试下面的用法。缺少绘图 Skill 时仍可用文字和表格完成发布。

> 用 $cryodream-release 准备中英文 README。选一个能复现的用例，如果读者需要比较分支，请用 $cryodream-illustrated-flow 画出两条路线的交汇点和退回步骤。先只改本地文档。

[查看播客流程图](https://github.com/ice-deep-dream/cryodream-illustrated-flow/blob/main/docs/podcast.svg) · [下载同一用例的交互版](https://github.com/ice-deep-dream/cryodream-illustrated-flow/releases/latest/download/podcast.zh.html)

## 可选 · 给提交加上图标

```text
feat: 添加离线导出        →  ✨ feat: 添加离线导出
fix: 修复空标题显示       →  🐛 fix: 修复空标题显示
release: 发布 v1.0.0    →  🎉 release: 发布 v1.0.0
```

输入小写类型、英文冒号、一个半角空格和主题。两个钩子共用一份规则，编辑器打开前补图标，提交前再检查最终首行。已有正确图标会保留，正文和签名保持原样。未知类型、空主题、错误图标或 `feat(scope)` 等格式会被拒绝。

**仅在需要的仓库启用。** 先在仓库根目录查看配置和钩子目录，检查目录中已有的脚本。

```sh
git config --show-origin --get core.hooksPath
git rev-parse --git-path hooks
```

若已有 Husky 或团队脚本，请保留原来的调用链。没有既有钩子时，把 [assets/hooks](assets/hooks/) 目录完整放到目标仓库的相同位置，再执行下面两行。Windows 使用 Git Bash。

```sh
chmod +x assets/hooks/prepare-commit-msg assets/hooks/commit-msg
git config --local core.hooksPath assets/hooks
```

只需 Git 和 POSIX shell。每份克隆独立启用。目录和类型表、合并与回滚标题、停用方法见[完整规范](references/standard.md)。本地钩子可以被跳过，团队要在远端强制执行时需另设检查。[Git 钩子文档](https://git-scm.com/docs/githooks)

---

**[cryodream](https://github.com/ice-deep-dream)** · 设计与维护<br>
**Codex / GPT** 协助实现、绘图、验证及中英文文档编写。<br>
本项目按 [Apache License 2.0](LICENSE) 开源，**非 MIT 协议**。署名信息见 [NOTICE](NOTICE)。
