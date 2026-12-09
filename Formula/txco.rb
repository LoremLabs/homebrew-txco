class Txco < Formula
  desc "Programmable event chassis for composing operations with txcl"
  homepage "https://github.com/loremlabs/thanks-computer"
  version "0.2.70"
  license "MPL-2.0"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.70"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "fb1087f0c0b55895f90be0b36120956deec7601be616069bfa1d9a2dbd818b59"
    sha256 cellar: :any_skip_relocation, monterey:       "5f4f2c4405b98e1417d4fc3fc57ea07b78a285a2ed1dfb0b301646ddb4f6d221"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "5b81b1db6fa1ff622af420faf877eaacfc4c148a0fd9d14a570f0ceda29de26d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "e8e7260e07510a58adf0ef84103bad50d46ebf8fd7f1257f09d6cba1ec3b214e"
  end

  on_macos do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.70/txco_0.2.70_darwin_arm64.tar.gz"
      sha256 "d03ea9737aa83ccd37a8fab7db4001feada96ef5793ee94ffbbd5e36f2f85c53"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.70/txco_0.2.70_darwin_amd64.tar.gz"
      sha256 "fed04a23eac0f5b56b40b85bedd866296c593c2c91cb50cf1b53ee645b2aea4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.70/txco_0.2.70_linux_arm64.tar.gz"
      sha256 "0f83049f17acfe0813e46795ce220717c92651b210c7a0f0ef8606ef08bbaf68"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.70/txco_0.2.70_linux_amd64.tar.gz"
      sha256 "d4ab3c78b24f682227e988bc11294648b6d26c93e15a9f155e3c1f5aa8d092b4"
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
