class Spotplay < Formula
  desc "Control Spotify playback, library, and playlists from the terminal"
  homepage "https://github.com/jingkaihe/spotplay"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.2.0/spotplay_0.2.0_darwin_arm64.tar.gz"
      sha256 "c195c2fe3c7bccc81228aec8e35836a5df8fa04a23a9bf47bcce3de66d7b03ba"
    else
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.2.0/spotplay_0.2.0_darwin_amd64.tar.gz"
      sha256 "d0569ceaa20cc3234a76080af7fafe99c5c8dac5250298db2271f7346058bc80"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.2.0/spotplay_0.2.0_linux_arm64.tar.gz"
      sha256 "908910e816fcbc2f14faec96b777cb744597214d1c83338c9517dda646471a67"
    else
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.2.0/spotplay_0.2.0_linux_amd64.tar.gz"
      sha256 "c94c10443e79775f373057d4b38a05ee043467d9c7cfe565dd148763e3fe47af"
    end
  end

  def install
    bin.install "spotplay"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spotplay --version")
  end
end
