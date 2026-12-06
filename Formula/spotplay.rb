class Spotplay < Formula
  desc "Control Spotify playback, library, and playlists from the terminal"
  homepage "https://github.com/jingkaihe/spotplay"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.4.0/spotplay_0.4.0_darwin_arm64.tar.gz"
      sha256 "85bc75dadc3d5d8602227e5b3bc528cd4f04845181beef9045cd19a52b8cfba1"
    else
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.4.0/spotplay_0.4.0_darwin_amd64.tar.gz"
      sha256 "318913aada9cc158adf1253497b91c7d982f201c65bd161f68973f4e106dafb4"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.4.0/spotplay_0.4.0_linux_arm64.tar.gz"
      sha256 "26fa31d304689f2f963a2eb040ae0d44c9fa7550cb6b926248bd0713a51bc298"
    else
      url "https://github.com/jingkaihe/spotplay/releases/download/v0.4.0/spotplay_0.4.0_linux_amd64.tar.gz"
      sha256 "da7b4cd61fdfa7951f8587ebd0dffd6093872d916bca2d8d1039f46481874fa6"
    end
  end

  def install
    bin.install "spotplay"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spotplay --version")
  end
end
