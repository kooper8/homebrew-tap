# Written by kooper8-cli's release workflow (scripts/formula.sh). Changes
# made here are lost at the next release.
class Kooper8 < Formula
  desc "Operate Kubernetes clusters through kooper8, from a terminal or over MCP"
  homepage "https://kooper8.dev"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kooper8/kooper8-cli/releases/download/v0.1.1/kooper8_0.1.1_darwin_arm64.tar.gz"
      sha256 "2989dd1356a344836fb8cb1060cd703b856d5fdc5c5fecaf1707e73493946ef0"
    end
    on_intel do
      url "https://github.com/kooper8/kooper8-cli/releases/download/v0.1.1/kooper8_0.1.1_darwin_amd64.tar.gz"
      sha256 "257a9d5276d88931bfe90b0c445769c95bfaaa205ca56a8f22e6147778e3660a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kooper8/kooper8-cli/releases/download/v0.1.1/kooper8_0.1.1_linux_arm64.tar.gz"
      sha256 "85b8f2de9e5929fc969f9710554cbd4db9af3dc624c759dc2fc62c391d0f01c3"
    end
    on_intel do
      url "https://github.com/kooper8/kooper8-cli/releases/download/v0.1.1/kooper8_0.1.1_linux_amd64.tar.gz"
      sha256 "b72ba567ef5244ea0bd7f6ef0866601c9c8611ae8d470a0b98e21a9d5faafb4e"
    end
  end

  def install
    bin.install "kooper8"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/kooper8 version")
  end
end
