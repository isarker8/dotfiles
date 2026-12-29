;; Emacs config  -*- lexical-binding: t; -*-

;; Removing toolbar, menubar, scrollbar
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)

;; Add column numbers and relative line numbers
(global-display-line-numbers-mode 1)

;; Fonts
(add-to-list 'default-frame-alist `(font . "JetBrainsMono NFP-15"))

(deftheme tokyonight "A static Tokyo Night inspired theme")

(custom-theme-set-faces
 'tokyonight
 '(default ((t (:foreground "#c0caf5" :background "#1a1b26"))))
 '(cursor ((t (:background "#c0caf5"))))
 '(region ((t (:background "#292e42"))))
 '(highlight ((t (:background "#292e42"))))
 '(fringe ((t (:background "#1a1b26"))))
 '(minibuffer-prompt ((t (:foreground "#7aa2f7" :weight bold))))
 '(font-lock-comment-face ((t (:foreground "#565f89" :slant italic))))
 '(font-lock-string-face ((t (:foreground "#9ece6a"))))
 '(font-lock-keyword-face ((t (:foreground "#bb9af7"))))
 '(font-lock-function-name-face ((t (:foreground "#7aa2f7"))))
 '(font-lock-variable-name-face ((t (:foreground "#c0caf5"))))
 '(font-lock-constant-face ((t (:foreground "#ff9e64"))))
 '(font-lock-type-face ((t (:foreground "#2ac3de"))))
 '(font-lock-builtin-face ((t (:foreground "#7dcfff")))))

(provide-theme 'tokyonight)
(enable-theme 'tokyonight)
