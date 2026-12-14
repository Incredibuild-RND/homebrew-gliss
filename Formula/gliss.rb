# The Homebrew formula for the tap Incredibuild-RND/homebrew-gliss (Formula/gliss.rb), rendered for one release
# by scripts/render-packages.sh from that release's signed SHA256SUMS (docs/distribution.md). Do not edit the rendered
# file in the tap by hand. gliss is the prod channel; gliss-preprod is the preprod one (internal testers).
class Gliss < Formula
  desc "Gliss builder client: sign in, release, status, diagnose and the MCP server"
  homepage "https://glissando.dev"
  version "0.1.15"
  license :cannot_represent

  conflicts_with "gliss-preprod", because: "both install the gliss command"

  on_macos do
    on_arm do
      url "https://get.glissando.dev/cli/0.1.15/gliss_0.1.15_darwin_arm64.tar.gz"
      sha256 "e9409fc9aed1d72cfef8126138be0b08668ed95f9ebfddd5c88e61c07059d400"
    end
    on_intel do
      url "https://get.glissando.dev/cli/0.1.15/gliss_0.1.15_darwin_amd64.tar.gz"
      sha256 "586608b899df4da8a8d9a9ffe6856f13c24787ee831824b4ea5b3a16745f30cc"
    end
  end

  on_linux do
    on_arm do
      url "https://get.glissando.dev/cli/0.1.15/gliss_0.1.15_linux_arm64.tar.gz"
      sha256 "5485844cfca8704066082f872c69388d2cd24fca8f512269f5f23ed83a8c8fee"
    end
    on_intel do
      url "https://get.glissando.dev/cli/0.1.15/gliss_0.1.15_linux_amd64.tar.gz"
      sha256 "b4fa3d5a6a0b8dcdd5b4ac4af424a2b04bdda807fbd368714b662664b3bdedb5"
    end
  end

  def install
    bin.install "gliss"
  end

  test do
    assert_equal "gliss #{version}", shell_output("#{bin}/gliss version").lines.first.strip
  end
end
