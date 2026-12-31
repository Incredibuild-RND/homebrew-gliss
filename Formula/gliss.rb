# The Homebrew formula for the tap Incredibuild-RND/homebrew-gliss (Formula/gliss.rb), rendered for one release
# by scripts/render-packages.sh from that release's signed SHA256SUMS (docs/distribution.md). Do not edit the rendered
# file in the tap by hand. gliss is the prod channel; gliss-preprod is the preprod one (internal testers).
class Gliss < Formula
  desc "Gliss builder client: sign in, release, status, diagnose and the MCP server"
  homepage "https://glissando.dev"
  version "0.1.19"
  license :cannot_represent

  conflicts_with "gliss-preprod", because: "both install the gliss command"

  on_macos do
    on_arm do
      url "https://get.glissando.dev/cli/0.1.19/gliss_0.1.19_darwin_arm64.tar.gz"
      sha256 "3f4c4a29d97caca372358704ed9641d1f2ff9b9533e85045ab8e52eb40b63daa"
    end
    on_intel do
      url "https://get.glissando.dev/cli/0.1.19/gliss_0.1.19_darwin_amd64.tar.gz"
      sha256 "a7727f30babbd2665fa0a58d17098638ec55f6f963067c9e27edd30ee03aa572"
    end
  end

  on_linux do
    on_arm do
      url "https://get.glissando.dev/cli/0.1.19/gliss_0.1.19_linux_arm64.tar.gz"
      sha256 "a6fa9e78f81a7e6e54e68fa1d92c9b12a58744513e41b9e1993b220fa1db9591"
    end
    on_intel do
      url "https://get.glissando.dev/cli/0.1.19/gliss_0.1.19_linux_amd64.tar.gz"
      sha256 "7c07152a7c158c48d3a8e3c2f7bbe044cdd3d2e49a17b10e70da2650304b5f1b"
    end
  end

  def install
    bin.install "gliss"
  end

  test do
    assert_equal "gliss #{version}", shell_output("#{bin}/gliss version").lines.first.strip
  end
end
