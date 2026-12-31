;; Emacs config  -*- lexical-binding: t; -*-

;; Package initialiser
(package-initialize)
(setq package-install-upgrade-built-in t)

;; Removing toolbar, menubar, scrollbar
(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)

;; Completion for M-x
(ido-mode 1)
(ido-everywhere 1)

;; Add column numbers and relative line numbers
(column-number-mode 1)
(global-display-line-numbers-mode 1)

;; Loading the package manager
(load-file "~/rc.el")

;; Theme
(rc/require-theme 'tokyo-night)

;; Fonts
(add-to-list 'default-frame-alist `(font . "Iosevka NFP-15"))

;; Smex
(rc/require 'smex)
(global-set-key (kbd "M-x") 'smex)
(global-set-key (kbd "C-c C-c M-x") 'execute-extended-command)

;; Multiple Cursor
(rc/require 'multiple-cursors)
(global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)
(global-set-key (kbd "C->")         'mc/mark-next-like-this)
(global-set-key (kbd "C-<")         'mc/mark-previous-like-this)
(global-set-key (kbd "C-c C-<")     'mc/mark-all-like-this)
(global-set-key (kbd "C-\"")        'mc/skip-to-next-like-this)
(global-set-key (kbd "C-:")         'mc/skip-to-previous-like-this)

;; Magit
(require 'seq)
(rc/require 'magit)
(setq magit-display-buffer-function
      #'magit-display-buffer-fullframe-status-v1)

;; Company
(rc/require 'company)
(global-company-mode)
(custom-set-variables)
