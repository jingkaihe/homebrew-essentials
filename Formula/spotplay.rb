class Spotplay < Formula
  desc "Control Spotify playback, library, and playlists from the terminal"
  homepage "https://github.com/jingkaihe/spotplay"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.3.0/spotplay_0.3.0_darwin_arm64.tar.gz"
      sha256 "0c1353b8b7bb1d2836a248158a3d324f400762851a1d2855e8e197ebdc02653c"
    else
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.3.0/spotplay_0.3.0_darwin_amd64.tar.gz"
      sha256 "28e140aab17f518ec73f6895c22c7121fe7ae7aceb6127b81f312435139992ea"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.3.0/spotplay_0.3.0_linux_arm64.tar.gz"
      sha256 "8401a7a8110fb6dad5292f08764f39c25645c346b0bdcb705c6b711b33bba25a"
    else
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.3.0/spotplay_0.3.0_linux_amd64.tar.gz"
      sha256 "a98a88d14c2b3fe832914bc5b56484fd60835691386d465c6c3dde9a5513c454"
    end
  end

  def install
    bin.install "spotplay"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spotplay --version")
  end
end
