class Thirdspace < Formula
  desc "Browse and book Third Space gym classes"
  homepage "https://github.com/jingkaihe/thirdspace"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/thirdspace/releases/download/v0.1.2/thirdspace_0.1.2_darwin_arm64.tar.gz"
      sha256 "a0cb9eb8bb8569bc95c40b5e784086cc195eaa0729d81d75630fe2a3b5e5053c"
    else
      url "https://github.com/jingkaihe/thirdspace/releases/download/v0.1.2/thirdspace_0.1.2_darwin_amd64.tar.gz"
      sha256 "561a638f22e0c0cf0b1db592f8e5529fde614a5a84da5a9d63ff88f288eb00f4"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/thirdspace/releases/download/v0.1.2/thirdspace_0.1.2_linux_arm64.tar.gz"
      sha256 "8012f8f900288590065aa118f05c0f6166ebc957c12e59857ab4abe51fd41098"
    else
      url "https://github.com/jingkaihe/thirdspace/releases/download/v0.1.2/thirdspace_0.1.2_linux_amd64.tar.gz"
      sha256 "8a7facad3d14aeb67d432c3ca0d210e6b679443882db5e607f485be6d957518e"
    end
  end

  def install
    bin.install "thirdspace"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/thirdspace --version")
  end
end
