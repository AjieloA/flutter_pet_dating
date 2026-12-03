---
name: git-commit
description: Create focused Git commits with standard English type prefixes and clear Chinese messages. Use when asked to create a commit, commit local changes, or split changes into multiple Git commits in this repository.
---

# Git Commit

Apply this convention to every Git commit created in this repository. Write instructions and tooling identifiers in English, but write commit summaries and bodies in Chinese. Preserve code identifiers, file paths, and tool names in their original form when needed.

## Message format

```text
<type>(<scope>): <Chinese summary>

<Optional Chinese body explaining the reason, changes, and verification>

<Optional footer for related issues or breaking changes>
```

- Require a lowercase English `type` from the table below.
- Make `scope` optional. Use a short, stable module name such as `onboarding`, `assets`, `texts`, or `tooling`; never use an absolute file path.
- Use an ASCII colon followed by one space.
- Keep the summary concise and specific, preferably within 72 characters, without a trailing period.
- Write the summary and body in Chinese, using concrete actions such as 添加, 修复, 拆分, 移除, 配置, or 补充.
- Explain what changed and, where useful, the affected scenario or purpose. Avoid vague summaries such as 修复问题, 更新代码, or 优化一下.

## Commit types

| Type | Purpose | Example |
| --- | --- | --- |
| `feat` | Add a feature or user-visible capability | `feat(onboarding): 添加引导页圆形下一步按钮` |
| `fix` | Correct a defect or unexpected behavior | `fix(onboarding): 修复小屏设备上的内容溢出` |
| `refactor` | Restructure code without changing its behavior | `refactor(onboarding): 拆分页码指示器和下一步按钮` |
| `perf` | Improve runtime performance or resource usage | `perf(images): 限制图片解码尺寸以降低内存占用` |
| `docs` | Update documentation or code comments | `docs(onboarding): 补充布局组件及参数的中文注释` |
| `style` | Change formatting, indentation, or whitespace only | `style(onboarding): 统一代码缩进和换行格式` |
| `test` | Add, update, or organize tests | `test(onboarding): 覆盖小屏和大字体布局场景` |
| `build` | Update build processes, packaging, or dependencies | `build(deps): 升级项目依赖版本` |
| `ci` | Update continuous integration or delivery workflows | `ci: 添加 Flutter 静态分析检查` |
| `chore` | Maintain development tools or other project infrastructure | `chore(tooling): 配置 Dart MCP 服务` |
| `revert` | Revert a previous commit | `revert(onboarding): 撤销下一步按钮的样式调整` |

Choose the type by the purpose of the change, not by file extension. Do not use `chore` when a more specific type applies. `style` refers to source formatting, not visual UI changes; classify UI changes as `feat`, `fix`, or `refactor` according to their purpose.

Keep explanatory comments with the implementation they support. Use `docs` for independent documentation or comment changes.

## Detailed messages

A simple change may need only a summary. For complex changes, add a Chinese body explaining motivation, significant behavior changes, and actual validation results. Do not narrate every changed line or claim that unexecuted checks passed.

```text
fix(onboarding): 修复小屏和大字体下的布局溢出

为引导页增加安全区域、图片尺寸上限和滚动兜底，确保内容超出
可用高度时仍可访问下一步按钮。

验证：小屏、大字体、横屏和平板四项布局测试通过。
```

For a breaking change, add `!` after the type or scope and explain the impact and migration steps in Chinese. Keep the standard `BREAKING CHANGE:` marker in English.

```text
refactor(onboarding)!: 将下一步行为改为必传回调

BREAKING CHANGE: OnboardingWidget 新增必传 onNext 参数，调用方需提供下一步回调。
```

For a revert, include the reverted commit hash and explain the reason in Chinese.

## Workflow

1. Inspect `git status`, unstaged changes, and staged changes. Establish the authorized scope from the user's request and existing instructions.
2. Group changes by type and purpose. Split unrelated work into separate commits, order dependent commits correctly, and keep intermediate commits buildable. Do not mechanically split a coherent change just because it touches several file types.
3. Stage explicit files or hunks belonging to the current commit. Exclude unrelated work, credentials, temporary files, and machine-specific configuration.
4. Run checks appropriate to the change. Reuse prior results when they still apply, and report known issues or checks that were not run accurately.
5. Review the staged diff. Write a message with the appropriate English prefix and a clear Chinese summary and body. For multiline messages, prefer a temporary message file with `git commit -F` to preserve newlines and avoid shell interpolation.
6. Create the commit, then verify the commit record and working tree. Report each commit hash, its Chinese summary, and any remaining changes.

This skill governs how to commit; it does not independently authorize commits, pushes, or history rewrites. Follow the user's existing authorization without requesting it again. Do not rewrite previous commits solely to make their messages conform to this convention.
