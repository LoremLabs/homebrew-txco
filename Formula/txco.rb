class Txco < Formula
  desc "Programmable event chassis for composing operations with txcl"
  homepage "https://github.com/loremlabs/thanks-computer"
  version "0.2.82"
  license "MPL-2.0"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.82"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "6a46241833b6de403453512b39c6ff90fdc830ca122f8f37e0d131b4d2382aa5"
    sha256 cellar: :any_skip_relocation, monterey:       "e95ce8d83bab57d99158e57ae785f260691374e053c7f60871244efd01bba865"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "dcba9d8ecd4bba45caa846c4900a4f7f14fc286667e3872604013a468e8912b9"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "9644f10bf4e054fbdeada382a0b78c9cc2fc2d9f2d255727c418acb92d494b1f"
  end

  on_macos do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.82/txco_0.2.82_darwin_arm64.tar.gz"
      sha256 "e9561b6816a5e6908f69f1af51e9d73d01df973cb946b396c417e59d514d83e5"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.82/txco_0.2.82_darwin_amd64.tar.gz"
      sha256 "76fe82f646b5d9a59573609fd2d8e7a4b0fcebf5a989ed01506a11d3a808e250"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.82/txco_0.2.82_linux_arm64.tar.gz"
      sha256 "eeb860eed2f831cfe6ecb1f1221004ca75d3eed218177c145cdfbc2e9236ba3d"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.82/txco_0.2.82_linux_amd64.tar.gz"
      sha256 "58261556dfd4e13d73091b784698c01cfa94380ff67ec87d6489469b07bae0f4"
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
