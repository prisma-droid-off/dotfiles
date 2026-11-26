;; -*- lexical-binding: t; -*-

;; c-g := exits
;; c-x c-s := save

(setq custom-file "~/.emacs-core.el")
(load custom-file)
(tool-bar-mode 0)
(menu-bar-mode 0)
(ido-mode 1)
(ido-everywhere 1)
(global-display-line-numbers-mode 1) 

(add-to-list 'default-frame-alist `(font . "JetBrains Mono-20"))
(setq warning-suppress-log-types '((files missing-lexbind-cookie)))

(setq display-line-numbers 'relative)
;;(setq touch-screen-display-keyboard t)
