class JokalalaCli < Formula
  desc "Jokalala static code security analyzer CLI"
  homepage "https://jokalala.com"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.1/jokalala-0.4.1-darwin-arm64.tar.gz"
      sha256 "05c74b25de1e87cc85649ec8255eee1e5bd9fefab644bfa20d6db92a1d4426e5"
    end
    on_intel do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.1/jokalala-0.4.1-darwin-x64.tar.gz"
      sha256 "64808f1070daaf78e0ec76bc13ad195435e7834b534183be625322443b57319f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.1/jokalala-0.4.1-linux-arm64.tar.gz"
      sha256 "853069d98fe9de9fe1504c38da4d082ff7e202b723cd1c4cf79137fbd853606e"
    end
    on_intel do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.1/jokalala-0.4.1-linux-x64.tar.gz"
      sha256 "c23e5ddfe9d99ad51f9378a1c974fe96bbe8369c032760099ab537eb661b3a8d"
    end
  end

  def install
    bin.install "jokalala"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jokalala --version")
  end
end
