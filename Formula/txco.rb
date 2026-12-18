class Txco < Formula
  desc "Programmable event chassis for composing operations with txcl"
  homepage "https://github.com/loremlabs/thanks-computer"
  version "0.2.81"
  license "MPL-2.0"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.81"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "66c8e1ff8407d9649f422493a1629a76177aef32c57a5d761da82f53034f5123"
    sha256 cellar: :any_skip_relocation, monterey:       "36b0ba8c698f73f20c126cc89b131bf58caa737d725f8c96919fd54cf08906b0"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "5051c8643d122fed975a51992d52df8e50a0899506192db229cec6ea504db133"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "19b62066562e66eb54b4fea6dae713713a41fa55ba2043ef939025c8d0fbdd4d"
  end

  on_macos do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.81/txco_0.2.81_darwin_arm64.tar.gz"
      sha256 "5364a14d60f78bd0e0e16835b35198d7f47e06c57b1ac44ac4ae9554c2067adf"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.81/txco_0.2.81_darwin_amd64.tar.gz"
      sha256 "e10b685046f3de53a97dbb9f8ebdac81cd7f790597c2189a19cd7cd8500e7270"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.81/txco_0.2.81_linux_arm64.tar.gz"
      sha256 "32907f008e8b0e3026df623a6a29a6bf99582b8ff9cbafe7978dc4b95440e2e1"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.81/txco_0.2.81_linux_amd64.tar.gz"
      sha256 "3f2deb7a6d3b73bcbcaeeffd97c8c603475c050af8a356146688df9ea6aba7a8"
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
