;;; -*- lexical-binding: t; -*-

;; Layout (use `outline-minor-mode' or `consult-line' on ";;; N." to jump):
;;
;;   1. Bootstrap            custom-file, package archives, use-package
;;   2. Files & backups
;;   3. Editor behavior      general settings, indentation, windows
;;   4. Appearance           theme, line numbers, ligatures, colors
;;   5. Minibuffer           vertico, orderless, consult, marginalia
;;   6. Completion at point  corfu
;;   7. Navigation           xref, avy, ace-window
;;   8. Editing              duplicate, move, multiple cursors, surround, undo
;;   9. Tools                magit, dired, compile, debugger, shell PATH
;;  10. Languages            major modes, tree-sitter, vue
;;  11. LSP & diagnostics    eldoc, flymake, eglot
;;
;; Reserved key prefixes: C-c m (multiple-cursors), C-c s (embrace).
;; Toggle flymake with C-c d; eglot binds (C-c r/f/a) live in 11.


;;; 1. Bootstrap ==============================================================

(setq custom-file "~/.custom.el")
(when (file-exists-p custom-file)
  (load custom-file))

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(require 'use-package)
(setq use-package-always-ensure t)


;;; 2. Files & backups ========================================================

(setopt backup-directory-alist `(("." . "~/.emacs.d/backups")))
(setq auto-save-file-name-transforms `((".*" "~/.emacs.d/auto-save/" t)))
(setq backup-by-copying t)
(setq create-lockfiles nil)
(dolist (dir '("~/.emacs.d/backups"
               "~/.emacs.d/auto-save"))
  (make-directory dir t))

(global-auto-revert-mode 1)
(recentf-mode 1)
(savehist-mode 1)
(setopt vc-follow-symlinks t)


;;; 3. Editor behavior ========================================================

;;;; General

(delete-selection-mode 1)
(electric-indent-mode 1)
;;(electric-pair-mode 1)
(which-key-mode 1)
(repeat-mode 1)
(setopt use-short-answers t)
(setopt case-replace nil)

;;;; Indentation

(setq-default indent-tabs-mode nil)
(setq-default
 tab-width 4
 c-basic-offset 4
 cperl-indent-level 4
 c-ts-mode-indent-offset 4)

;;;; Completion matching

(setopt completion-ignore-case t)
(setopt read-file-name-completion-ignore-case t)
(setopt read-buffer-completion-ignore-case t)

;;;; Windows

(setopt split-height-threshold 20)
(setopt split-width-threshold nil)
(setopt ediff-window-setup-function 'ediff-setup-windows-plain)


;;; 4. Appearance =============================================================

(use-package gruber-darker-theme
  :init
  (load-theme 'gruber-darker t))

(column-number-mode 1)
(global-display-line-numbers-mode 1)
(setopt display-line-numbers-type 'relative)

;; Shape runs of punctuation as ligatures (needs a ligature font, e.g. Iosevka).
(dolist (c (string-to-list "!\"#$%&'()*+,-./:;<=>?@[\\]^_`{|}~"))
  (set-char-table-range composition-function-table c
    '(["[!-/:-@\\[-`{-~]+" 0 font-shape-gstring])))

(use-package rainbow-mode
  :hook ((css-mode css-ts-mode html-mode mhtml-mode vue-ts-mode) . rainbow-mode))


;;; 5. Minibuffer =============================================================

(use-package vertico
  :init
  (vertico-mode 1))
(use-package vertico-quick
  :after vertico
  :ensure nil
  :bind (:map vertico-map ("M-q" . vertico-quick-exit)))
(use-package vertico-directory
  :after vertico
  :ensure nil
  :bind (:map vertico-map
              ("M-DEL" . vertico-directory-delete-word)))

(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides '((file (styles basic partial-completion)))))

(use-package consult
  :bind
  (("M-s l" . consult-line)
   ("M-s i" . consult-imenu)
   ("C-x b" . consult-buffer)
   ("M-y" . consult-yank-pop)))

(use-package consult-eglot
  :after eglot
  :bind (:map eglot-mode-map
              ("M-s s" . consult-eglot-symbols)))

(use-package marginalia
  :init
  (marginalia-mode 1))


;;; 6. Completion at point ====================================================

(use-package corfu
  :custom
  (corfu-auto nil)
  :init
  (global-corfu-mode 1))


;;; 7. Navigation =============================================================

(global-set-key (kbd "M-.") #'xref-find-definitions)
(global-set-key (kbd "M-,") #'xref-find-references)
(global-set-key (kbd "M-[") #'xref-go-back)
(global-set-key (kbd "M-]") #'xref-go-forward)

(use-package avy
  :bind
  (("M-j" . avy-goto-char)
   ("M-k" . avy-goto-line)))

(use-package ace-window
  :bind
  (("M-0" . ace-window)))


;;; 8. Editing ================================================================

(global-set-key (kbd "C-z") #'duplicate-dwim)

(use-package move-text
  :bind
  (("M-p" . move-text-up)
   ("M-n" . move-text-down)))

(use-package multiple-cursors
  :bind
  (("C-," . mc/mark-previous-like-this)
   ("C-." . mc/mark-next-like-this)
   ("C-<" . mc/skip-to-previous-like-this)
   ("C->" . mc/skip-to-next-like-this)
   ("C-c m ," . mc/mark-all-like-this)
   ("C-c m n" . mc/insert-numbers)
   ("C-c m l" . mc/insert-letters)
   ("C-c m m" . mc/edit-lines)))

(use-package expand-region
  :bind
  (("C-=" . er/expand-region)
   ("C--" . er/contract-region)))

(use-package change-inner
  :bind
  (("M-o" . change-inner)
   ("M-O" . change-outer)))

(use-package wrap-region
  :config
  (wrap-region-global-mode t))

(use-package embrace
  :bind
  (("C-c s a" . embrace-add)
   ("C-c s c" . embrace-change)
   ("C-c s d" . embrace-delete)))

(use-package avy-zap
  :bind
  (("M-z" . avy-zap-up-to-char-dwim)
   ("M-Z" . avy-zap-to-char-dwim)))

(use-package vundo
  :bind ("C-x u" . vundo))


;;; 9. Tools ==================================================================

;;;; Shell environment

(use-package exec-path-from-shell
  :config
  (exec-path-from-shell-initialize))

;;;; Git

(use-package magit
  :custom
  (magit-diff-refine-hunk 'all))

;;;; Dired

(setopt dired-dwim-target t)
(setopt dired-listing-switches "-alh")

;;;; Compile & debug

(global-set-key (kbd "C-c c") 'compile)

(use-package dape
  :custom
  (dape-buffer-window-arrangement 'right)
  :config
  (add-hook 'dape-start-hook (lambda () (save-some-buffers t t)))
  (add-hook 'dape-display-source-hook #'pulse-momentary-highlight-one-line)
  (dape-breakpoint-global-mode))


;;; 10. Languages =============================================================

;;;; Major modes

(use-package rust-mode)
(use-package glsl-mode)
(use-package markdown-mode)
(use-package typst-ts-mode)
(use-package typst-preview)
(use-package csharp-mode)
(use-package csproj-mode)
(use-package typescript-mode)
(use-package lua-mode)
(use-package haskell-mode)

;;;; Tree-sitter

(setopt treesit-language-source-alist
        '((vue "https://github.com/ikatyang/tree-sitter-vue")))

(use-package treesit-auto
  :custom
  (treesit-auto-install 'prompt)
  :config
  (treesit-auto-add-to-auto-mode-alist 'all)
  (global-treesit-auto-mode))

;;;; Vue (local checkout)

(when (file-exists-p "~/.emacs.d/vue-ts-mode/vue-ts-mode.el")
  (add-to-list 'load-path "~/.emacs.d/vue-ts-mode")
  (require 'vue-ts-mode)
  (setq vue-ts-mode-indent-offset 4))

;;;; Indent offsets

(setq typescript-ts-mode-indent-offset 4)
(setq css-ts-mode-indent-offset 4)


;;; 11. LSP & diagnostics =====================================================

;;;; Documentation

(use-package eldoc
  :ensure nil
  :bind
  (("C-c h" . eldoc-doc-buffer)))

(use-package eldoc-box
  :bind
  (("C-c k" . eldoc-box-help-at-point))
  :config
  (setq eldoc-box-clear-with-C-g t))

;;;; Flymake (off by default; C-c d toggles per buffer)

(use-package flymake
  :ensure nil
  :bind
  (("C-c d" . flymake-mode)
   :map flymake-mode-map
   ("C-c n" . flymake-goto-next-error)
   ("C-c p" . flymake-goto-prev-error)))

(defvar-keymap flymake-error-repeat-map
  :repeat t
  "n" #'flymake-goto-next-error
  "p" #'flymake-goto-prev-error)

;;;; Eglot

(use-package eglot
  :ensure nil
  :bind
  (:map eglot-mode-map
        ("C-c r" . eglot-rename)
        ("C-c f" . eglot-format)
        ("C-c a" . eglot-code-actions))
  :hook ((c-mode             . eglot-ensure)
         (c-ts-mode          . eglot-ensure)
         (c++-mode           . eglot-ensure)
         (c++-ts-mode        . eglot-ensure)
         (csharp-mode        . eglot-ensure)
         (csharp-ts-mode     . eglot-ensure)
         (rust-mode          . eglot-ensure)
         (rust-ts-mode       . eglot-ensure)
         (python-mode        . eglot-ensure)
         (python-ts-mode     . eglot-ensure)
         (haskell-mode       . eglot-ensure)
         (haskell-ts-mode    . eglot-ensure)
         (typescript-mode    . eglot-ensure)
         (typescript-ts-mode . eglot-ensure))
  :custom
  (eglot-events-buffer-config '(:size 0))
  (eglot-ignored-server-capabilities '(:inlayHintProvider))
  :config
  ;; Eglot enables flymake itself; keep it off until toggled with C-c d.
  (add-hook 'eglot-managed-mode-hook (lambda () (flymake-mode -1)))
  (add-to-list 'eglot-server-programs
               '((csharp-mode csharp-ts-mode) . ("roslyn-language-server" "--stdio" "--autoLoadProjects")))
  (add-to-list 'eglot-server-programs
               `((rust-mode rust-ts-mode) . ("rust-analyzer" :initializationOptions
                                             (:procMacro (:enable t))))))
