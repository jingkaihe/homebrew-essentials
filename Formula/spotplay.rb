class Spotplay < Formula
  desc "Control Spotify playback, library, and playlists from the terminal"
  homepage "https://github.com/jingkaihe/spotplay"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.1.0/spotplay_0.1.0_darwin_arm64.tar.gz"
      sha256 "edb3be3ea6847bd8f40784d2d82fd562e3d0dfa9b8bd1db7eb0db0b4a07b8590"
    else
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.1.0/spotplay_0.1.0_darwin_amd64.tar.gz"
      sha256 "da94e9e5480d92b705ce8e3879e8b23624adc6af4db03e45c32d2f61632a04c6"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.1.0/spotplay_0.1.0_linux_arm64.tar.gz"
      sha256 "8f58860593f747c4157b13368623d536fec03f6a2b8dae96d2c6771dab4eace3"
    else
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.1.0/spotplay_0.1.0_linux_amd64.tar.gz"
      sha256 "40800f1816cfe01775936d37add12a4074f9fc89d6e8201033cd40d739202260"
    end
  end

  def install
    bin.install "spotplay"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spotplay --version")
  end
end
