# Karbyx para Homebrew

Instala [Karbyx](https://github.com/CurroRaya/karbyx), el agente de programación
para macOS con tus modelos locales, compilándolo en tu Mac:

```bash
brew install curroraya/karbyx/karbyx
```

Necesitas las herramientas de línea de comandos de Xcode (`xcode-select --install`);
Homebrew instala Rust para compilarlo. La primera vez tarda unos minutos.

Para abrirla con Spotlight o anclarla al Dock:

```bash
mkdir -p ~/Applications && ln -sf "$(brew --prefix karbyx)/Karbyx.app" ~/Applications/Karbyx.app
```

Actualizar: `brew upgrade karbyx`. Desinstalar: `brew uninstall karbyx`.

Software libre con licencia GPL-3.0 o posterior.
