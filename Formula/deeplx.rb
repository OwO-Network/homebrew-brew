class Deeplx < Formula
  desc "DeepLX is a permanently free DeepL API client written in Golang."
  homepage "https://github.com/OwO-Network/DLX"
  version "1.3.2"

  if Hardware::CPU.arm?
    url "https://github.com/OwO-Network/DLX/releases/download/v#{version}/deeplx_darwin_arm64"
    sha256 "3fc05ec5c55a3897f6099ad2c1b3d693199f78979eda4f361a07c429136fcd8f"
  else
    url "https://github.com/OwO-Network/DLX/releases/download/v#{version}/deeplx_darwin_amd64"
    sha256 "f71cb1cfb3b18cb1600bb7a6edcc73a66ab25efbea2335b73f77941db45b6892"
  end

  def install
    bin.install Dir["deeplx_*"].first => "deeplx"
    (var/"deeplx").mkpath
    (var/"log").mkpath
  end

  def uninstall
    system "brew", "services", "stop", "#{name}" if (var/"log/deeplx.log").exist?
    (var/"log/deeplx.log").unlink if (var/"log/deeplx.log").exist?
    (var/"deeplx").rmtree if (var/"deeplx").exist?
    super
  end

  def post_uninstall
    system "rm", "-rf", "/opt/homebrew/etc/deeplx"
  end

  service do
    run [opt_bin/"deeplx"]
    working_dir var/"deeplx"
    keep_alive true
    log_path var/"log/deeplx.log"
    error_log_path var/"log/deeplx.log"
  end
  
  test do
    system "#{bin}/deeplx", "--version"
  end
end
