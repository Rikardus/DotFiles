;;; .emacs --- Configuração pessoal do GNU Emacs -*- lexical-binding: t; -*-

;;; ============================================================================
;;; 1. Inicialização e interface mínima
;;; ============================================================================

;; Desativa barras gráficas para ganhar espaço útil na tela.
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)

;; Evita a tela de boas-vindas ao abrir o Emacs.
(setq inhibit-startup-screen t)

;;; ============================================================================
;;; 2. Aparência, tipografia e geometria da janela
;;; ============================================================================

;; Tema escuro nativo de alto contraste (o segundo argumento 't' evita prompt).
(load-theme 'modus-vivendi-tinted t)

;; Fonte padrão em 16pt (160 décimos de ponto; ajuste conforme o monitor).
(set-face-attribute 'default nil :height 160)

;; Exibe linha e coluna atuais na mode-line.
(column-number-mode 1)

;; Numeração relativa para facilitar saltos de linha; ativa globalmente.
(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)

;; Abre a janela principal maximizada por padrão.
(add-to-list 'default-frame-alist '(fullscreen . maximized))

;;; ============================================================================
;;; 3. Arquivos de backup e auto-save
;;; ============================================================================

;; Centraliza arquivos de backup (~) fora do diretório do projeto.
(setq backup-directory-alist
      `(("." . ,(expand-file-name "backups" user-emacs-directory))))

;; Centraliza arquivos de auto-save (#arquivo#) em uma pasta dedicada.
(setq auto-save-file-name-transforms
      `((".*" ,(expand-file-name "auto-saves/" user-emacs-directory) t)))

;;; ============================================================================
;;; 4. Linguagem C (estilo Linux Kernel)
;;; ============================================================================

;; Define o estilo "linux" e recuo base de 8 colunas para código C.
(setq c-default-style "linux"
      c-basic-offset 8)

;; Garante TABs reais de 8 colunas apenas nos buffers em c-mode.
(add-hook 'c-mode-hook
          (lambda ()
            (setq-local indent-tabs-mode t
                        tab-width 8)))

;;; ============================================================================
;;; 5. Buffers auxiliares e foco de compilação
;;; ============================================================================

;; Unifica *compilation* e *eshell* em um painel inferior de 28% da altura.
;; (Removida a regra anterior exclusiva de *compilation* para evitar conflito.)
(add-to-list 'display-buffer-alist
             '("\\*\\(compilation\\|eshell\\)\\*"
               (display-buffer-reuse-window
                display-buffer-in-side-window)
               (side . bottom)
               (slot . 0)
               (window-height . 0.28)
               (dedicated . nil)))

;; Move o foco automaticamente para a janela *compilation* quando ela abre.
(defun meu/compile-focus-window (_proc)
  "Move o cursor para a janela de compilação após iniciar."
  (when-let ((win (get-buffer-window "*compilation*" t)))
    (select-window win)))

(add-hook 'compilation-start-hook #'meu/compile-focus-window)

;;; ============================================================================
;;; 6. Atalhos globais
;;; ============================================================================

;; Abre (ou alterna para) o Eshell com C-c s.
(global-set-key (kbd "C-c s") #'eshell)

;;; .emacs ends here
