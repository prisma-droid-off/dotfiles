;;; -*- lexical-binding: t -*-

;; c-g := exits
;; truncate lines
;; c-x c-s := save
;; C-<space> visual-mode
;; M-w copy
;; C-k C-w cut
;; C-h a (help commands)
;; C-h ? (general help) C-h k -- describea key
;; C-h d; C-h f (docs function)
;; shell, eshell, ansi-term
;; install devdocs-lookup
;; Wdired C-X C-q
;; generate TAGS ctags -e -R .
;; Ref: https://www.gnu.org/software/emacs/manual/html_node/emacs/Wdired.html

;; initial setup
(package-initialize)
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(dolist (package '(use-package))
   (unless (package-installed-p package)
       (package-install package)))

(defvar os-android (string-equal system-type "android") "Running on Android.")
(defvar os-linux (string-equal system-type "gnu/linux") "Running on Linux.")

;; common settings
(setq display-line-numbers-type 'relative)
(setq use-short-answers t)
(global-display-line-numbers-mode 1)

;; set BASH as default shell for ansi-term and EVERYTHING.
(setq explicit-shell-file-name "/bin/bash")
(setq shell-file-name "bash")
(setenv "SHELL" "/bin/bash")

;; keymaps
(keymap-global-set "C-," 'duplicate-line)

;; dumb-jump
(use-package dumb-jump
  :ensure t
  :custom
  (dumb-jump-prefer-searcher 'rg)
  (xref-show-definitions-function #'consult-xref)
  :config
    (add-hook 'xref-backend-functions #'dumb-jump-xref-activate))

;; move-text
(use-package move-text
  :config (move-text-default-bindings)
  :ensure t)

;; company
(use-package company
  :config (require 'company) (global-company-mode)
  :ensure t)

;; yasnippet
(use-package yasnippet
  :config (require 'yasnippet) (yas-global-mode 1)
  :ensure t)

;; packages that don't require setup.
(dolist (mode '(yasnippet-snippets cmake-mode lua-mode markdown-mode))
  (unless (package-installed-p mode)
  (package-install mode)))

;;; dired
(require 'dired-x)
(setq dired-omit-files
      (concat dired-omit-files "\\|^\\..+$"))
(setq-default dired-dwim-target t)
(setq dired-listing-switches "-alh")
(setq dired-mouse-drag-files t)

(defun enable-word-wrap ()
  (interactive)
  (toggle-word-wrap)
  (global-visual-line-mode)
  (toggle-truncate-lines)
  )

(when os-android
  (setq custom-file "~/.a-emacs-core.el")
  (load custom-file)
  (modifier-bar-mode)
  (tool-bar-mode)
  ;; multiple-cursors
  (require 'multiple-cursors)
  (global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)
  (global-set-key (kbd "C-c n") 'mc/mark-next-like-this)
  (global-set-key (kbd "C-c p") 'mc/mark-previous-like-this)
  (global-set-key (kbd "C-c m a") 'mc/mark-all-like-this)
  (global-set-key (kbd "C-c s n") 'mc/skip-to-next-like-this)
  (global-set-key (kbd "C-c s p") 'mc/skip-to-previous-like-this)
  ;; allow to use enter in multi-cursor
  (define-key mc/keymap (kbd "<return>") nil)
 )

(when os-linux
  (setq custom-file "~/.emacs-core.el")
  (load custom-file)
  (add-to-list 'default-frame-alist `(font . "JetBrains Mono-15"))

  (auto-fill-mode 0)
  (tool-bar-mode 0)
  (menu-bar-mode 0)
  (scroll-bar-mode 0)

  ;; melpa
  (add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

  ;; smex
  (use-package smex
    :bind (("M-x"    . smex)
	   ("M-X"    . smex-major-mode-commands)
	   ("C-c C-c M-x" . execute-extended-command))
    :ensure t)

  (use-package gruber-darker-theme
    :ensure t)

  ;; keymaps
  (keymap-global-set "C-," 'duplicate-line)

  ;; multiple-cursors
  (use-package multiple-cursors
    :bind (("C-S-c C-S-c" . mc/edit-lines)
	   ("C->"         . mc/mark-next-like-this)
	   ("C-<"         . mc/mark-previous-like-this)
	   ("C-c C-<"     . mc/mark-all-like-this)
	   ("C-c e l"     . mc/edit-lines)
	   :map mc/keymap
	   ("<return>" . nil))
    :ensure t)

;; ido-completing-read+
  (use-package ido-completing-read+
    :ensure t)
  (ido-ubiquitous-mode 1)
  (require 'icomplete)
  (icomplete-mode 1)

  ;; ido
  (setq ido-use-filename-at-point 'guess)
  (setq ido-enable-flex-matching t)
  (setq ido-everywhere t)
  (ido-mode 1)
  
)
