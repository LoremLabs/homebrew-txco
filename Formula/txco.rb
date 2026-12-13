class Txco < Formula
  desc "Programmable event chassis for composing operations with txcl"
  homepage "https://github.com/loremlabs/thanks-computer"
  version "0.2.77"
  license "MPL-2.0"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.77"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "1efe68cb14bd8f8f1c3427d5f68bb5c17442be7079b0e735d644c98588516bd9"
    sha256 cellar: :any_skip_relocation, monterey:       "ecdf22cea6e42a5c8fe193d53607a302e1aeb69cc2e4debbc9c79b2429f8b4fb"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "621c8b6b816bdcdf0cc1b4208369bc6328b314c04847a1e4a85d835c9c33a71e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "da71ef8cf80c6b60bcadf886195b904182b4feed7b484c79674cb5017b60cd49"
  end

  on_macos do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.77/txco_0.2.77_darwin_arm64.tar.gz"
      sha256 "d71be5c8b3d8004ac46807023268c919e791463556e6da9ee490d729526b288c"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.77/txco_0.2.77_darwin_amd64.tar.gz"
      sha256 "6decceeb1d363b16ae242b829cbba7b9e239393113f9c964884b640dee5a2bdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.77/txco_0.2.77_linux_arm64.tar.gz"
      sha256 "f4ccfaf4485f7f4653a845171cfd14ab51a5f9ee70855b1cd772833d9de14f74"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.77/txco_0.2.77_linux_amd64.tar.gz"
      sha256 "c64fddb68eb4f1ae98f30f7f1c159dcc46d24d677b14ff1e639c86cbff462749"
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
