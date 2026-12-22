# Written by scripts/bump.sh; run it again for a new release rather than editing this by hand.
class Tgit < Formula
  desc "Terminal git client with a branch tree and a commit graph"
  homepage "https://github.com/allco/tgit"

  on_macos do
    on_arm do
      url "https://github.com/allco/tgit/releases/download/v0.4.0/tgit_v0.4.0_darwin_arm64.tar.gz"
      sha256 "267fe37e1852ba6b4530383cfd1f5338bb367b9deb3fe33df741e865851145d5"
    end
    on_intel do
      url "https://github.com/allco/tgit/releases/download/v0.4.0/tgit_v0.4.0_darwin_amd64.tar.gz"
      sha256 "a118c3d4660e44c26648adbff8ba33938e56738e5b17bff0e4fcc7eebac7fb8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/allco/tgit/releases/download/v0.4.0/tgit_v0.4.0_linux_arm64.tar.gz"
      sha256 "612c8e8e73675150c6e2f508b90624f294566d71ed9295e2e2e0e5034fe79987"
    end
    on_intel do
      url "https://github.com/allco/tgit/releases/download/v0.4.0/tgit_v0.4.0_linux_amd64.tar.gz"
      sha256 "5aa3855656b0f5cfc18b00f43a8c34ec32d5c74534a84c536c1c79c4b99c1861"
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
