# The Homebrew formula for the tap Incredibuild-RND/homebrew-gliss (Formula/gliss.rb), rendered for one release
# by scripts/render-packages.sh from that release's signed SHA256SUMS (docs/distribution.md). Do not edit the rendered
# file in the tap by hand. gliss is the prod channel; gliss-preprod is the preprod one (internal testers).
class Gliss < Formula
  desc "Gliss builder client: sign in, release, status, diagnose and the MCP server"
  homepage "https://glissando.dev"
  version "0.1.17"
  license :cannot_represent

  conflicts_with "gliss-preprod", because: "both install the gliss command"

  on_macos do
    on_arm do
      url "https://get.glissando.dev/cli/0.1.17/gliss_0.1.17_darwin_arm64.tar.gz"
      sha256 "9c11794c0fe48abcb98374e0c8e1c50a6152a9f06b46956a0bad9ecf6f87c94a"
    end
    on_intel do
      url "https://get.glissando.dev/cli/0.1.17/gliss_0.1.17_darwin_amd64.tar.gz"
      sha256 "cfa77a607390082759a7d51c2120448a6a4f1f4750e90ade54b3f38678fb8283"
    end
  end

  on_linux do
    on_arm do
      url "https://get.glissando.dev/cli/0.1.17/gliss_0.1.17_linux_arm64.tar.gz"
      sha256 "a3fc1cf1c3c0bf963f6b1126669b2261e9a1560e09448eb5052524255b41abe8"
    end
    on_intel do
      url "https://get.glissando.dev/cli/0.1.17/gliss_0.1.17_linux_amd64.tar.gz"
      sha256 "5d879a62f51da8bf5f5de64ddee4682b39c604b9a0694e22464701563c599ad9"
    end
  end

  def install
    bin.install "gliss"
  end

  test do
    assert_equal "gliss #{version}", shell_output("#{bin}/gliss version").lines.first.strip
  end
end
