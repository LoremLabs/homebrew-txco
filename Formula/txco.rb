class Txco < Formula
  desc "Programmable event chassis for composing operations with txcl"
  homepage "https://github.com/loremlabs/thanks-computer"
  version "0.2.80"
  license "MPL-2.0"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.80"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "1606110a61648dac6821b9a65026078f9afb106b9e61a8eeed416d70f7415dc1"
    sha256 cellar: :any_skip_relocation, monterey:       "729e19cb2356759b0aaa6264bb0f903bc88ecea29997a0c7be7be7afe8b6101f"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "10bc3e4a4f4dc247c97c8896c2453f7d873b34b4767ffc974ed955de0de66a06"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "b4ac68bee6316be7724bac9b2c43bdea89d7b9ff826c63207f2738f6c66610b6"
  end

  on_macos do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.80/txco_0.2.80_darwin_arm64.tar.gz"
      sha256 "4eede3db50a607048797f184e6c2ad74aaf61261f13323eaec4c939f0255dbee"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.80/txco_0.2.80_darwin_amd64.tar.gz"
      sha256 "a694aad1bf94be1308363680775bf71a288f7bbe4068d077562634274dc6b946"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.80/txco_0.2.80_linux_arm64.tar.gz"
      sha256 "b3ccff9ef080d5b80b64813935d51d978ebe4bddb15dd722730d7edd4bd16168"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.80/txco_0.2.80_linux_amd64.tar.gz"
      sha256 "05c19b8d41d6ddb0d0d7da90c3bdfd19ac6fc77647cf7598432be71769dd1e01"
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
