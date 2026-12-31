# The Homebrew formula for the tap Incredibuild-RND/homebrew-gliss (Formula/gliss.rb), rendered for one release
# by scripts/render-packages.sh from that release's signed SHA256SUMS (docs/distribution.md). Do not edit the rendered
# file in the tap by hand. gliss is the prod channel; gliss-preprod is the preprod one (internal testers).
class Gliss < Formula
  desc "Gliss builder client: sign in, release, status, diagnose and the MCP server"
  homepage "https://glissando.dev"
  version "0.1.20"
  license :cannot_represent

  conflicts_with "gliss-preprod", because: "both install the gliss command"

  on_macos do
    on_arm do
      url "https://get.glissando.dev/cli/0.1.20/gliss_0.1.20_darwin_arm64.tar.gz"
      sha256 "016ef090d74a937bca1be7ce3af59c81d77d4266411476770d0e4f16b0466d14"
    end
    on_intel do
      url "https://get.glissando.dev/cli/0.1.20/gliss_0.1.20_darwin_amd64.tar.gz"
      sha256 "949b4dc1fc5e9020f014554ac33a3bb26b5bb31e99608e0263d519d635aad268"
    end
  end

  on_linux do
    on_arm do
      url "https://get.glissando.dev/cli/0.1.20/gliss_0.1.20_linux_arm64.tar.gz"
      sha256 "b0261c39eacd4ab67dc941f72191beee76b6a4264de8a7df0ec4d626f4be43f0"
    end
    on_intel do
      url "https://get.glissando.dev/cli/0.1.20/gliss_0.1.20_linux_amd64.tar.gz"
      sha256 "075ea7a353c1dcceda396b2d34b4d574ee644fb01d86882ebd03d777fa9e485d"
    end
  end

  def install
    bin.install "gliss"
  end

  test do
    assert_equal "gliss #{version}", shell_output("#{bin}/gliss version").lines.first.strip
  end
end
