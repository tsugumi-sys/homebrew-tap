class Koyomi < Formula
  desc "Terminal calendar for Google Calendar"
  homepage "https://github.com/tsugumi-sys/koyomi"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.5.0/koyomi_0.5.0_darwin_arm64.tar.gz"
      sha256 "acc57cdd67b9f93fe020f0880d827cece5aaf9282508d1d16c6fe6a8ab1e34d2"
    end
    on_intel do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.5.0/koyomi_0.5.0_darwin_amd64.tar.gz"
      sha256 "e553f574b7a542307da0636c02d2b40a3cb49466c303480d72f31985f5e1229c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.5.0/koyomi_0.5.0_linux_arm64.tar.gz"
      sha256 "321035482ab7baf758bc7e2208368239fcf15bd343a880c01324ab629fefd629"
    end
    on_intel do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.5.0/koyomi_0.5.0_linux_amd64.tar.gz"
      sha256 "a8f4f42cfa088603736905ff17928275eb4b05d90a1bf788eb4820cd13393dc1"
    end
  end

  def install
    bin.install "kym"
  end

  test do
    assert_equal "kym v#{version}", shell_output("#{bin}/kym --version").strip
    assert_match "kym auth google", shell_output("#{bin}/kym --help")
  end
end
