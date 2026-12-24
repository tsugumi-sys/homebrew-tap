class Koyomi < Formula
  desc "Terminal calendar for Google Calendar"
  homepage "https://github.com/tsugumi-sys/koyomi"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.1.0/koyomi_0.1.0_darwin_arm64.tar.gz"
      sha256 "d46c1d315f7f5a2401761d0718cf72f9f7c438f105458957915988fe86e333c5"
    end
    on_intel do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.1.0/koyomi_0.1.0_darwin_amd64.tar.gz"
      sha256 "ee5b91664665867cef2b302313674a774057434fe22aabcab86c4989e21ba048"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.1.0/koyomi_0.1.0_linux_arm64.tar.gz"
      sha256 "51ddfc93f837682b7a68c74ad44721069e5d452693ff9bb94ae85fe14d1982de"
    end
    on_intel do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.1.0/koyomi_0.1.0_linux_amd64.tar.gz"
      sha256 "928a0e329adbc1f159a096f26d171eb77470de3c5f7d16208e5ef231013df2ad"
    end
  end

  def install
    bin.install "koyomi"
  end

  test do
    assert_match "koyomi auth google", shell_output("#{bin}/koyomi --help")
  end
end
