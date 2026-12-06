class Spotplay < Formula
  desc "Control Spotify playback, library, and playlists from the terminal"
  homepage "https://github.com/jingkaihe/spotplay"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/spotplay/releases/download/v{{VERSION}}/spotplay_{{VERSION}}_darwin_arm64.tar.gz"
      sha256 "{{SHA256_DARWIN_ARM64}}"
    else
      url "https://github.com/jingkaihe/spotplay/releases/download/v{{VERSION}}/spotplay_{{VERSION}}_darwin_amd64.tar.gz"
      sha256 "{{SHA256_DARWIN_AMD64}}"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/spotplay/releases/download/v{{VERSION}}/spotplay_{{VERSION}}_linux_arm64.tar.gz"
      sha256 "{{SHA256_LINUX_ARM64}}"
    else
      url "https://github.com/jingkaihe/spotplay/releases/download/v{{VERSION}}/spotplay_{{VERSION}}_linux_amd64.tar.gz"
      sha256 "{{SHA256_LINUX_AMD64}}"
    end
  end

  def install
    bin.install "spotplay"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spotplay --version")
  end
end
