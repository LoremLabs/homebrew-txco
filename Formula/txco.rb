class Txco < Formula
  desc "Programmable event chassis for composing operations with txcl"
  homepage "https://github.com/loremlabs/thanks-computer"
  version "0.2.71"
  license "MPL-2.0"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.71"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "192685b93f076dd9d86e05d5391d075fc5f36b425e6057f7e875ddf1815744cf"
    sha256 cellar: :any_skip_relocation, monterey:       "34d70beaeb3b9c58126dc1b3f86fddf7dbf227a71e34cbc3dd9f973afdb6c595"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "b51829fea0a490957f7eb4cfb374fbf9577314dd77ab21d4a24c44519cba0bca"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "b2e8a98f9ca760d06dd108f14fd3b1b7a125b13869ddca5a6fa484b04c178d6a"
  end

  on_macos do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.71/txco_0.2.71_darwin_arm64.tar.gz"
      sha256 "0d9f71fb92727edcfd8ceb38cb21c708cb97576f93a3cd3e8e181ff9abf3f208"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.71/txco_0.2.71_darwin_amd64.tar.gz"
      sha256 "fa749b278943a4da0516987412d99eab982eccb65a90adcf027072d4c40caadc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.71/txco_0.2.71_linux_arm64.tar.gz"
      sha256 "dedd0911c260f952b80007195434717595c638db98729766486e523f87fa6fe4"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.71/txco_0.2.71_linux_amd64.tar.gz"
      sha256 "bd67b3b3ba02b7334adb6a0f10b09ad8008b5b8625c281906b7517df75401381"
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
