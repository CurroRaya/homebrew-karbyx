# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Francisco José Raya García (Curro) y los colaboradores de Karbyx

# Karbyx se compila en tu Mac desde el código: no hace falta cuenta de Apple.
class Karbyx < Formula
  desc "Agente de programación para macOS con los modelos que tienes en casa"
  homepage "https://github.com/CurroRaya/karbyx"
  url "https://github.com/CurroRaya/karbyx/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "e24e1fc4f52dce14c8ab38c49d766934be909de8561adc90337c8b22c6c2ef8d"
  license "GPL-3.0-or-later"
  head "https://github.com/CurroRaya/karbyx.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos

  def install
    # Crea Karbyx.app (con su icono y firmada para este Mac) y el CLI de consumo.
    system "scripts/bundle.sh"
    prefix.install "target/release/Karbyx.app"
    bin.install_symlink prefix/"Karbyx.app/Contents/MacOS/karbyx-app"
    system "cargo", "install", *std_cargo_args(path: "crates/karbyx-usage")
  end

  def caveats
    <<~EOS
      Para abrir Karbyx con Spotlight (⌘Espacio) o anclarla al Dock:
        mkdir -p ~/Applications && ln -sf #{opt_prefix}/Karbyx.app ~/Applications/Karbyx.app

      También se abre desde la terminal con: karbyx-app
    EOS
  end

  test do
    assert_path_exists prefix/"Karbyx.app/Contents/MacOS/karbyx-app"
    assert_match "Consumo de tokens", shell_output("#{bin}/karbyx-usage --help")
  end
end
