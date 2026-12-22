# Written by scripts/bump.sh; run it again for a new release rather than editing this by hand.
class Tgit < Formula
  desc "Terminal git client with a branch tree and a commit graph"
  homepage "https://github.com/allco/tgit"

  on_macos do
    on_arm do
      url "https://github.com/allco/tgit/releases/download/v0.3.0/tgit_v0.3.0_darwin_arm64.tar.gz"
      sha256 "d0380360daf4c8405f9ef4f73ec153e3a4c8759df0885e13390e5784ba35a2de"
    end
    on_intel do
      url "https://github.com/allco/tgit/releases/download/v0.3.0/tgit_v0.3.0_darwin_amd64.tar.gz"
      sha256 "5dc004bed2da122080eaaf4541e99cf976dfdd4e07208fea31ffa310d792d36b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/allco/tgit/releases/download/v0.3.0/tgit_v0.3.0_linux_arm64.tar.gz"
      sha256 "42431ef43b39af4db72b62b094149387f5bb127dd032c5e2f3f163112f5888f9"
    end
    on_intel do
      url "https://github.com/allco/tgit/releases/download/v0.3.0/tgit_v0.3.0_linux_amd64.tar.gz"
      sha256 "887db484efa7dfd4bb575fd5a5e475d0f54e97fed9ee92ad2161795b49b80f0c"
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
