class JokalalaCli < Formula
  desc "Jokalala static code security analyzer CLI"
  homepage "https://jokalala.com"
  version "0.4.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.4/jokalala-0.4.4-darwin-arm64.tar.gz"
      sha256 "2041c8f7173d37378c8f0069557ad4bdfc9a19bfc7ce09b3d7c03b74e31d349a"
    end
    on_intel do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.4/jokalala-0.4.4-darwin-x64.tar.gz"
      sha256 "c38372f91f40bec4bb9496e842209a30124298fc79aa6c38de5ee4fb1583f478"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.4/jokalala-0.4.4-linux-arm64.tar.gz"
      sha256 "b4380fcddbff11c2266d25359e5aee45f70dacb51e4984822ce5ddab31dba21e"
    end
    on_intel do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.4/jokalala-0.4.4-linux-x64.tar.gz"
      sha256 "95aff040a1dc9249cb3a15244a14e99f4a8047d6b52f8303ca259da36b9abb37"
    end
  end

  def install
    bin.install "jokalala"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jokalala --version")
  end
end
