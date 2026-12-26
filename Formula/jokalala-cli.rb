class JokalalaCli < Formula
  desc "Jokalala static code security analyzer CLI"
  homepage "https://jokalala.com"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.2/jokalala-0.4.2-darwin-arm64.tar.gz"
      sha256 "e650673d003554f26d0f98ad206b36437a23d6b324cb23bf4be836f45895c7d4"
    end
    on_intel do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.2/jokalala-0.4.2-darwin-x64.tar.gz"
      sha256 "3f5a2496d1537f3827a1364c4d85600b2bfdf7f8a429f98a8262ae6f187303b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.2/jokalala-0.4.2-linux-arm64.tar.gz"
      sha256 "ce1f500a6db682e8f05a28f9bf41a7ec484bafb0fbef0ed9b9ecc99686a6ea61"
    end
    on_intel do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.2/jokalala-0.4.2-linux-x64.tar.gz"
      sha256 "b1018af20cb2cb26ddc658886f6a1b5a68b7bd500cffe50a09af6cbe0ba10e96"
    end
  end

  def install
    bin.install "jokalala"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jokalala --version")
  end
end
