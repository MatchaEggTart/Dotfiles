;;; init-ai.el --- AI 对话与 agent 集成 -*- lexical-binding: t -*-
;;; Commentary:
;;;   两个工具, 分工不同:
;;;   - gptel      : 通用 LLM 客户端。任意 buffer 里随手问 / 改写 / 翻译。
;;;   - agent-shell: ACP 客户端, 把 opencode / claude code / codex / gemini cli
;;;                  这类 agent 搬进 Emacs (本机已经装了 opencode, 直接复用)。
;;;
;;;   快捷键 (C-c uiop 四个键, 在 org/python/bash/markdown/elisp/dired/magit/vterm 等模式下均空闲):
;;;     C-c i  gptel        开/切到对话 buffer (*DeepSeek*), 随手问一句
;;;     C-c u  gptel-send   把选区 (没选区则是光标前的 buffer 内容) 直接发出去,
;;;                         回复插在光标下面。注意: 在文件 buffer 里没选东西别乱按,
;;;                         会把整个文件当 prompt 发出去!
;;;     C-c o  gptel-menu   菜单: 改写 / 翻译 / 总结 选区, 换模型等
;;;     C-c p  agent-shell  (启动 / 复用 agent 会话, 里面选 opencode)
;;;
;;;   API key:
;;;     gptel 默认用 `gptel-api-key' 从 auth-source 查, 所以放一条进 ~/.authinfo
;;;     (chmod 600) 或 ~/.authinfo.gpg:
;;;       machine api.deepseek.com login apikey password sk-xxxx
;;;     或在下面直接 `(setq gptel-api-key "sk-xxxx")'。
;;; ~/.authinfo
;;; chmod 600 ~/.authinfo
;;; machine api.deepseek.com login [apikey] password
;;; Code:

(use-package gptel
  :pin melpa
  :bind (("C-c i" . gptel)        ; 开对话 buffer
         ("C-c u" . gptel-send)    ; 直接发选区/上下文
         ("C-c o" . gptel-menu))   ; 菜单: 改写/翻译/总结...
  :config
  ;; DeepSeek: OpenAI 兼容接口, gptel 自带 `gptel-make-deepseek'。
  ;; :key 必须显式给它: 不传的话 backend 的 key 是 nil, gptel 不会发 Authorization 头,
  ;; 服务器直接 401。给它符号 `gptel-api-key' 表示每次请求时再查 (auth-source 或
  ;; `(setq gptel-api-key "sk-...")' 都生效)。
  (setq gptel-backend (gptel-make-deepseek "DeepSeek"
                        :key 'gptel-api-key))
  (setq gptel-model 'deepseek-flash))

(use-package agent-shell
  :pin melpa
  :bind ("C-c p" . agent-shell)
  :config
  ;; agent-shell 默认给子进程一个精简环境; opencode 需要 PATH / HOME / 代理等,
  ;; 这里让它继承 Emacs 进程的环境变量。
  ;; 认证和模型都在 opencode 自己的配置里 (~/.config/opencode), 这里不用再配。
  (setq agent-shell-opencode-environment
        (agent-shell-make-environment-variables :inherit-env t)))

(provide 'init-ai)
;;; init-ai.el ends here
