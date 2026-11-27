;; -*- lexical-binding: t; -*-
(package-initialize)
;; c-g := exits
;; c-x c-s := save
;; C-<space> visual-mode
;; M-w copy
;; C-k C-w cut
;; C-h a (help commands)
;; C-h ? (general help)
;; C-h d; C-h f (docs function)

(setq custom-file "~/.emacs-core.el")
(load custom-file)
(setq display-line-numbers-type 'relative)
(add-to-list 'default-frame-alist `(font . "JetBrains Mono-20"))

;; nuke word wrap ( make sure )
(global-visual-line-mode 0)
(setq-default toggle-truncate-lines t)
(add-hook 'markdown-mode-hook (lambda () (setq truncate-lines t)))

(auto-fill-mode 0)
(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)
(global-display-line-numbers-mode 1)

;; IDO
(setq ido-use-filename-at-point 'guess)
(setq ido-enable-flex-matching t)
(setq ido-everywhere t)
(ido-mode 1)

;; MELPA
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

;; move-text
(move-text-default-bindings)

;; SMEX
(require 'smex)
(global-set-key (kbd "M-x") 'smex)
(global-set-key (kbd "M-X") 'smex-major-mode-commands)
(global-set-key (kbd "C-c C-c M-x") 'execute-extended-command)

;; keymaps
(keymap-global-set "C-," 'duplicate-line)
