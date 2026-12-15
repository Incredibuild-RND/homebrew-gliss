# The Homebrew formula for the tap Incredibuild-RND/homebrew-gliss (Formula/gliss.rb), rendered for one release
# by scripts/render-packages.sh from that release's signed SHA256SUMS (docs/distribution.md). Do not edit the rendered
# file in the tap by hand. gliss is the prod channel; gliss-preprod is the preprod one (internal testers).
class Gliss < Formula
  desc "Gliss builder client: sign in, release, status, diagnose and the MCP server"
  homepage "https://glissando.dev"
  version "0.1.16"
  license :cannot_represent

  conflicts_with "gliss-preprod", because: "both install the gliss command"

  on_macos do
    on_arm do
      url "https://get.glissando.dev/cli/0.1.16/gliss_0.1.16_darwin_arm64.tar.gz"
      sha256 "072890796fe01a4d9352b8b5632c2df50a55e33aae9a8a110c7a32f362a03eb1"
    end
    on_intel do
      url "https://get.glissando.dev/cli/0.1.16/gliss_0.1.16_darwin_amd64.tar.gz"
      sha256 "271193ec6a3212764e6ff79097e0ca32ce43eeb0ae032acfaf97a20b15238b08"
    end
  end

  on_linux do
    on_arm do
      url "https://get.glissando.dev/cli/0.1.16/gliss_0.1.16_linux_arm64.tar.gz"
      sha256 "7585c6b90eec1c77eee39e938df17e572054f85cd83938a0fc6274707e99a764"
    end
    on_intel do
      url "https://get.glissando.dev/cli/0.1.16/gliss_0.1.16_linux_amd64.tar.gz"
      sha256 "e129125a08964f3784db1a66f47c200f95cf3fb448176a89ca51170738254aa5"
    end
  end

  def install
    bin.install "gliss"
  end

  test do
    assert_equal "gliss #{version}", shell_output("#{bin}/gliss version").lines.first.strip
  end
end
