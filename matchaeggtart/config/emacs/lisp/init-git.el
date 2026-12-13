;;; init-git.el --- the configurations for git -*- lexical-binding: t -*-
;;; Commentary:
;;;   magit 是 Emacs 里的 git 前端。
;;;   这里只装本体: 不接 forge（GitHub/GitLab 的 issue/PR，要维护 token），
;;;   也不接 magit-todos（要扫全仓库的 TODO/FIXME，大仓库上会明显拖慢 status）。
;;; Code:

(use-package magit
  :pin melpa
  ;; C-x g 是 magit 自己的默认键，写出来便于查阅
  :bind ("C-x g" . magit-status))

(provide 'init-git)

;;; init-git.el ends here
