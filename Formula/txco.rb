class Txco < Formula
  desc "Programmable event chassis for composing operations with txcl"
  homepage "https://github.com/loremlabs/thanks-computer"
  version "0.2.72"
  license "MPL-2.0"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.72"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "34425ce68e772bc8459ebdcebb4c1e3c8a70e028e5539fc8e699fecd6aa48736"
    sha256 cellar: :any_skip_relocation, monterey:       "b38240dea0aaf5a5d072d528d571b7d2a4df24b4f59b6432f4fa426f2ecab049"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "bbeed116fcb9e5a96c00fd0fafa1968e384dd50eec3d2eda704df207ded3de3e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "1e49fd9ebeb69804df61ee0fea942cb4e31a6d9c66e940a5212ba48bb6958974"
  end

  on_macos do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.72/txco_0.2.72_darwin_arm64.tar.gz"
      sha256 "7ad74e3910a249b57d366043109b36ee5fa852e04899ce51008e033782731a52"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.72/txco_0.2.72_darwin_amd64.tar.gz"
      sha256 "ee3f8819f65d9ea8999315156baec3e7713c5ba206185baf3c35050ad4608615"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.72/txco_0.2.72_linux_arm64.tar.gz"
      sha256 "89fc0907dba595517fd7f7e1bff4c3c360fae2add8b17e14a0722435025ea84f"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.72/txco_0.2.72_linux_amd64.tar.gz"
      sha256 "9a76f0983357d4cf2298c8ed3c35478ce388c1480e6c85d3ef7d623e33dc57e7"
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
