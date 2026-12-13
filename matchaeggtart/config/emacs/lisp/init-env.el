;;; init-env.el --- the configurations for completion -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

;; 寻找路径的工具
;; Settings for exec-path-from-shell
;; fix the PATH environment variable issue

;; 以前只在 mac/ns/x 上跑，理由是 Linux 终端启动时本来就继承 PATH。
;; 但从 KDE 启动器打开 Emacs 时拿到的是桌面会话的环境，没有 .zshrc 里
;; nvm 的 node bin，于是 typescript-language-server / bash-language-server
;; 这些 npm 全局装的 LSP 就找不到了。所以干脆所有平台都从登录 shell 里取。
(defun my-exec-path-from-shell-initialize ()
  "从登录 shell 里同步 PATH，让 GUI 启动也能看到 nvm 等工具的路径。"
  (exec-path-from-shell-initialize))

(use-package exec-path-from-shell
  :ensure t
  ;; :if (memq window-system '(mac ns))
  :demand t

  :init
  ;; (setq exec-path-from-shell-variables '("PATH" "MANPATH" "GOPATH"))

  :config
  (setq exec-path-from-shell-warn-duration-millis 2000)
  (add-hook 'after-init-hook 'my-exec-path-from-shell-initialize)

  ;; (exec-path-from-shell-initialize)
  ;; (with-eval-after-load 'exec-path-from-shell
  ;; (dolist (var '("PATH" "SSH_AUTH_SOCK" "SSH_AGENT_PID" "GPG_AGENT_INFO" "LANG" "LC_CTYPE" "NIX_SSL_CERT_FILE" "NIX_PATH"))
  ;; (add-to-list 'exec-path-from-shell-variables var)))
  ;; (setq exec-path-from-shell-arguments '("-l"))
  ;; (setq exec-path-from-shell-check-startup-files nil)
  ;; (setq exec-path-from-shell-debug t)
  ;; :init
  ;; (add-hook 'after-init-hook 'my-exec-path-from-shell-initialize)
  ;; (setq exec-path-from-shell-check-startup-files nil)
  )

(provide 'init-env)
;;; init-env.el ends here
