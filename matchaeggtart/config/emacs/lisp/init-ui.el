;;; init-ui.el --- the configurations for ui -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

(use-package emacs
  :ensure nil
  :config
  (progn
    ;; 关闭启动界面
    (setq inhibit-startup-screen t)

    ;; 自动最大化
    ;; (toggle-frame-maximized)

    ;; 菜单栏关闭
    ;; (menu-bar-mode 0)
    ;; 工具栏关闭
    ;; (tool-bar-mode 0)
    ;; 滚动条关闭
    ;; (scroll-bar-mode 0)

    ;; 显示行号
    (add-hook 'prog-mode-hook #'display-line-numbers-mode t)
    (add-hook 'text-mode-hook #'display-line-numbers-mode t)
    ;; 设置默认行号的长度
    ;; (setq-default display-line-numbers-width-start 4)
    (setq-default display-line-numbers-width 4)

    ;; 高亮当前行
    (add-hook 'prog-mode-hook #'hl-line-mode t)
    (add-hook 'text-mode-hook #'hl-line-mode t)
    ;; (global-hl-line-mode t)

    ;; 光标线状还是块状
    ;; (setq-default cursor-type 'bar)
    (setq-default cursor-type 'box)

    ;; 字体
    ;; Setting English Font
    ;; (set-face-attribute 'default nil :font (font-spec :family "JetBrainsMonoNerdFont" :size 16))
    (set-face-attribute 'default nil :font (font-spec :family "Maple Mono NF CN" :size 16))

    ;; 注释变成斜体
    (custom-set-faces
      '(font-lock-comment-face ((t (:slant italic)))))  ; 保留主题默认颜色，仅启用斜体
    ;; Setting Chinese Font
    ;; (set-fontset-font t 'han (font-spec :family "霞鹜文楷" :weight 'bold))
    ;; (set-fontset-font t 'han (font-spec :family "WenQuanYi Zen Hei Mono" :size 16))
    ;; (set-fontset-font t 'han (font-spec :family "Maple Mono NF CN" :size 16))

    ;; 透明度
    ;; (set-frame-parameter nil 'alpha-background 90)
    ;; (add-to-list 'default-frame-alist '(alpha-background . 90))
    
    ;; 标题栏
    ;; (add-to-list 'default-frame-alist '(undecorated . t))

    ;; 1. 到达窗口右边界时自动折行（只是“视觉”换行，不插 \n）
    ;; (global-visual-line-mode 1)          ; 对所有缓冲区生效

    ;; 2. 让折行发生在“单词”边界，而不是硬生生劈开单词
    ;; (setq-default word-wrap t)

    ;; 3. 如果你希望折行后缩进跟上一行对齐，可再加
    ;; (setq-default adaptive-fill-mode t)  ; 继承前导空格
    )
  )

(use-package nerd-icons
  :ensure t
  ;; :custom
  ;; The Nerd Font you want to use in GUI
  ;; "Symbols Nerd Font Mono" is the default and is recommended
  ;; but you can use any other Nerd Font if you want
  ;; (nerd-icons-font-family "Symbols Nerd Font Mono")
  )

;; 项目列表后端（projectile）
;; 注意: 这份配置同时用到两套
;;   - projectile: 给 dashboard 提供 Projects 列表
;;   - project.el (内置): C-x p 系列快捷键
;; 两边的状态文件各自独立: projectile 的记在 projectile-bookmarks.eld,
;; project.el 的记在 projects.eld, 都在 .gitignore 里, 不会进仓库。
(use-package projectile
  ;; 必须 :demand: 否则 projectile-mode 要等到某处首次调用 projectile 才被打开,
  ;; 启动时状态不确定 (dashboard 渲染 Projects 时才会触发)
  :demand t
  :config
  (projectile-mode +1)
  )

;; 内置的按键提示: 按下前缀键 (C-x / C-c ...) 后延迟几秒弹出「接下来能按什么」。
;; 注意: 2026-12-14 升级时加上, 结果一弹出就卡死 (按键提示出现后 Emacs 僵住,
;; 实测主线程 95% CPU、无系统调用 = 纯 Lisp 死循环, 疑似遍历某个 keymap 时不收敛)。
;; 因为 `keycast' 已经在 mode-line 显示「刚按了什么」, 这里先 :disabled 掉;
;; 想再用就删掉 :disabled 这一行, 顺便确认是不是哪个包的 keymap 有环。
(use-package which-key
  :disabled
  :ensure nil
  :hook (after-init . which-key-mode)
  :config
  (setq which-key-idle-delay 0.4
        which-key-idle-secondary-delay 0.05))

;; Wayland 桌面下的平滑滚动 (触控板和滚轮都更跟手)
(use-package pixel-scroll
  :ensure nil
  :hook (after-init . pixel-scroll-precision-mode))

;; 启动
(use-package dashboard
  :init
  (dashboard-setup-startup-hook)
  ;; 启动后光标跳到最近文件列表 (而不是停在左上角)
  ;; 注意: 要用 dashboard-after-initialize-hook, 因为 dashboard 在 emacs-startup-hook
  ;; 里会先 goto-char (point-min) 把光标移到左上角, 之后才 run-hooks dashboard-after-initialize-hook
  :hook (dashboard-after-initialize . dashboard-jump-to-recents)
  :config
  ;; (setq dashboard-banner-logo-title "Welcome to Emacs!") ;; 个性签名，随读者喜好设置
  ;; (setq dashboard-startup-banner nil)       		;; 不显示 Logo
  (setq dashboard-center-content t)          			;; 内容居中
  (setq dashboard-show-shortcuts t)          			;; 显示快捷键提示
  ;; (setq dashboard-set-heading-icons t)       	;; 标题使用图标（需要 all-the-icons）
  (setq dashboard-set-init-info t) 								;; 显示加载了多少个包
  (setq dashboard-projects-backend 'projectile)  	;; 用 projectile 的项目列表（C-x p 仍走内置 project.el）
  (setq dashboard-startup-banner 'official)    		;; 也可以自定义图片
  (setq dashboard-items '((recents  . 5)        	;; 显示多少个最近文件
                           ;; (bookmarks . 5)     ;; 显示多少个最近书签
                           (projects . 5)))      	;; 显示多少个最近项目
  )

;; 主题
;; For packaged versions which must use `require'.
;; (use-package modus-themes
;;   :init
;;   (require-theme 'modus-themes)
;;   :config
;;   (progn
;;     ;; Add all your customizations prior to loading the themes
;;     (setq modus-themes-italic-constructs t
;; 	  modus-themes-bold-constructs nil)
;;
;;     ;; Maybe define some palette overrides, such as by using our presets
;;     (setq modus-themes-common-palette-overrides
;; 	  modus-themes-preset-overrides-intense)
;;
;;     ;; Load the theme of your choice.
;;     (load-theme 'modus-operandi-tinted :no-confim)
;;
;;     ;; (define-key global-map (kbd "<f5>") #'modus-themes-toggle)
;;     )
;;   )

;; 垃圾
;; (use-package dracula-theme
;;   :pin nongnu
;;   :ensure t
;;   :init
;;   (require-theme 'dracula-theme)
;;   :config
;;   (load-theme 'dracula t)
;;   )

(use-package catppuccin-theme
  ;; :demand t
  :pin melpa
  :ensure t
  :init
  (setq catppuccin-flavor 'macchiato) ;; or 'latte, 'macchiato, or 'mocha
  (load-theme 'catppuccin :no-confirm)
  ;; :config
  ;; (load-theme 'catppuccin :no-confirm)
  ;; (catppuccin-reload)
  )

;; 代码更多颜色
;; 注意: 不能直接把 `color-identifiers-mode' 挂到 prog-mode-hook 上。
;; 它会在 emacs-lisp-mode 里也自动打开, 而它那个 elisp 解析器处理不了
;;     (let ((top (make-symbol "def")) (let (make-symbol "let"))) ...)
;; 这种现代写法 (magit 里到处都是), 一碰就报
;;     Wrong type argument: listp, "let"
;; 而 `package-install' / `package-upgrade' 生成 autoloads 时正是用 emacs-lisp-mode
;; 逐个打开包的源码, 于是装包必然失败、只在磁盘上留下半装目录。
;; (这就是当初 magit 装完缺 magit-autoloads.el 的真正原因。)
;; 所以 lisp 系模式一律跳过, 其他语言照旧。
(defun my-color-identifiers-maybe-enable ()
  "在 prog-mode 里开启彩色标识符, 但 lisp 系模式除外。"
  (unless (derived-mode-p 'lisp-data-mode 'lisp-mode 'emacs-lisp-mode)
    (color-identifiers-mode 1)))

(use-package color-identifiers-mode
  :commands (color-identifiers-mode
              global-color-identifiers-mode
              color-identifiers:refresh)
  :init
  (setq color-identifiers:num-colors 10)
  :hook (prog-mode . my-color-identifiers-maybe-enable)
  )

;; mode-line 显示 文件大小
(use-package simple
  :ensure nil
  :hook (after-init . size-indication-mode)
  :init
  (progn
    (setq column-number-mode t)
    )
  )

;; 显示按键指令
(use-package keycast
  :demand t
  :after doom-modeline
  ;; doom-modeline 的 misc-info 段会显示 global-mode-string, 把 keycast 加进去即可显示在右侧
  ;; (keycast 1.4.8 移除了旧的 global-mode-string 方式, 这里手动恢复 + 强制刷新)
  :config
  ;; 只显示按键本身, 不显示命令名和输入法
  (setq keycast-mode-line-format "%k")
  ;; 默认只在右下角窗口显示, 改成所有窗口都显示
  (setq keycast-mode-line-window-predicate (lambda () t))
  (add-to-list 'global-mode-string '("" keycast-mode-line " "))
  (add-hook 'post-command-hook #'keycast--update)
  (add-hook 'post-command-hook #'force-mode-line-update)
  )



;; 这里的执行顺序非常重要，doom-modeline-mode 的激活时机一定要在设置global-mode-string 之后
(use-package doom-modeline
  :init
  (doom-modeline-mode t)
  ;; (setq
  ;; doom-modeline-minor-modes t
  ;; doom-modeline-icon nil)"
  ;; fix doom modeline for org
  ;; 设置 mode-line 高度
  ;;   :custom-face
  ;;   (modE-line ((t (:height 0.9))))
  ;;   (mode-line-inactive ((t (:height 0.9))))
  )

;; 记住 buffer 光标位置
(use-package saveplace
  :ensure nil
  :hook (after-init . save-place-mode)
  )

;; neovim 的 neovide
;; (use-package beacon
;;   :ensure t
;;   :config
;;   (beacon-mode 1))

(provide 'init-ui)
;;; init-ui.el ends here
