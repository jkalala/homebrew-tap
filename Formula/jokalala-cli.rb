class JokalalaCli < Formula
  desc "Jokalala static code security analyzer CLI"
  homepage "https://jokalala.com"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.0/jokalala-0.4.0-darwin-arm64.tar.gz"
      sha256 "3f8c5a83f79d682311e681ec26e788db56caabab9d0c8e7c836ddef4459c72d8"
    end
    on_intel do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.0/jokalala-0.4.0-darwin-x64.tar.gz"
      sha256 "059407343acc6f7b795b9cb29da4690beac146081e083f8e84486707b485ca03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.0/jokalala-0.4.0-linux-arm64.tar.gz"
      sha256 "652328aa2345f25a43707622724bdf9424b2eaf8a452bd26b122228454128443"
    end
    on_intel do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.0/jokalala-0.4.0-linux-x64.tar.gz"
      sha256 "eaf5fce81df7808fc32b0943f9dbee5ac9dbf6197892c5a22f3e8e9d716a699a"
    end
  end

  def install
    bin.install "jokalala"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jokalala --version")
  end
end
