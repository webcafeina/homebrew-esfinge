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
  version "2.91.1"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.91.1/esfinge-2.91.1-darwin-arm64"
      sha256 "44b4f1b5663f8814fc69bbff5b0db8642086dfbe0d9edc9fa72d81279aa13d2a"
    end
    on_intel do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.91.1/esfinge-2.91.1-darwin-amd64"
      sha256 "787e58ffe40b9f6a4199c56688bf1e4cc4c6b8ad1499ab014f418943359ddadf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.91.1/esfinge-2.91.1-linux-arm64"
      sha256 "11b2d084c684d4f07446a50df308370177f3f44faf910dec92c27277f8d60ce9"
    end
    on_intel do
      url "https://github.com/webcafeina/esfinge/releases/download/v2.91.1/esfinge-2.91.1-linux-amd64"
      sha256 "d327c4ccf7d1e6fc9ef52ef2c670fa81a84656ff8a434706eb7f68599574c964"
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
