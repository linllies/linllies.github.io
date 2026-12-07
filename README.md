# Yineng Lin — 学术个人网站

学术首页使用 Hugo 自定义模板和 PaperMod。已验证的版本为 Hugo 0.171.1 和 PaperMod `118119693d8b5ac211b939775678310973bcb232`。主题安装脚本和 GitHub Pages 工作流使用固定版本。

## Mac 本地运行

在网站项目目录运行：

```bash
hugo version
bash scripts/setup-theme.sh
hugo server -D
```

打开 [本地预览](http://localhost:1313/)。`-D` 包含草稿。正式构建使用 `hugo --gc --minify`。站点配置使用 `locale: en-us`，首页模板通过 `hugo.Data` 读取数据。

## 发布至 GitHub Pages（免费）

1. 登录 GitHub，新建公开空仓库，名称必须是 `你的GitHub用户名.github.io`（不要勾选初始化 README）。
2. 仓库 Settings → Pages → Build and deployment → Source 选择 GitHub Actions。
3. 把 `hugo.yaml` 的 `baseURL` 改成你的 `https://用户名.github.io/`（CI 会自动覆盖为真实地址）。在网站项目目录运行以下命令，替换两处 `YOUR_USERNAME`：

```bash
git init -b main
git add .
git commit -m "Initial academic website"
git remote add origin https://github.com/YOUR_USERNAME/YOUR_USERNAME.github.io.git
git push -u origin main
```

4. 打开仓库 Actions，查看 Deploy Hugo to GitHub Pages 工作流。部署成功后访问你的 github.io 地址。如果首次 push 前无法设置 Pages，请先 push，再选 GitHub Actions 并手动 Run workflow。

## 修改内容

- `data/academic.yaml`：首页个人介绍、研究方向、精选论文。
- `content/`：研究、论文、项目、简历、读书笔记等页面。
- `content/blog/`：Markdown 博客。示例文章为草稿，不会公开发布。执行 `hugo new content blog/new-note.md` 创建文章，写完改 `draft: false`。
- `layouts/home.html`：自定义首页。
- `assets/css/extended/academic.css`：自定义样式。
- `static/images/research/`：首页科研图。图注、署名及许可链接维护在 `data/academic.yaml`。
- `hugo.yaml`：导航、搜索、配色、站点地址等配置。

日常更新：`git add . && git commit -m "Update website" && git push`。

公式使用 Hugo 的 MathML 渲染，无须额外 CDN。行内公式使用 `\( ... \)`，独立公式使用 `$$ ... $$` 或 `\[ ... \]`。代码高亮使用 PaperMod 与 Hugo Chroma。全文搜索依靠 PaperMod 的 JSON 索引与 Fuse.js。

## 发布知识笔记

导航中的 Knowledge 指向五个学科，每个学科下的子分类是独立的 Hugo section。在相应子分类目录添加 Markdown，PaperMod 会自动列出文章。

```bash
hugo new content knowledge/mathematics/numerical-analysis/first-note.md
```

预览草稿后，将文章的 `draft` 改为 `false` 即可纳入正式构建。各分类的 `_index.md` 保存标题、顺序和页面设置。

## 首页科研图来源

- 太阳耀斑与 SADs。NASA Scientific Visualization Studio 与 SDO/AIA 的 131 Å 观测帧，展示 2017 年 9 月 10 日 X8.2 耀斑序列。 [来源](https://svs.gsfc.nasa.gov/4491/) · [NASA SVS 公有领域说明](https://svs.gsfc.nasa.gov/help/)
- 等离子体动力学。Zhao 等人在 *Communications Physics* 5, 247 (2022) 的图 4，含 PIC 模拟和合成质子照相。 [原图](https://www.nature.com/articles/s42005-022-01026-7/figures/4) · [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
- 空间等离子体物理。NASA Scientific Visualization Studio 基于 MMS 原位测量制作的磁层顶重联可视化。 [来源](https://svs.gsfc.nasa.gov/4460/) · [NASA SVS 公有领域说明](https://svs.gsfc.nasa.gov/help/)
- AI for Science。Luiz Dos Santos / NASA GSFC 发布的 SDO/AIA 304 Å 仪器退化校正对照，下排为机器学习校正结果。 [来源](https://www.nasa.gov/missions/sdo/artificial-intelligence-helps-improve-nasas-eyes-on-the-sun/) · [NASA 媒体使用指南](https://www.nasa.gov/nasa-brand-center/images-and-media/)

四张发布图以原文件保存。首页图片可点击查看全尺寸。

## 官方资料

- https://github.com/adityatelange/hugo-PaperMod
- https://gohugo.io/host-and-deploy/deploy-to-github-pages/
