class Txco < Formula
  desc "Programmable event chassis for composing operations with txcl"
  homepage "https://github.com/loremlabs/thanks-computer"
  version "0.2.68"
  license "MPL-2.0"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.68"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "27d4370c6ad932a5fd0c42854a24f2856030b0a3d02163cd3c5de2293ef17c4e"
    sha256 cellar: :any_skip_relocation, monterey:       "474ab47b6e554b6c5b4bece19c7532e60fb763f673d4426394a427147036b5e3"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "1cb207457100d7be0f07362f445d23fa7dd843f2958760287215706970eca479"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "275cc859b2491a715a726fb21ed2c2e939dfc7801bdf6bc0ff9bc88e6f927546"
  end

  on_macos do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.68/txco_0.2.68_darwin_arm64.tar.gz"
      sha256 "c725b9613b106f2486af6284bc0189f55832e77db86d5ac251d0b10fc9ab9a49"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.68/txco_0.2.68_darwin_amd64.tar.gz"
      sha256 "7ed3c31fdfbfd7f4a36d7542b0de8e7f917e7664afacfdac23f7584a8103608e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.68/txco_0.2.68_linux_arm64.tar.gz"
      sha256 "8ce9de25765a724395ed969c80aab1ad004ad05f9b82d340c35ea519e51f2709"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.68/txco_0.2.68_linux_amd64.tar.gz"
      sha256 "a2eac464d0f9d99e49cb4bc440d649d778e58173d89e66d1b8062cbcf190df3b"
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
