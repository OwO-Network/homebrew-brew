class SpeedtestRust < Formula
  desc "Speedtest CLI powered by Apple CDN, written in Rust"
  homepage "https://github.com/missuo/speedtest-rust"
  version "1.0.6"
  if Hardware::CPU.arm?
    url "https://github.com/missuo/speedtest-rust/releases/download/v#{version}/speedtest-darwin-arm64"
    sha256 "f1330de9ff04efc4d44cdc3f6806f7b43f4cf459227219c87b8bc321b265ade0"
  else
    url "https://github.com/missuo/speedtest-rust/releases/download/v#{version}/speedtest-darwin-amd64"
    sha256 "496012ab916f8d016715b0a31bfa632e9329c4c1456b954032ee4d7195bb05eb"
  end
  license "GPL-3.0-or-later"

  def install
    if Hardware::CPU.arm?
      bin.install "speedtest-darwin-arm64" => "speedtest-rust"
    else
      bin.install "speedtest-darwin-amd64" => "speedtest-rust"
    end
  end

  test do
    system "#{bin}/speedtest-rust", "--help"
  end
end
