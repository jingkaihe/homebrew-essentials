class Spotplay < Formula
  desc "Control Spotify playback, library, and playlists from the terminal"
  homepage "https://github.com/jingkaihe/spotplay"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.5.0/spotplay_0.5.0_darwin_arm64.tar.gz"
      sha256 "f26889edd1f0cdd092f2c1d41111c44e5081ed6e5db225d2277d056ccfb016ff"
    else
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.5.0/spotplay_0.5.0_darwin_amd64.tar.gz"
      sha256 "b96200f15e0fe8084a156af2aed1fa3729fd02e44ca3343145821fc2bfee9848"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.5.0/spotplay_0.5.0_linux_arm64.tar.gz"
      sha256 "b95030f7fe927a354d3cd68744b4a34bfc7d9bb4d45aae9cbb9d27d2d84ad9e1"
    else
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.5.0/spotplay_0.5.0_linux_amd64.tar.gz"
      sha256 "ef1e54e00ace0954a5c2af8df2785fd97f5f23807ccc9c3a16d07b049d17c5e2"
    end
  end

  def install
    bin.install "spotplay"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spotplay --version")
  end
end
