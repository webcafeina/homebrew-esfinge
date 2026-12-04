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
  version "2.85.2"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.85.2/esfinge-2.85.2-darwin-arm64"
      sha256 "f459a57d4cf5b7d059ffaf943b3c4cb0aaec997b519138b0c5402a5d9124b1a5"
    end
    on_intel do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.85.2/esfinge-2.85.2-darwin-amd64"
      sha256 "28ad6ee111c9c97ad5c3669c82d399963ab9f649d894ba9860bfd16796289aa3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.85.2/esfinge-2.85.2-linux-arm64"
      sha256 "36a506367f45545c3593c79c905f7173cc58fffd148b85d8bc1fe602fa6d4a43"
    end
    on_intel do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.85.2/esfinge-2.85.2-linux-amd64"
      sha256 "cac1e4dcaaa311937ba7279ed8b395fbc21015171e8e847cc54eb3442cbe1713"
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
