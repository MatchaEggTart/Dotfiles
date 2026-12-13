;;; init-system.el --- the configurations for system -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

(defconst *is-mac* (eq system-type 'darwin) "判断操作系统是Mac")
(defconst *is-linux* (eq system-type 'gnu/linux) "判断操作系统是Linux")
(defconst *is-windows* (memq system-type '(ms-dos windows-nt cygwin)) "判断操作系统是Windows")

;; 设置垃圾回收阈值，加速启动速度，放到 early-init.el 里面
;; (setq gc-cons-threshold most-positive-fixnum)

;; 文件即时同步刷新
(global-auto-revert-mode 1) ; 其实默认开启了

;; early-init.el 为了让启动更快，把 `gc-cons-threshold' 拉到了
;; most-positive-fixnum，但启动完成后必须降回来：否则整个会话几乎不做 GC，
;; 内存只涨不落。100MB 是启动结束后比较舒服的折中值。
(defun my--restore-gc-threshold ()
  "启动结束后把 `gc-cons-threshold' 恢复到正常值。"
  (setq gc-cons-threshold (* 100 1024 1024)))

(add-hook 'emacs-startup-hook #'my--restore-gc-threshold)

;; 避免 Package cl is deprecated
;; (require 'cl-lib)
;; (eval-when-compile (require 'cl-lib))

(provide 'init-system)

;;; init-system.el ends here
