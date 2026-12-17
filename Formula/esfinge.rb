# Plantilla de la fórmula de Esfinge. `canales.yml` la rellena en cada versión y la empuja a
# webcafeina/homebrew-esfinge como Formula/esfinge.rb.
#
# **Esto es la línea de comandos, no la aplicación.** La ventana va en el cask de al lado
# (esfinge-cask.rb), que es lo que quiere quien usa un Mac de escritorio; esta fórmula es para
# tuberías y guiones, y sirve también en Linux.
#
# Son binarios ya compilados, uno por objetivo, y en un tap propio eso es lo normal: `brew style`
# lo marca porque es una regla del repositorio oficial, que compila desde el código. Y una fórmula
# **no se pone en cuarentena**, así que macOS no bloquea el binario aunque Esfinge no esté firmada
# (ADR 0012) — al contrario que el cask, que sí necesita quitarla.
#
# Lo que **no** instala: `esfinge-mcp` y `esfinge-puente`. El primero solo traduce para un agente y
# necesita la ventana abierta para llegar a la bóveda; el segundo lo lanza el navegador por un
# manifiesto que instala la aplicación. Sin ventana no hacen nada, así que ponerlos en el PATH sería
# ofrecer dos órdenes que no pueden funcionar.
class Esfinge < Formula
  desc "Cifra y descifra contraseñas y ficheros con una clave"
  homepage "https://esfinge.webcafeina.com/"
  version "2.90.0"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.90.0/esfinge-2.90.0-darwin-arm64"
      sha256 "264d8c8d3f13481d1fe19c1221a11fe0394f45730ba3c18216f49fa454faffbc"
    end
    on_intel do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.90.0/esfinge-2.90.0-darwin-amd64"
      sha256 "c7e86ab9417f4455e5b2866113de41545b43c7e37198773649b5d8a258bfe079"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.90.0/esfinge-2.90.0-linux-arm64"
      sha256 "6f50598c6df1f6e213809e1e647a1611f7ff6cb3c2be2efe20f13f7c3d17293e"
    end
    on_intel do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.90.0/esfinge-2.90.0-linux-amd64"
      sha256 "59a25b019e67dbf77046d4e3ed00d2d70f2aeb0a9cdccb702172f60573dc11bf"
    end
  end

  def install
    # Lo que se descarga es **el binario pelado**, no un paquete: llega con el nombre de su
    # objetivo —esfinge-2.65.3-darwin-arm64— y hay que renombrarlo al instalarlo, porque lo que la
    # gente escribe es «esfinge».
    bin.install Dir["esfinge-*"].first => "esfinge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/esfinge --version")
  end
end
