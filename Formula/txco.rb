class Txco < Formula
  desc "Programmable event chassis for composing operations with txcl"
  homepage "https://github.com/loremlabs/thanks-computer"
  version "0.2.73"
  license "MPL-2.0"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.73"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "56e466b47476c06d2d69599713144df51406931475531597279ae41a5a07bd11"
    sha256 cellar: :any_skip_relocation, monterey:       "3392a634e3d95efe1ffa2ce852fdf11a280f9cfdcd415b92d71e5149ec1b7a26"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "74c08ea4ad927f8f9d868075692781b052789a8810660f30c26d20564316790c"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "7233c2577977a388c3cdbffcd1095e9c7a9dd068dc23b51dd138d661a4acb97a"
  end

  on_macos do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.73/txco_0.2.73_darwin_arm64.tar.gz"
      sha256 "8786ab251ff21338be78d137cbc868accf4b3fc6d1ba521826220c57fe5eb5e1"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.73/txco_0.2.73_darwin_amd64.tar.gz"
      sha256 "4aa441c7869709b714221d79ed7c4ba0bcf21d17d97e09acae96871fc22b46a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.73/txco_0.2.73_linux_arm64.tar.gz"
      sha256 "9959248244662ae8e646b0216a526e96a2e102080e935cc2bf4e4f06301a2f27"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.73/txco_0.2.73_linux_amd64.tar.gz"
      sha256 "99412d78eafdcd008e9349540062b44321906ef91cfefcc620e122ce02ab3fe1"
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
