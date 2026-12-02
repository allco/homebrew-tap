# Written by scripts/bump.sh; run it again for a new release rather than editing this by hand.
class Tgit < Formula
  desc "Terminal git client with a branch tree and a commit graph"
  homepage "https://github.com/allco/tgit"

  on_macos do
    on_arm do
      url "https://github.com/allco/tgit/releases/download/v0.2.1/tgit_v0.2.1_darwin_arm64.tar.gz"
      sha256 "cc3aab6cf6b57f0bc4a7c809acbe5e460e18336dae64f7567d7a1c999d5c3843"
    end
    on_intel do
      url "https://github.com/allco/tgit/releases/download/v0.2.1/tgit_v0.2.1_darwin_amd64.tar.gz"
      sha256 "4a580caaed8551efbe01be16961a25f981221a588846ac0254222a92f4802738"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/allco/tgit/releases/download/v0.2.1/tgit_v0.2.1_linux_arm64.tar.gz"
      sha256 "a58eea693bf2ce2c997ba9cda64d9b1e1cbcc89c42083ac2bf62240d86f9382a"
    end
    on_intel do
      url "https://github.com/allco/tgit/releases/download/v0.2.1/tgit_v0.2.1_linux_amd64.tar.gz"
      sha256 "6c1f4d7fcd60315949ad69f90733fb52ad76c82a7bafabb3ac9fda701b160445"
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
