# 《计算机网络（第8版）》LaTeX 重建

> **最新修正版 [v1.0.3](https://github.com/ai-npee/computer-networking-xie-xiren/releases/tag/v1.0.3)**：已更正信息页 QQ 群邀请链接及二维码，其他内容保持原样。旧 Release 保留。

原书作者：谢希仁。

这是可编辑的排版重建工程，不是出版社制作的电子版。

## 下载与编译

- [本版 PDF（v1.0.3，487 页）](https://github.com/ai-npee/computer-networking-xie-xiren/releases/tag/v1.0.3)
- [历史版本：信息页在卷末（v1.0.1，487 页）](https://github.com/ai-npee/computer-networking-xie-xiren/releases/tag/v1.0.1)
- [历史版本：未加信息页（v1.0.0，486 页）](https://github.com/ai-npee/computer-networking-xie-xiren/releases/tag/v1.0.0)

Windows 安装 TeX Live（含 XeLaTeX、fontspec、xeCJK、Fandol、TikZ、hyperref、xurl）和 Python 3.11 或更新版本。正文随仓所带字体及其许可不变。信息页优先使用可用的宋体、黑体，缺少系统字体时回退到 TeX Live 的 Fandol。

~~~powershell
python -m pip install -r .\project-info\requirements.txt
.\build.ps1 -OutputDirectory .\dist-local
~~~

build.ps1 先把 [main.tex](main.tex) 从可编辑 LaTeX 编译三遍，再编译 [project-info/book-info.tex](project-info/book-info.tex) 并把那一张附到本次刚编好的正文中。**普通源码构建不需要下载旧版 PDF。** 如果省略 -OutputDirectory，输出写到 dist/；要保留已下载的发行 PDF，请另用上面的 dist-local/。

## v1.0.2 的信息页

已批准的“开源信息与交流”页从卷末移至原外封之后（PDF 物理第 2 页），总页数仍为 487。原内封和其他前置页的先后不变，卷末不再重复放信息页，原有末页不变。 信息页的开源链接、QQ群号及矢量二维码不改。

正式发行 PDF 以 v1.0.0 的 486 页 PDF 为底稿，仅增量插入一页，原页内容、图、可选文字、页面尺寸、PDF 页签、书签和链接的真实目标保留。默认构建从项目 LaTeX 重新排版整书，卷前纳入同一页，不依赖旧发行 PDF；校样和正式发行文件的构建元数据可能使 SHA-256 不同。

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
