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
;; Wdired C-X C-q
;; Ref: https://www.gnu.org/software/emacs/manual/html_node/emacs/Wdired.html

;; OS detection:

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
(add-to-list 'default-frame-alist `(font . "JetBrains Mono-15"))

(setq use-short-answers t)
(global-display-line-numbers-mode 1)

;; keymaps
(keymap-global-set "C-," 'duplicate-line)

;; move-text
;;(move-text-default-bindings)

(when os-android
  (setq custom-file "~/.a-emacs-core.el")
  (load custom-file)
  (tool-bar-mode 1)
  ;; multiple-cursors
  (require 'multiple-cursors)
  (global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)
  (global-set-key (kbd "C-c n") 'mc/mark-next-like-this)
  (global-set-key (kbd "C-c p") 'mc/mark-previous-like-this)
  (global-set-key (kbd "C-c m a") 'mc/mark-all-like-this)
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
