# The Homebrew formula for the tap Incredibuild-RND/homebrew-gliss (Formula/gliss.rb), rendered for one release
# by scripts/render-packages.sh from that release's signed SHA256SUMS (docs/distribution.md). Do not edit the rendered
# file in the tap by hand. gliss is the prod channel; gliss-preprod is the preprod one (internal testers).
class Gliss < Formula
  desc "Gliss builder client: sign in, release, status, diagnose and the MCP server"
  homepage "https://glissando.dev"
  version "0.1.18"
  license :cannot_represent

  conflicts_with "gliss-preprod", because: "both install the gliss command"

  on_macos do
    on_arm do
      url "https://get.glissando.dev/cli/0.1.18/gliss_0.1.18_darwin_arm64.tar.gz"
      sha256 "09bb9402c7ad6fb4b4a1cf530c3d3cefbd1c7a677a275b7540602d3fac66253c"
    end
    on_intel do
      url "https://get.glissando.dev/cli/0.1.18/gliss_0.1.18_darwin_amd64.tar.gz"
      sha256 "38bb389c2cc2153c4c745a59b1cf156dadd8d006e75ef6e2c2a0c62cd12711db"
    end
  end

  on_linux do
    on_arm do
      url "https://get.glissando.dev/cli/0.1.18/gliss_0.1.18_linux_arm64.tar.gz"
      sha256 "aa7f2fc6c9da9fbd02f56ca902a44672cd4fe29dc8a5d371d0d22e72b858c387"
    end
    on_intel do
      url "https://get.glissando.dev/cli/0.1.18/gliss_0.1.18_linux_amd64.tar.gz"
      sha256 "8cf1676e8f39c5900680947ad5de386be5f71cea3ccf28143b9804559b942a63"
    end
  end

  def install
    bin.install "gliss"
  end

  test do
    assert_equal "gliss #{version}", shell_output("#{bin}/gliss version").lines.first.strip
  end
end
