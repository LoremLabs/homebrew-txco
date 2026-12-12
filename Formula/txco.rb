class Txco < Formula
  desc "Programmable event chassis for composing operations with txcl"
  homepage "https://github.com/loremlabs/thanks-computer"
  version "0.2.76"
  license "MPL-2.0"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.76"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "0042933e3e4af1c003ad2db5d7e94ecf801c14426c971119b3143970183d2a35"
    sha256 cellar: :any_skip_relocation, monterey:       "316765d00d60e4dc5263237dd4496518d88db3daee78566f2548fcdefb7f4e27"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "6c71f0420d2b580efb124e15a49313b3182967108616a09fffb49fe900c74d82"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "9cd9bcc7a6f6275a045bb97c6e46c81ac9169f9b4deb9e959e172da623170459"
  end

  on_macos do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.76/txco_0.2.76_darwin_arm64.tar.gz"
      sha256 "7e1e365e1ca0d8a7733c8afc22eeb712b6abeaf72206ba99e09a7462a07be6c4"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.76/txco_0.2.76_darwin_amd64.tar.gz"
      sha256 "611bf9cf3f9715dbe45f390f7870405ebe1cbd25d2b954fe4700347e02a89463"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.76/txco_0.2.76_linux_arm64.tar.gz"
      sha256 "438422db5e1a122b8aea99ae249509f8830ea56624b4636d303bdfd46cf41449"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.76/txco_0.2.76_linux_amd64.tar.gz"
      sha256 "3a1c8d244ec1dfe85a501ac93b2487a846ff192be03c3b600741f11a065ed5be"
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
