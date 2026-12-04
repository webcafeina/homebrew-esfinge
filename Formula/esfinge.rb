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
  version "2.86.0"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.86.0/esfinge-2.86.0-darwin-arm64"
      sha256 "91a7a3d9df675c883f39bcde954add3dc545b3541fa15fbcf2d45d14ac34f8c6"
    end
    on_intel do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.86.0/esfinge-2.86.0-darwin-amd64"
      sha256 "9d9ffb3910f3416af356185883351c21dfc1cdcddc028a8c2e03a4cbc5eaf2ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.86.0/esfinge-2.86.0-linux-arm64"
      sha256 "3e555f1086f932625baf293de56d0798c59a3120cd20a3b6cbd7afbe0fea1b20"
    end
    on_intel do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.86.0/esfinge-2.86.0-linux-amd64"
      sha256 "0e98bbb51cc2a3b7545ecfd88deb125c6f58762c37e58a730fba3a014da806be"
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
