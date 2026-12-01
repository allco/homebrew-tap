# Written by scripts/bump.sh; run it again for a new release rather than editing this by hand.
class Tgit < Formula
  desc "Terminal git client with a branch tree and a commit graph"
  homepage "https://github.com/allco/tgit"

  on_macos do
    on_arm do
      url "https://github.com/allco/tgit/releases/download/v0.1.0/tgit_v0.1.0_darwin_arm64.tar.gz"
      sha256 "2ea74445d9ce44b6b3f02ae5acf834275c10809f3bdba8dbec9bfae83572aad8"
    end
    on_intel do
      url "https://github.com/allco/tgit/releases/download/v0.1.0/tgit_v0.1.0_darwin_amd64.tar.gz"
      sha256 "1403bca46550ce40f534e12046a57ee617b889103be00dc625e3b25e46917ce9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/allco/tgit/releases/download/v0.1.0/tgit_v0.1.0_linux_arm64.tar.gz"
      sha256 "2fc847319409d5903132dab9d635d90d1a55151c5345b439a879175bd9367c86"
    end
    on_intel do
      url "https://github.com/allco/tgit/releases/download/v0.1.0/tgit_v0.1.0_linux_amd64.tar.gz"
      sha256 "6335e60ece940380aee934e6f4392092e4b255c91df43d4d9288b274c7630f1e"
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
