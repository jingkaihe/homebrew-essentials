class Spotplay < Formula
  desc "Control Spotify playback, library, and playlists from the terminal"
  homepage "https://github.com/jingkaihe/spotplay"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.2.1/spotplay_0.2.1_darwin_arm64.tar.gz"
      sha256 "8a0a2a41f08cb4e5f88af8a42e412cfa520c0acca652c69a170052f26b96e2a8"
    else
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.2.1/spotplay_0.2.1_darwin_amd64.tar.gz"
      sha256 "a8ea21bdbc4264a259b393e09e4296399df247a5ce4a9bb333cb1da7e0802ffd"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.2.1/spotplay_0.2.1_linux_arm64.tar.gz"
      sha256 "6f94bf5318860276874868c31f8e6fcd2784815a54fb9b96ed4d4d1cc9a0bc2e"
    else
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.2.1/spotplay_0.2.1_linux_amd64.tar.gz"
      sha256 "6c46d049753c1544ff9043825b44c2e27ae31a194204bee1165508a902e87134"
    end
  end

  def install
    bin.install "spotplay"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spotplay --version")
  end
end
