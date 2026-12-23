class MihomoLite < Formula
  desc "Lightweight VPN client with a native menu bar and command-line interface"
  homepage "https://github.com/fluffystuks/mihomo-lite"
  url "https://github.com/fluffystuks/mihomo-lite/releases/download/v1.3.16/mihomo-lite-darwin-arm64", using: :nounzip
  version "1.3.16"
  sha256 "53a214fd5c60830a2f93f065d868dea7ed0540dabcff610fa1ac29cad7b64331"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "mihomo"

  def install
    bin.install "mihomo-lite-darwin-arm64" => "vpn"
    chmod 0755, bin/"vpn"
  end

  def caveats
    <<~EOS
      Откройте меню mihomo-lite командой:
        vpn tray on
      Обновляйте клиент через Homebrew:
        brew upgrade mihomo-lite
      Если ранее использовали install.sh, проверьте командой "which -a vpn",
      что первым в PATH идёт #{HOMEBREW_PREFIX}/bin/vpn.
    EOS
  end

  test do
    ENV["MIHOMO_DIR"] = testpath.to_s
    assert_equal "mihomo-lite v#{version}", shell_output("#{bin}/vpn version").strip
  end
end
