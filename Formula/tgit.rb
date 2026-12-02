# Written by scripts/bump.sh; run it again for a new release rather than editing this by hand.
class Tgit < Formula
  desc "Terminal git client with a branch tree and a commit graph"
  homepage "https://github.com/allco/tgit"

  on_macos do
    on_arm do
      url "https://github.com/allco/tgit/releases/download/v0.2.0/tgit_v0.2.0_darwin_arm64.tar.gz"
      sha256 "61be8001e392bb4719d45874effa599d6a11103abc951f67dcadac2bdd322d2c"
    end
    on_intel do
      url "https://github.com/allco/tgit/releases/download/v0.2.0/tgit_v0.2.0_darwin_amd64.tar.gz"
      sha256 "cbfbce66273c57df2d9b1feda464d7c574afc2944b17d8e8b278484359c5348c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/allco/tgit/releases/download/v0.2.0/tgit_v0.2.0_linux_arm64.tar.gz"
      sha256 "f058a1736af9481dd82771dff9e326624fc9232b0b13d78adcdb98b342e164a5"
    end
    on_intel do
      url "https://github.com/allco/tgit/releases/download/v0.2.0/tgit_v0.2.0_linux_amd64.tar.gz"
      sha256 "b709e5227cd4c491fbcb92d65e9aee15670b5ed6d2352d873f846d07302c7e03"
    end
  end

  def install
    bin.install "tgit"
    doc.install "README.md", "SPEC.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tgit --version")
  end
end
