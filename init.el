;; ==============================
;; Archivo de configuración de Emacs
;; ==============================

;; Repositorios de paquetes (MELPA)
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(add-to-list 'package-archives '("melpa-stable" . "https://stable.melpa.org/packages/") t)
(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))

;; Gestor de paquetes 'use-package'
(unless (package-installed-p 'use-package)
  (package-install 'use-package))

(require 'use-package)
(setq use-package-always-ensure t) ; Instalar paquetes automáticamente

;; ==============================
;; Configuración de Common Lisp (SLIME)
;; ==============================

(use-package slime
  :init
  (setq slime-lisp-implementations '((sbcl ("C:/Program Files/Steel Bank Common Lisp/sbcl.exe"))))
  :config
  ;; ¡¡CORREGIDO!! 'slime-setup' se llama UNA VEZ en la sección de slime-company.
  ;; (slime-setup '(slime-fancy))
  (setq slime-complete-symbol-function 'slime-fuzzy-complete-symbol)
  (setq slime-autodoc-use-multiline-p t))

;; ==============================
;; Ivy / Counsel (Búsqueda y Comandos Mejorados)
;; ==============================

(use-package ivy
  :init (ivy-mode 1)
  :bind (:map ivy-minibuffer-map
              ("TAB" . ivy-alt-done)
              ("C-l" . ivy-alt-done)
              ("C-j" . ivy-next-line)
              ("C-k" . ivy-previous-line)
              :map ivy-switch-buffer-map
              ("C-k" . ivy-previous-line)
              ("C-l" . ivy-done)
              ("C-d" . ivy-switch-buffer-kill)
              :map ivy-reverse-i-search-map
              ("C-k" . ivy-previous-line)
              ("C-d" . ivy-reverse-i-search-kill)))

(use-package swiper
  :bind (("C-s" . swiper)
         ("C-S-s" . swiper-isearch-thing-at-point)))

(use-package counsel
  :bind (("M-x" . counsel-M-x)
         ("C-x b" . counsel-ibuffer)
         ("C-x C-f" . counsel-find-file)
         ("C-x d" . counsel-dired)
         :map minibuffer-local-map
         ("C-r" . 'counsel-minibuffer-history))
  :config
  (setq ivy-initial-inputs-alist nil))

(use-package ivy-rich
  :init (ivy-rich-mode 1)
  :config
  (setcdr (assq 't ivy-format-functions-alist) #'ivy-format-function-line))

(use-package all-the-icons
  :if (display-graphic-p))

(use-package all-the-icons-ivy-rich
  :init (all-the-icons-ivy-rich-mode 1))

;; ==============================
;; Utilidades de Programación
;; ==============================

;; ----- Autocompletado -----
(use-package company
  :bind (:map company-active-map
              ("<tab>" . company-complete-selection))
  :config
  (global-company-mode 1))

;; ----- Conexión Slime <-> Company -----
(use-package slime-company
  :after (slime company)
  :config
  ;; ¡¡CORREGIDO!! Se llama a slime-setup una sola vez con TODAS las extensiones
  (slime-setup '(slime-fancy slime-company))
  (setq slime-company-completion 'fuzzy))

;; ----- Undo tree -----
(use-package undo-tree
  :bind (("C-x u" . undo-tree-visualize)
         ("C-?" . undo-tree-redo))
  :config
  (global-undo-tree-mode 1))

;; ----- Multiple cursors -----
(use-package multiple-cursors
  :bind (("C-S-c" . mc/edit-lines)
         ("C-S-<mouse-1>" . mc/add-cursor-on-click))
  :config
  (define-key mc/keymap (kbd "<return>") nil))

;; ----- Projectile (Gestor de Proyectos) -----
(use-package projectile
  :init (projectile-mode 1)
  :bind (:map projectile-mode-map
              ("s-p" . projectile-command-map) ; "s" es la tecla Super/Windows
              ("C-c p" . projectile-command-map))
  :config
  (setq projectile-use-git-grep t))

;; ==============================
;; Configuración de Backups y Auto-guardado
;; ==============================

;; ¡¡ARREGLADO!! Se usa ` (backquote) y , (coma) para evaluar las funciones
(setq backup-directory-alist `(("." . ,(expand-file-name "tmp/backups/" user-emacs-directory))))
(make-directory (expand-file-name "tmp/auto-saves/" user-emacs-directory) t)
(setq auto-save-list-file-prefix (expand-file-name "tmp/auto-saves/sessions/" user-emacs-directory))
(setq auto-save-file-name-transforms `(("." ,(expand-file-name "tmp/auto-saves/" user-emacs-directory) t)))

;; ==============================
;; Paquetes de Interfaz y Tema Visual
;; ==============================

(use-package vscode-dark-plus-theme
  :config
  (load-theme 'vscode-dark-plus t))

(use-package doom-modeline
  :init (doom-modeline-mode 1))

;; ==============================
;; Configuración Visual (Sin paquetes)
;; ==============================

(setq inhibit-startup-message t)
(setq initial-scratch-message nil)
(scroll-bar-mode -1)
(horizontal-scroll-bar-mode -1)
(tool-bar-mode -1)
(tooltip-mode -1)
(menu-bar-mode -1)
(set-fringe-mode 10)
(add-to-list 'initial-frame-alist '(fullscreen . maximized))
(setq frame-resize-pixelwise t)
(delete-selection-mode 1)
(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)
(set-face-attribute 'default nil :height 120) 
(prefer-coding-system 'utf-8)
(setq x-select-request-type '(UTF8_STRING COMPOUND_TEXT TEXT STRING))
(blink-cursor-mode 0)

;; --- Configuración de Números de Línea ---
(column-number-mode t) 
(global-display-line-numbers-mode t) 
(dolist (mode '(eshell-mode-hook))
  (add-hook mode (lambda () (display-line-numbers-mode 0))))

;; --- Electric pair (de la imagen) ---
(add-hook 'emacs-lisp-mode-hook       #'electric-pair-mode)
(add-hook 'eval-expression-minibuffer-setup-hook #'electric-pair-mode)
(add-hook 'ielm-mode-hook             #'electric-pair-mode)
(add-hook 'lisp-mode-hook             #'electric-pair-mode)
(add-hook 'lisp-interaction-mode-hook #'electric-pair-mode)
(add-hook 'scheme-mode-hook           #'electric-pair-mode)

;; --- Show paren (de la imagen) ---
(add-hook 'emacs-lisp-mode-hook       #'show-paren-mode)
(add-hook 'eval-expression-minibuffer-setup-hook #'show-paren-mode)
(add-hook 'ielm-mode-hook             #'show-paren-mode)
(add-hook 'lisp-mode-hook             #'show-paren-mode)
(add-hook 'lisp-interaction-mode-hook #'show-paren-mode)
(add-hook 'scheme-mode-hook           #'show-paren-mode)

;; Atajos para cambiar tamaño de fuente (Zoom)
(global-set-key (kbd "C-+") #'text-scale-increase)
(global-set-key (kbd "C--") #'text-scale-decrease)
(global-set-key (kbd "<C-wheel-up>") #'text-scale-increase)
(global-set-key (kbd "<C-wheel-down>") #'text-scale-decrease)

;; --- FIN DE LA CONFIGURACIÓN MANUAL ---

(setq initial-buffer-choice "C:/Users/gonza/OneDrive/Documentos/ProLog/main.lisp")