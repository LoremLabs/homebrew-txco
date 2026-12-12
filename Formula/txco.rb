class Txco < Formula
  desc "Programmable event chassis for composing operations with txcl"
  homepage "https://github.com/loremlabs/thanks-computer"
  version "0.2.75"
  license "MPL-2.0"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.75"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "c7cd7212cb7dc35e6cd43235d1eb0edcc6178d27657f55c016c16f7db07f8a5d"
    sha256 cellar: :any_skip_relocation, monterey:       "f7066e41b39c598951257bab81bbde084abdcbf465c40cbf593d30911cd4470d"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "7dba00dfdfad5c210b8ae76e194b4956eab4e3ab6b0eb5bdaef6c49abe3fd5ae"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "bfeda3f4480e6ec3dcd8910ccdf382d8cea0609f18d240ff5578af4360247c88"
  end

  on_macos do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.75/txco_0.2.75_darwin_arm64.tar.gz"
      sha256 "a4893f9fa6ec38c90dfab49015494e8b3191446e51764758abf819e21dbe2aec"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.75/txco_0.2.75_darwin_amd64.tar.gz"
      sha256 "9e4da2794388ebe088cbbff3e21700d12cd78e6b6040290b233b9f3e03ecf559"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.75/txco_0.2.75_linux_arm64.tar.gz"
      sha256 "292dd7d2a3e2e4c0285d15021b39d4e0a1be4d3867d87544a7daa74f23415402"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.75/txco_0.2.75_linux_amd64.tar.gz"
      sha256 "5e4d37fa2366fe23c3e7881559abe616ba240e09e05b62c89df4fea1a027bf29"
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
