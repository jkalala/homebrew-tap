class JokalalaCli < Formula
  desc "Jokalala static code security analyzer CLI"
  homepage "https://jokalala.com"
  version "0.4.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.3/jokalala-0.4.3-darwin-arm64.tar.gz"
      sha256 "d93b45c238a08769099b62f06768ba6a721d1c36e67bdbfc96fa5c3f727c204f"
    end
    on_intel do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.3/jokalala-0.4.3-darwin-x64.tar.gz"
      sha256 "7a5a9420a8856433ad5af6d60f2358673345c62d517921b436a2097b86136d4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.3/jokalala-0.4.3-linux-arm64.tar.gz"
      sha256 "a4730541c06cd90b8f340a8a6c7e456597a60af6003f3226f08068be0fa694c5"
    end
    on_intel do
      url "https://github.com/jkalala/jokalala-releases/releases/download/cli-v0.4.3/jokalala-0.4.3-linux-x64.tar.gz"
      sha256 "ba7265df1b1b8b01bd2e8349429f93700349c5f5b8162f8ec13e488a11d6aa0d"
    end
  end

  def install
    bin.install "jokalala"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jokalala --version")
  end
end
