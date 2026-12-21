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
  version "2.95.1"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.95.1/esfinge-2.95.1-darwin-arm64"
      sha256 "4e7e0a45752cf63edd0e97ff6c49b39b86181cb24a398e22e49e13afa1760861"
    end
    on_intel do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.95.1/esfinge-2.95.1-darwin-amd64"
      sha256 "d3a3d1101e14bea0408fec3c34d0e1e09bff7a4abac40002a55d5b0020b55b48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.95.1/esfinge-2.95.1-linux-arm64"
      sha256 "320ec0f26b9b6a5d9086ecb2fea05403b0ada04eebdd9b12f82e51ddb702dea8"
    end
    on_intel do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.95.1/esfinge-2.95.1-linux-amd64"
      sha256 "991cd00855df2687e9ddf8a9a30d8929c7a8f82ced22c3f5687524f917c7bd2e"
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
