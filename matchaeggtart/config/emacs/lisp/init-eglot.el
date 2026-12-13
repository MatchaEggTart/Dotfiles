;;; Init-eglot.el --- the configurations for completion -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

;; Language Server (eglot - builtin since v29)
(use-package eglot
  :bind ("C-c e f" . eglot-format)
  :init
  ;; 只在真正装了 language server 的模式里自动连。
  ;; 原来是无差别挂在 prog-mode 上, 于是打开 .go / .rs / .lua 这类没装 server 的文件
  ;; 每次都要弹一次 "找不到 server, 要不要配一个"。
  (dolist (hook '(sh-mode-hook bash-ts-mode-hook
                  python-mode-hook python-ts-mode-hook
                  js-ts-mode-hook typescript-ts-mode-hook tsx-ts-mode-hook
                  html-mode-hook web-mode-hook css-mode-hook css-ts-mode-hook
                  yaml-mode-hook yaml-ts-mode-hook json-ts-mode-hook))
    (add-hook hook #'eglot-ensure))
  ;; 又想虾鸡巴格式化
  ;; (advice-add 'eglot-code-action-organize-imports :before #'eglot-format-buffer)
  ;; (add-hook 'eglot-managed-mode-hook (lambda () (add-hook 'before-save-hook #'eglot-format-buffer)))
  :config
  (progn

    ;; HTML
    ;; npm i -g vscode-langservers-extracted
    ;; (add-to-list 'eglot-server-programs '((html-mode web-mode) "tailwindcss-language-server" "--stdio"))
    (add-to-list 'eglot-server-programs '((html-mode web-mode) "vscode-html-language-server" "--stdio"))

    (add-to-list 'eglot-server-programs '((sh-mode bash-ts-mode) . ("bash-language-server" "start")))

	  (add-to-list 'eglot-server-programs
      '((typescript-ts-mode tsx-ts-mode)
         . ("typescript-language-server" "--stdio")))
    ;; (add-to-list 'eglot-server-programs '((sql-mode). ("sql-language-server" "up --method stdio")))
    )
  )

(use-package eldoc-box
  :ensure t
  ;; 注意: 不要用 eldoc-box-hover-at-point-mode。
  ;; 实测 (Emacs 31 X11/GTK3 + XWayland + KWin): 它每按一个键就销毁并重建一个
  ;; child frame (配合下面的 cleanup-interval 0), 每次都走一遍窗口管理器往返,
  ;; 结果就是"输 i 要等一下才能输 m"这种逐键卡顿。
  ;; 改成按需显示: 光标停在函数上按 C-c h 才弹浮窗, 零逐键开销。
  :bind ("C-c h" . eldoc-box-help-at-point)
  :custom
  ;; remove child frame as soon as cursor moves to another position
  (eldoc-box-cleanup-interval 0)
  )

;; ============================================================================
;; shell 里不让 LSP 参与补全
;; ============================================================================
;; 实测现象: 在 .sh buffer 里输入第一个字母, Emacs 会僵住几秒 (期间补全框不出现、
;; 光标不动), 过一会儿才恢复。二分结果:
;;   - 关掉 corfu-auto      -> 不再卡  (说明触发点是 corfu 去要候选)
;;   - 把 shell 从 eglot 白名单里去掉 -> 不再卡  (说明候选是向 LSP 要的)
;;   - emacs -Q (无配置)    -> 不卡
;; 原因: `eglot-completion-at-point' 是同步请求, 要等 bash-language-server 回话,
;; 这段时间 Emacs 是阻塞的。
;; 处理: 只跳过"补全"这一项, hover / 诊断这些异步功能照常;
;;       补全交回 sh-mode 自带的 sh-completion-at-point-function +
;;       comint-completion-at-point, 是纯本地计算, 不联网。
(advice-add 'eglot-completion-at-point :around
            (lambda (orig &rest args)
              (unless (derived-mode-p 'sh-mode 'bash-ts-mode)
                (apply orig args))))

(provide 'init-eglot)
;;; init-eglot.el ends here
