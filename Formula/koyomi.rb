class Koyomi < Formula
  desc "Terminal calendar for Google Calendar"
  homepage "https://github.com/tsugumi-sys/koyomi"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.2.0/koyomi_0.2.0_darwin_arm64.tar.gz"
      sha256 "290e3890c296f8bc42caaf4c7f724a266c5a0dbf1001ff3f00e36849927e00e0"
    end
    on_intel do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.2.0/koyomi_0.2.0_darwin_amd64.tar.gz"
      sha256 "23272090d3ed5079d76f97183a1558803cff482b338b3e0501deab8cde733003"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.2.0/koyomi_0.2.0_linux_arm64.tar.gz"
      sha256 "4712a4b5e4eda6675ef564181c4716aa5c221f289e93cb7d4884e9963a99b1be"
    end
    on_intel do
      url "https://github.com/tsugumi-sys/koyomi/releases/download/v0.2.0/koyomi_0.2.0_linux_amd64.tar.gz"
      sha256 "d35f8cdfae6705e14002940f7b6125deee95fd0e2a6f7de29727b10a73e748e0"
    end
  end

  def install
    bin.install "kym"
  end

  test do
    assert_match "kym auth google", shell_output("#{bin}/kym --help")
  end
end
