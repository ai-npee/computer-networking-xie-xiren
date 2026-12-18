# 《计算机网络（第8版）》LaTeX 重建

原书作者：谢希仁。

这是可编辑的排版重建工程，不是出版社制作的电子版。

## 编译

需要 TeX Live（含 XeLaTeX、CTeX/Fandol、TikZ 和 hyperref）。额外字体已随源码放在 fonts/，编译无需安装系统字体。

在项目根目录运行：

~~~powershell
.\build.ps1
~~~

也可进入 `main.tex` 所在目录，运行三次
`xelatex -no-shell-escape -interaction=nonstopmode -halt-on-error main.tex`。

- 主文档：`main.tex`。
- Git 跟踪源码和编译所需素材。`build/` 和 `dist/` 不提交。
- 本地成品：`dist/计算机网络（第8版）.pdf`。发布时把该 PDF 作为 GitHub Release 附件上传。

## 内容与版式

- 依据谢希仁编著的第8版原件：原PDF物理页1–11为前置（外封、内封、内容简介与印记、前言III–IV、目录V–X）；物理12–485对应印刷页1–474，末页为附录C，原文件没有另附封底。成品重新排版，故 PDF 显示页数不必与原图片一一对应；内部保留逐叶的来源锚。
- 原目录247项保留原印页码，而点击目录标题或数字均跳转到对应排样中的真实标题。部分可能存在原书内部编号或用字差异，已证实目标的引用仍保留原字面并连真实目标。
- 书名、作者、腰线与色块用文字和矢量重新排印。不以封面纹理、标徽和二维码仿图冒充原始扫描；未加入原封面复杂线网山形与社标图案、正文独立视频广告或原扫描整页。前言中的原有视频说明作为书内文字保留。
- 正文采用独立的章、节、段落、图表、题与解答等 LaTeX 环境。图使用矢量绘图，终端示例为可编辑文字。个别网络攻击操作细节没有照录，并在书内相应处标记。
- `front/source-contents.tsv` 为按原图转写的条目，`front/source-contents-targets.tsv` 为真实标签映射。改这两份数据后，可用 Python 3 运行 `tools/build_source_contents.py` 生成 `front/source-contents.tex`。


## 源码目录

- pages/ 为主体分叶；cn188231/pages/ 是覆盖原印页 188–231 的正文，不是重复的校样。其对应图形在同目录下的 figures/。
- master/pages-188-231.tex 负责拼接上述正文，保留跨页内容及交叉引用。
- shared/layout/ 是正文实际读入的分节排版代码，不是审计日志。

## 字体许可

fonts/ 中保留第三方字体的原许可证。LaTeX 发行版自带的数学字体、Latin Modern 和 Fandol 由 TeX Live 提供；不随包复制商业系统字体。

## 权利说明

本项目有权授权的原创排版代码、样式、编译脚本和说明文档采用 MIT 协议，见 LICENSE。MIT 不涵盖原教材文字、题目、图表、封面、商标及由此重排的 PDF 中的原教材内容。第三方字体按 fonts/ 内各自的许可证分发。
