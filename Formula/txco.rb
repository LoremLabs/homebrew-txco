class Txco < Formula
  desc "Programmable event chassis for composing operations with txcl"
  homepage "https://github.com/loremlabs/thanks-computer"
  version "0.2.67"
  license "MPL-2.0"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.67"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "f1b212cccc934836362111f4b5b9d58467950060153b43edb1c0ddbd13b7516d"
    sha256 cellar: :any_skip_relocation, monterey:       "99490dd0fc3a731712556ac3724abd9dc6c0780fdf3f2a11f4d86aace03691a2"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "43965adcf8d6432b2f13f5890d8d519aa1f1e0aa3c484f5a14786d0d6f97f4cb"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "7b129421f1147006d075c663187eb31428141b3cb14fe6b41a1f61582143ce99"
  end

  on_macos do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.67/txco_0.2.67_darwin_arm64.tar.gz"
      sha256 "a80b8ef23535940dc4a6d2e113251fa116d17d0e6da8241472483e79e099c665"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.67/txco_0.2.67_darwin_amd64.tar.gz"
      sha256 "4c06d6cd97020031fea236d8818dc5f7f1ef4552b0631ab83450f5035bfa7965"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.67/txco_0.2.67_linux_arm64.tar.gz"
      sha256 "0363a9700e41aa0c343a253d30bfeec255d049dcf2c656934c0e85d82aeb4578"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.67/txco_0.2.67_linux_amd64.tar.gz"
      sha256 "fa91279b4be0262d81c04d41cd9f648593af8cd34d52c799c7e7618335d062a7"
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
