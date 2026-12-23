#!/usr/bin/env bash
# Emacs 配置的外部依赖安装脚本 (新机器上跑这一份就行)
#
# 用法: bash install_language_server.sh
# 说明: 系统包用 pacman, npm 全局包走当前 PATH 里的 node (nvm),
#       python 工具走 pipx。全部可重复执行 (--needed / npm i -g)。
set -euo pipefail

# ----------------------------------------------------------------------------
# 1. org-roam / org-agenda 需要的目录
# ----------------------------------------------------------------------------
mkdir -p ~/Workspace/Notes/Org/org-files/
mkdir -p ~/Workspace/Notes/Org/GTD/
touch ~/Workspace/Notes/Org/GTD/gtd.org
# mkdir -p ~/Workspace/Bibliography
# touch ~/Workspace/Bibliography/references.bib

# ----------------------------------------------------------------------------
# 2. 系统包 (pacman)
# ----------------------------------------------------------------------------
# python-lsp-server : pylsp (python 的 LSP, 给 eglot 用)
# astyle / clang    : clang-format, clangd (C/C++ 的格式化和 LSP)
# ripgrep / shfmt   : consult-ripgrep / apheleia 的 shfmt
# md4c              : md2html, markdown-ts-mode 的 HTML 预览 (C-c C-e)
# libvterm + 编译工具: vterm 模块首次使用时才编译 (C-c t 会提示)
# wl-clipboard      : org-download 截图用 wl-paste
# tree-sitter-markdown: markdown-ts-mode 的语法库 (其余语法库由
#                      treesit-auto 首次打开文件时按提示安装, 需要 gcc + git)
# opencode          : agent-shell 里的 opencode agent
sudo pacman -S --needed \
    python-lsp-server python-pipx \
    astyle clang ripgrep shfmt \
    md4c libvterm cmake gcc libtool make \
    wl-clipboard tree-sitter-markdown \
    # opencode

# ----------------------------------------------------------------------------
# 3. pipx 工具
# ----------------------------------------------------------------------------
command -v ruff >/dev/null || pipx install ruff

# ----------------------------------------------------------------------------
# 4. npm 全局包
# ----------------------------------------------------------------------------
# ⚠ typescript 必须钉在 6.x:
#   TypeScript 7 (npm 现在的 latest) 是原生 Go 实现, 包里不再有 tsserver.js,
#   typescript-language-server 找不到它就会退出, eglot 报
#   "Could not find a valid TypeScript installation"。
#   所以不要裸写 `npm i -g typescript`, 要写 `typescript@6`。
npm i -g \
    typescript@6 \
    typescript-language-server \
    prettier \
    vscode-langservers-extracted \
    eslint \
    vscode-json-languageservice \
    yaml-language-server \
    @tailwindcss/language-server \
    bash-language-server
