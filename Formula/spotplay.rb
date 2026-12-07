class Spotplay < Formula
  desc "Control Spotify playback, library, and playlists from the terminal"
  homepage "https://github.com/jingkaihe/spotplay"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.6.0/spotplay_0.6.0_darwin_arm64.tar.gz"
      sha256 "da7f30c5453ddcca71c1adc4f931b4178ea398a1b8505f76ed475fcfd5280ea9"
    else
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.6.0/spotplay_0.6.0_darwin_amd64.tar.gz"
      sha256 "82dcb18051eb81f2e8ba5efab2485a890b8eab1ac01a361924aa0095604cd823"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.6.0/spotplay_0.6.0_linux_arm64.tar.gz"
      sha256 "ddcf6b581603dd16824ad86b674e7184aa6540869c63aa8aeaa2e36c82b33791"
    else
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.6.0/spotplay_0.6.0_linux_amd64.tar.gz"
      sha256 "786f3d2bf10c03ebf830b706528fc6a682da0d4d6ff4c600960a72ab626b5edd"
    end
  end

  def install
    bin.install "spotplay"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spotplay --version")
  end
end
