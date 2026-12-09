;;; -*- lexical-binding: t; -*-
(setq custom-file "~/.custom.el")
(when (file-exists-p custom-file)
  (load custom-file))
(setq load-prefer-newer t)

(setq backup-directory-alist `(("." . "~/.emacs.d/backups")))
(setq auto-save-file-name-transforms `((".*" "~/.emacs.d/auto-save/" t)))
(setq create-lockfiles nil)
(dolist (dir '("~/.emacs.d/backups"
               "~/.emacs.d/auto-save"))
  (make-directory dir t))

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(require 'use-package)

(global-auto-revert-mode 1)
(delete-selection-mode 1)
(column-number-mode 1)
(tool-bar-mode 0)
(menu-bar-mode 0)
;;(electric-pair-mode 1)
(which-key-mode 1)
(recentf-mode 1)
(scroll-bar-mode 0)
(electric-indent-mode 1)
(global-display-line-numbers-mode 1)
(setq display-line-numbers-type 'relative)
(setq vc-follow-symlinks t)
(setq dired-dwim-target t)
(setq case-replace nil)

(setq split-height-threshold 20)
(setq split-width-threshold nil)

(savehist-mode 1)
(repeat-mode 1)

(setq ediff-window-setup-function 'ediff-setup-windows-plain)
(setq magit-diff-refine-hunk 'all)

(setq-default indent-tabs-mode nil)

(setq completion-ignore-case t)
(setq read-file-name-completion-ignore-case t)
(setq read-buffer-completion-ignore-case t)

(setq-default
 tab-width 4
 c-basic-offset 4
 cperl-indent-level 4
 c-ts-mode-indent-offset 4)

(defalias 'yes-or-no-p 'y-or-n-p)

(use-package gruber-darker-theme
  :ensure t
  :init
  (load-theme 'gruber-darker t))

(use-package vertico
  :ensure t
  :init
  (vertico-mode 1))
(use-package vertico-quick
  :after vertico
  :ensure nil
  :bind (:map vertico-map ("M-q" . vertico-quick-exit)))
(use-package vertico-directory
  :after vertico
  :bind (:map vertico-map
              ("M-DEL" . vertico-directory-delete-word)))

(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides nil))

(setq completion-category-overrides
      '((file (styles basic partial-completion))))

(use-package consult
  :ensure t
  :bind
  (("M-s l" . consult-line)
   ("M-s i" . consult-imenu)
   ("C-x b" . consult-buffer)
   ("M-y" . consult-yank-pop)
   ("C-c r" . consult-ripgrep)))

(use-package consult-eglot
  :ensure t
  :after eglot
  :bind (:map eglot-mode-map
              ("M-s s" . consult-eglot-symbols)))

(use-package marginalia
  :ensure t
  :init
  (marginalia-mode 1))

(setq inhibit-startup-message t)
(setq initial-scratch-message nil)

(global-set-key (kbd "M-.") #'xref-find-definitions)
(global-set-key (kbd "M-,") #'xref-find-references)
(global-set-key (kbd "M-[") #'xref-go-back)
(global-set-key (kbd "M-]") #'xref-go-forward)
(global-set-key (kbd "C-c c") 'compile)

(setq dired-listing-switches "-alh")

(use-package magit
  :ensure t)

(use-package exec-path-from-shell
  :ensure t
  :config
  (exec-path-from-shell-initialize)
  (exec-path-from-shell-copy-env "PATH"))

(defun duplicate-line ()
  (interactive)
  (undo-boundary)
  (atomic-change-group
    (if (use-region-p)
        (let* ((beg (region-beginning))
               (end (region-end))
               (text (buffer-substring beg end))
               (orig-point (point))
               (orig-mark (mark)))
          (goto-char end)
          (insert text)
          (set-mark orig-mark)
          (goto-char orig-point)
          (activate-mark)
          (setq deactivate-mark nil))

      (let ((orig-point (point))
            (text (buffer-substring
                   (line-beginning-position)
                   (line-end-position))))
        (end-of-line)
        (newline)
        (insert text)
        (goto-char orig-point))))
  (undo-boundary))

(global-unset-key (kbd "C-z"))
(global-set-key (kbd "C-z") 'duplicate-line)

(use-package avy
  :ensure t
  :bind
  (("M-j" . avy-goto-char)
   ("M-k" . avy-goto-line)))

(use-package move-text
  :ensure t
  :bind
  (("M-p" . move-text-up)
   ("M-n" . move-text-down)))

(use-package multiple-cursors
  :ensure t
  :bind
  (("C-," . mc/mark-previous-like-this)
   ("C-." . mc/mark-next-like-this)
   ("C-<" . mc/skip-to-previous-like-this)
   ("C->" . mc/skip-to-next-like-this)
   ("C-c C-," . mc/mark-all-like-this)
   ("C-c C-n" . mc/insert-numbers)
   ("C-c C-l" . mc/insert-letters)
   ("C-c C-m" . mc/edit-lines)))

(use-package wrap-region
  :ensure t
  :config
  (wrap-region-global-mode t))

(use-package expand-region
  :ensure t
  :bind
  (("C-=" . er/expand-region)
   ("C--" . er/contract-region)))

(use-package change-inner
  :ensure t
  :bind
  (("M-o" . change-inner)
   ("M-O" . change-outer)))

(use-package embrace
  :ensure t
  :bind
  (("C-c s a" . embrace-add)
   ("C-c s c" . embrace-change)
   ("C-c s d" . embrace-delete)))

(use-package avy-zap
  :ensure t
  :bind
  (("M-z" . avy-zap-up-to-char-dwim)
   ("M-Z" . avy-zap-to-char-dwim)))

(use-package ace-window
  :ensure t
  :bind
  (("M-0" . ace-window)))

(use-package rainbow-mode
  :ensure t
  :hook ((prog-mode css-mode html-mode vue-ts-mode) . rainbow-mode))

(use-package rust-mode
  :ensure t)

(use-package glsl-mode
  :ensure t)

(use-package markdown-mode
  :ensure t)

(use-package typst-ts-mode
  :ensure t)

(use-package typst-preview
  :ensure t)

(use-package csharp-mode
  :ensure t)

(use-package csproj-mode
  :ensure t)

(use-package typescript-mode
  :ensure t)

(use-package lua-mode
    :ensure t)

(use-package haskell-mode
    :ensure t)

(use-package vundo
  :ensure t
  :bind ("C-x u" . vundo))

(use-package dape
  :ensure t
  :custom
  (dape-buffer-window-arrangement 'right)
  :config
  (add-hook 'dape-start-hook (lambda () (save-some-buffers t t)))
  (add-hook 'dape-display-source-hook #'pulse-momentary-highlight-one-line)
  (dape-breakpoint-global-mode))

(setq treesit-language-source-alist
      '((vue "https://github.com/ikatyang/tree-sitter-vue")))

(use-package treesit-auto
  :ensure t
  :custom
  (treesit-auto-install 'prompt)
  :config
  (treesit-auto-add-to-auto-mode-alist 'all)
  (global-treesit-auto-mode))

(add-to-list 'load-path "~/.emacs.d/vue-ts-mode")
(require 'vue-ts-mode)

(setq major-mode-remap-alist
      '((rust-mode . rust-ts-mode)
        (typescript-mode . typescript-ts-mode)
        (python-mode . python-ts-mode)))

(setq vue-ts-mode-indent-offset 4)
(setq typescript-ts-mode-indent-offset 4)
(setq css-ts-mode-indent-offset 4)

(defun my/toggle-flycheck ()
  "Toggle flycheck and its eglot integration together."
  (interactive)
  (if global-flycheck-mode
      (progn
        (global-flycheck-eglot-mode -1)
        (global-flycheck-mode -1)
        (message "Flycheck off"))
    (global-flycheck-mode 1)
    (global-flycheck-eglot-mode 1)
    (message "Flycheck on")))

(use-package flycheck
  :ensure t
  :init
  (global-flycheck-mode -1)
  :bind
  (("C-c f" . my/toggle-flycheck)
   ("C-c p" . flycheck-previous-error)
   ("C-c n" . flycheck-next-error)))

(defvar-keymap flycheck-error-repeat-map
  :repeat t
  "n" #'flycheck-next-error
  "p" #'flycheck-previous-error)

(use-package flycheck-eglot
  :ensure t
  :after (flycheck eglot))

(use-package corfu
  :ensure t
  :custom
  (corfu-auto nil)
  :init
  (global-corfu-mode 1)
  :config
  (setq completion-in-region-function #'corfu-completion-in-region))

(dolist (c (string-to-list "!\"#$%&'()*+,-./:;<=>?@[\\]^_`{|}~"))
  (set-char-table-range composition-function-table c
    '(["[!-/:-@\\[-`{-~]+" 0 font-shape-gstring])))

(use-package eldoc
  :bind
  (("C-c h" . eldoc-doc-buffer)))

(use-package eldoc-box
  :ensure t
  :bind
  (("C-c k" . eldoc-box-help-at-point))
  :config
  (setq eldoc-box-clear-with-C-g t))

(use-package eglot
  :bind
  (("C-c C-r" . eglot-rename)
   ("C-c C-f" . eglot-format)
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

  :config
  (setq eglot-stay-out-of '(flymake))
  (add-to-list 'eglot-server-programs
			   '((c-mode c-ts-mode c++-mode c++-ts-mode) . ("clangd")))
  (add-to-list 'eglot-server-programs
               '((csharp-mode csharp-ts-mode) . ("roslyn-language-server" "--stdio" "--autoLoadProjects")))
  (add-to-list 'eglot-server-programs
			   '((python-mode python-ts-mode) . ("pylsp")))
  (add-to-list 'eglot-server-programs
               `((rust-mode rust-ts-mode) . ("rust-analyzer" :initializationOptions
                                             (:procMacro (:enable t)))))
  (add-to-list 'eglot-server-programs
			   '((typescript-mode typescript-ts-mode) . ("typescript-language-server" "--stdio")))

(setq eglot-events-buffer-config '(:size 0))
(add-hook 'eglot-managed-mode-hook
		  (lambda ()
			(eglot-inlay-hints-mode -1))))
