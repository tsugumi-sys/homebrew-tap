class Koyomi < Formula
  desc "Terminal calendar for Google Calendar"
  homepage "https://github.com/tsugumi-sys/koyomi"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.4.0/koyomi_0.4.0_darwin_arm64.tar.gz"
      sha256 "4b0ddcdd72633673e53b30b3fb438209315d30ecd178053c541381f6a56c3902"
    end
    on_intel do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.4.0/koyomi_0.4.0_darwin_amd64.tar.gz"
      sha256 "161b0369453b70e22214f8e43777416f113089813428937dd5ff33fdc8e46531"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.4.0/koyomi_0.4.0_linux_arm64.tar.gz"
      sha256 "322d3169320d63e557292d7147775f18e7cf169e26137def154f29c8a42b79a5"
    end
    on_intel do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.4.0/koyomi_0.4.0_linux_amd64.tar.gz"
      sha256 "3e183f3529f756caffee438b0031fada3644e7ba3e70d62c0c205c43504fcd1c"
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
