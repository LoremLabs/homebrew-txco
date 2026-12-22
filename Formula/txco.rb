class Txco < Formula
  desc "Programmable event chassis for composing operations with txcl"
  homepage "https://github.com/loremlabs/thanks-computer"
  version "0.2.83"
  license "MPL-2.0"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.83"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "29c5ed19322d4062b68428db6811f99e8a5f8cfb611cb688213300d79b6325e1"
    sha256 cellar: :any_skip_relocation, monterey:       "bc34ec1d221fd266896ce9ed1c688919886e65b77116d986a680bf651163698c"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "4389881fa5f9b9d38e8d9ba5ffcb3d53949d268da2377ca60a10fe0b769ac70a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "59e01c4da140785ebaf1747f7e7a16e1b0baf1ea9f9f82d7ce89a73ee471acb9"
  end

  on_macos do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.83/txco_0.2.83_darwin_arm64.tar.gz"
      sha256 "582001e0e19aee5b1f8af4b57ec36248e999b5069732b2521bc15d5b337ba391"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.83/txco_0.2.83_darwin_amd64.tar.gz"
      sha256 "78e56d124f6d545da6ac753f4d34c01cc6a53e80c952c9ae85e71c779c5c68f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.83/txco_0.2.83_linux_arm64.tar.gz"
      sha256 "f2fe805f80179f210cd98d0984e2700c6e17f65671540c7fae67fccffc35206e"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.83/txco_0.2.83_linux_amd64.tar.gz"
      sha256 "68ba856e94cbb2e4d6a76eed3a6363955632b700565f64af4a16767e58764212"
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
