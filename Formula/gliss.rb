# The Homebrew formula for the tap Incredibuild-RND/homebrew-gliss (Formula/gliss.rb), rendered for one release
# by scripts/render-packages.sh from that release's signed SHA256SUMS (docs/distribution.md). Do not edit the rendered
# file in the tap by hand. gliss is the prod channel; gliss-preprod is the preprod one (internal testers).
class Gliss < Formula
  desc "Gliss builder client: sign in, release, status, diagnose and the MCP server"
  homepage "https://glissando.dev"
  version "0.1.14"
  license :cannot_represent

  conflicts_with "gliss-preprod", because: "both install the gliss command"

  on_macos do
    on_arm do
      url "https://get.glissando.dev/cli/0.1.14/gliss_0.1.14_darwin_arm64.tar.gz"
      sha256 "dfe8c2b565658e7b3edfda3e0ffccfb8bc798775d7cf58a3ae828335d91f1933"
    end
    on_intel do
      url "https://get.glissando.dev/cli/0.1.14/gliss_0.1.14_darwin_amd64.tar.gz"
      sha256 "03f67ca6bd6294e19f85f7fdda8a3764b5931091c89660c2841030af21b89aff"
    end
  end

  on_linux do
    on_arm do
      url "https://get.glissando.dev/cli/0.1.14/gliss_0.1.14_linux_arm64.tar.gz"
      sha256 "8fc655e5953201f548ef8079ba259d6f93819ec97e2572482b23c83749ea0bb0"
    end
    on_intel do
      url "https://get.glissando.dev/cli/0.1.14/gliss_0.1.14_linux_amd64.tar.gz"
      sha256 "c90b404877647da72a10a6b6757d14bc4f6c9dac5ed15289d09d18a6ffb2ace4"
    end
  end

  def install
    bin.install "gliss"
  end

  test do
    assert_equal "gliss #{version}", shell_output("#{bin}/gliss version").lines.first.strip
  end
end
