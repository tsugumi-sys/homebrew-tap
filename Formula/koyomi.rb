class Koyomi < Formula
  desc "Terminal calendar for Google Calendar"
  homepage "https://github.com/tsugumi-sys/koyomi"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.3.0/koyomi_0.3.0_darwin_arm64.tar.gz"
      sha256 "34063ed6fb3c6681f9c28bcf1f7ff0b9cd96f8e6efc24cb4aafbe19f0c3b655c"
    end
    on_intel do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.3.0/koyomi_0.3.0_darwin_amd64.tar.gz"
      sha256 "79bb78a45e30af10a236d1947877006656b3b2583d41ed787785a7178bd8e62f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.3.0/koyomi_0.3.0_linux_arm64.tar.gz"
      sha256 "1a1228fe9adc9efb59b9ca1ccec599c593d5ba5e355ef780df1df6d6a8129b07"
    end
    on_intel do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.3.0/koyomi_0.3.0_linux_amd64.tar.gz"
      sha256 "ec1bd9b107ced76f7fd07aba1aa7bde3517b6ce7f94ab2eaee4d598279770d65"
    end
  end

  def install
    bin.install "kym"
  end

  test do
    assert_match "kym auth google", shell_output("#{bin}/kym --help")
  end
end
