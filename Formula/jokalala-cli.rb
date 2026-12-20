class JokalalaCli < Formula
  desc "Jokalala static code security analyzer CLI"
  homepage "https://jokalala.com"
  version "0.3.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.3.9/jokalala-0.3.9-darwin-arm64.tar.gz"
      sha256 "81a7f8ca531413b18393ba21700989608d03f21bb4945aa9cfb044b22ec0041a"
    end
    on_intel do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.3.9/jokalala-0.3.9-darwin-x64.tar.gz"
      sha256 "68d8b1cf96452c91c099fad0297eaf13cde2a4b9f869e35c2cd901f22dae1af2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.3.9/jokalala-0.3.9-linux-arm64.tar.gz"
      sha256 "1495140f16c8fb4eae2e8392b63d239f8a49bc4964a7127166ad2b01cf496214"
    end
    on_intel do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.3.9/jokalala-0.3.9-linux-x64.tar.gz"
      sha256 "d632a1afe009323b2a032ff4b18b09630d9e4e44519a9c176ba3db2b5cc89303"
    end
  end

  def install
    bin.install "jokalala"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jokalala --version")
  end
end
