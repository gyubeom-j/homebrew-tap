class Ssmctl < Formula
  desc "AWS Systems Manager session client with a terminal UI"
  homepage "https://github.com/gyubeom-j/ssmctl"
  version "0.1.0-rc.3"

  bottle do
    root_url "https://ghcr.io/v2/gyubeom-j/tap"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "cec0e4ecbddfb1f2719e1ca277357f57f78431e279c3d98894606769e3e5b431"
    sha256 cellar: :any_skip_relocation, sequoia:       "82c9f53173c58048099f37b7ea71c9d3f17705dbc4a4071b06a35b1e174bafee"
  end

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/gyubeom-j/ssmctl/releases/download/v0.1.0-rc.3/ssmctl_v0.1.0-rc.3_darwin_arm64.tar.gz"
      sha256 "9a1c1f6c65d6e1b5cb6cf0249df03a5ea0bff119dc7a6cb5d98d05a8b50f271b"
    end
    on_intel do
      url "https://github.com/gyubeom-j/ssmctl/releases/download/v0.1.0-rc.3/ssmctl_v0.1.0-rc.3_darwin_amd64.tar.gz"
      sha256 "e0f34b33f600bfd8b680ff183211f56cd69682382deab00f0e070470379464f9"
    end
  end

  depends_on :macos

  def install
    bin.install "ssmctl"
    prefix.install "README.md", "docs", "licenses"
  end

  def caveats
    "SSM sessions require: brew install --cask session-manager-plugin"
  end

  test do
    assert_equal "ssmctl v#{version}", shell_output("#{bin}/ssmctl --version").strip
    assert_match "usage: ssmctl", shell_output("#{bin}/ssmctl --help")
    assert_path_exists prefix/"licenses"
  end
end
