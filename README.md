# 硕士学位论文写作项目

已配置：西安电子科技大学 XDUTS、中文论文、学术硕士、工学硕士、电子科学与技术。正文目前只有写作提示，没有虚构研究结果或参考文献。

## 日常编辑

| 顶层文件 | 用途 |
| --- | --- |
| `info.tex` | 题目、姓名、学号、学院、导师、中英文关键词、提交日期 |
| `abstract-zh.tex` / `abstract-en.tex` | 中英文摘要 |
| `01-introduction.tex` | 绪论 |
| `02-background.tex` | 理论基础与相关技术 |
| `03-method.tex` | 研究方法与设计 |
| `04-experiments.tex` | 实验结果与分析 |
| `05-conclusion.tex` | 总结与展望 |
| `references.bib` | 真实参考文献 |
| `appendix.tex` | 附录 |
| `acknowledgements.tex` / `biography.tex` | 致谢、作者简介和成果 |
| `figures/` | 自己的论文图片 |
| `thesis.tex` | 总入口，新增、删减章节时调整 input 列表 |

先填写 `info.tex` 中的待填写内容；学位类型与专业已设置。二级学科、中图分类号、导师职称、英文信息和提交日期需自行确认。取消 `submit-date` 的注释并填入真实年月；未填写时使用模板默认日期。

## 编译

Windows 双击 **build.cmd**，自动运行 XeLaTeX、Biber 和所需多轮编译。成功后打开 **support/output/thesis.pdf**。

PowerShell 命令：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\support\scripts\build.ps1
```

清理中间文件（保留最近导出的 PDF）：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\support\scripts\build.ps1 -Clean
```

失败时查看 `support/build/thesis.log`。失败不会覆盖上次成功导出的 PDF，请以本次终端成功提示为准。需安装 XeLaTeX、latexmk 和 Biber，本机已具备。字体使用 Windows 宋体、黑体、楷体、仿宋及 Times New Roman/Arial/Courier New；迁移到 Linux/Overleaf 时可把 `support/config/style.tex` 中中文字体改为 `fandol`、西文字体改为 `gyre`，继续使用 XeLaTeX。

## 非写作文件分类

```text
support/
  template/   cls、sty、校徽，日常不改
  config/     字体、排版及 latexmk 配置
  scripts/    一键编译脚本
  docs/       XDUTS 原始使用手册 xduts.pdf
  upstream/   原始 dtx、ins、build.lua、README
  archive/    整理前的模板编译缓存与日志，仅本地保留
  build/      论文编译中间文件、日志与同步信息
  output/     最终论文 PDF
```

保留仓库现有 XDUTS 的学校排版规则，未修改模板内部样式。维护模板时在 `support/upstream` 中操作，重新提取的 cls/sty 需同步到 `support/template`。`build.lua` 是上游模板维护工具，不是论文编译入口。原许可证保留在顶层 `LICENSE`。

## 写作提示

- 不要重复添加封面、摘要标题、目录、参考文献标题或文末致谢标题，模板会自动生成。
- 章节用 `\chapter`、`\section`、`\subsection`；章名可直接修改，新增文件后在 `thesis.tex` 中登记。
- 引用：向 `references.bib` 录入真实条目，正文使用 `\cite{文献键}`。已使用模板的 GB/T 7714—2015 顺序编码样式和 Biber。目前文献库为空，参考文献页暂时留空。
- 插图示例在 `04-experiments.tex`，图片放入 `figures/`。公式用 `equation`，交叉引用用 `\label` 与 `\ref`。
- 暂时关闭空图表索引与符号、缩略语对照表；需要时修改 `support/config/style.tex` 的 `remove-page`。需要对照表时还要按原手册配置内容文件。
- 默认保留封面、题名页、声明页、摘要、目录与文末材料，装订空白页由模板管理。
- 定稿时对照学院当年的提交要求核查；模板原手册见 `support/docs/xduts.pdf`。

原 `.gitignore` 会忽略所有 tex、cls、sty，已修正为仅忽略缓存与输出，正文和配置可正常纳入 Git。
