class Txco < Formula
  desc "Programmable event chassis for composing operations with txcl"
  homepage "https://github.com/loremlabs/thanks-computer"
  version "0.2.66"
  license "MPL-2.0"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.66"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "59d4a7fd24cc53f18180d8765493586b5703fd5a6625f679f46817d035870f4b"
    sha256 cellar: :any_skip_relocation, monterey:       "6184ab39fa2e96ac5c55e63f78776f3a22bbb42afe7be4720fb00c26c9de0df7"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "c6ec2ef65c0ca8f5bcf695487b9d9ae59cc370b2cbe831676e1827d9b3dfe5d9"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "b0601f1846fbfcd9ed648735711c59427f2c1a3bf921e93ee12bd3bf7fd916d4"
  end

  on_macos do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.66/txco_0.2.66_darwin_arm64.tar.gz"
      sha256 "0b4f44a7757a83a738ee80f0e0cf363f201b03f239cb38fca4d309cfd8b9e107"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.66/txco_0.2.66_darwin_amd64.tar.gz"
      sha256 "81acf003ad38db1d59326ef49bdb828eeb8fc42dc5cd4f0ea4f3530fc72c6429"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.66/txco_0.2.66_linux_arm64.tar.gz"
      sha256 "e91e3cdc634159e60186e4c313e05371048749c3e05eb764cb4e445ffb27c7e3"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.66/txco_0.2.66_linux_amd64.tar.gz"
      sha256 "09b6c080a84f5a48a79a7a2e77b566a83b436a2861ecf19887af68c7d47be0a5"
    end
  end

  def install
    bin.install "txco"
    # `thanks` is the same binary under a second name; argv[0] dispatches it
    # into room mode (`thanks <args>` == `txco room <args>`). install_symlink
    # lets Homebrew manage the second command with no post-install script.
    bin.install_symlink "txco" => "thanks"
  end

  test do
    system "#{bin}/txco", "--help"
    system "#{bin}/thanks", "--help"
  end
end
