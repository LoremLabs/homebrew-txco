class Txco < Formula
  desc "Programmable event chassis for composing operations with txcl"
  homepage "https://github.com/loremlabs/thanks-computer"
  version "0.2.79"
  license "MPL-2.0"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.79"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "66323611fc358094f7a5d011b2f637f1b19a977e50e52e1db1e49ad9e8aee83c"
    sha256 cellar: :any_skip_relocation, monterey:       "67799fb766c69f8b6fa047f1f5d79f1fb12ea44cecdee8a0534ac540678dc889"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "a06ddb6610bc2c30a66ae217332035b52fca93e8e57f4f8bc29169ac9d09d9e6"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "c22d818605f8b6ef8ac5c158d4e2d2fc8cf33f58999bc875deca8382036ce7cd"
  end

  on_macos do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.79/txco_0.2.79_darwin_arm64.tar.gz"
      sha256 "43a653350067d05e93bfab04ce9bd30d8eeb6bd70061fdaaf6315403dcac4c59"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.79/txco_0.2.79_darwin_amd64.tar.gz"
      sha256 "d628af34a7c520e4acee0f71b1aab7cb6f5c92506e9890a3ea8d9cf524762416"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.79/txco_0.2.79_linux_arm64.tar.gz"
      sha256 "8198b5bdbd0c0da7e0e5d0eff9180813c6b59d7b3368db97ec7fe9c57af04699"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.79/txco_0.2.79_linux_amd64.tar.gz"
      sha256 "21a2f4429b2153a296ad5e4008f1bd0d5b6c066671dd528fa881db5734edcde5"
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
