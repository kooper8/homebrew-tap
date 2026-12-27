# Written by kooper8-cli's release workflow (scripts/formula.sh). Changes
# made here are lost at the next release.
class Kooper8 < Formula
  desc "Operate Kubernetes clusters through kooper8, from a terminal or over MCP"
  homepage "https://kooper8.dev"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kooper8/kooper8-cli/releases/download/v0.1.0/kooper8_0.1.0_darwin_arm64.tar.gz"
      sha256 "97c79b1904effb749b1ae9769ff52aadb8d678f9c24f4c5cac0bb28e70e92354"
    end
    on_intel do
      url "https://github.com/kooper8/kooper8-cli/releases/download/v0.1.0/kooper8_0.1.0_darwin_amd64.tar.gz"
      sha256 "334be3b60719c34b466c952e0b640ebde6efe111fd276d3ecc2b027aa36eb525"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kooper8/kooper8-cli/releases/download/v0.1.0/kooper8_0.1.0_linux_arm64.tar.gz"
      sha256 "78c71cc557210893527176c90d13c00b51620313fb15a8c543082d490ce69d65"
    end
    on_intel do
      url "https://github.com/kooper8/kooper8-cli/releases/download/v0.1.0/kooper8_0.1.0_linux_amd64.tar.gz"
      sha256 "b8745b0d037ae5615d1c406aeb6cf8c564aee4caf5ff0c797f8d9d20db525ae6"
    end
  end

  def install
    bin.install "kooper8"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/kooper8 version")
  end
end
