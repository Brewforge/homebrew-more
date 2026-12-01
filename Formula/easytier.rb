class Easytier < Formula
  desc "Simple, decentralized mesh VPN with WireGuard support"
  homepage "https://easytier.cn/"
  url "https://github.com/EasyTier/EasyTier/archive/refs/tags/v2.6.4.tar.gz"
  sha256 "352c0866da709415a837405a6ce4f51b8dfae27e5d5c1da1fb4d8f7338e46795"
  license "LGPL-3.0"
  head "https://github.com/EasyTier/EasyTier"

  livecheck do
    url :head
    strategy :github_latest
  end

  depends_on "rust" => :build
  depends_on "protobuf"

  def install
    system "cargo", "install", *std_cargo_args(path: "easytier")
  end

  def caveats
    <<~EOS
      ⚠️ EasyTier requires root privileges to create TUN/utun devices.

      If your configuration uses TUN or WireGuard (e.g. includes wg:// listeners),
      you must start the service with root privileges:

          sudo brew services start easytier

      Note: This will change ownership of some EasyTier-related paths to root,
      which may require manual removal using `sudo rm` during future upgrades,
      reinstalls, or uninstalls.
    EOS
  end

  service do
    run [opt_bin/"easytier-core", "-c", "~/.config/easytier/config.toml"]
    keep_alive true
    require_root true
    working_dir var
    log_path var/"log/easytier.log"
    error_log_path var/"log/easytier.log"
  end

  test do
    # `cargo install` from the `easytier` crate builds these two only; the test
    # used to check `easytier-web` as well, which is a different crate and was
    # never installed, so `brew test` always failed.
    system bin/"easytier-core", "-h"
    system bin/"easytier-cli", "-h"
  end
end
