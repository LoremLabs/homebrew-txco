class Txco < Formula
  desc "Programmable event chassis for composing operations with txcl"
  homepage "https://github.com/loremlabs/thanks-computer"
  version "0.2.78"
  license "MPL-2.0"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.78"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "5881d0f59e7941f572a30fb3eed65e9d39c42923cafb4ef32086224c81e4f6f7"
    sha256 cellar: :any_skip_relocation, monterey:       "efb075fed63cb4f60fd890726d2913864d41836918243526237391187c9045de"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "489659113daaeb52065097964179aea535436feec8f739f18f2ab5d12e5d175f"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "a0b0d741d02033f6f513f0b6faf976b51ec2eba08660a914846bcc67f5607c9c"
  end

  on_macos do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.78/txco_0.2.78_darwin_arm64.tar.gz"
      sha256 "bc480113b6c5f76bf8d8a29f32424b9b007070977678d944aab17f742a0e1b6c"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.78/txco_0.2.78_darwin_amd64.tar.gz"
      sha256 "85524697a07fb604d4050b0cc71261296f4800777f1fbd7b6db7a691c2b7a2e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.78/txco_0.2.78_linux_arm64.tar.gz"
      sha256 "3864878a6e500e84eed9b2bda339bef73c28f726b3f0c7ab30fb4437ee44008f"
    end
    on_intel do
      url "https://github.com/loremlabs/thanks-computer/releases/download/v0.2.78/txco_0.2.78_linux_amd64.tar.gz"
      sha256 "1a20c9b73f99e1eb01ab952279b96c0ded8e015cca9668fdccf342b86d483d2f"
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
