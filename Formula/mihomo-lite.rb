class MihomoLite < Formula
  desc "Lightweight VPN client with a native menu bar and command-line interface"
  homepage "https://github.com/fluffystuks/mihomo-lite"
  url "https://github.com/fluffystuks/mihomo-lite/releases/download/v1.5.1/mihomo-lite-darwin-arm64", using: :nounzip
  version "1.5.1"
  sha256 "1f394d85db0e344644fa752b2257b3576e0d3ddc46c870650797dd419f6d74bb"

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
