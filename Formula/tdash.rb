# Written by scripts/bump.sh; run it again for a new release rather than editing this by hand.
class Tdash < Formula
  desc "Terminal dashboard of tables, Markdown and charts, described in one JSON file"
  homepage "https://github.com/allco/tdash"

  on_macos do
    on_arm do
      url "https://github.com/allco/tdash/releases/download/v1.7.3/tdash_v1.7.3_darwin_arm64.tar.gz"
      sha256 "8dcdef8316657f7cd644ce2e018d4a720f91b490c11f39578a0a9ddfd0c9d367"
    end
    on_intel do
      url "https://github.com/allco/tdash/releases/download/v1.7.3/tdash_v1.7.3_darwin_amd64.tar.gz"
      sha256 "f9730baa96c9aab2ea19a4b5cfbac1757d9aa20b8cbba2e211c1afc60d5f848b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/allco/tdash/releases/download/v1.7.3/tdash_v1.7.3_linux_arm64.tar.gz"
      sha256 "2d3cda9735876c28ccd6ad0bf16d7324f7e7c4d5a48e7ef7345bbb70116fcc6b"
    end
    on_intel do
      url "https://github.com/allco/tdash/releases/download/v1.7.3/tdash_v1.7.3_linux_amd64.tar.gz"
      sha256 "7686a6ba16d4f4405ce23eb5a8db65c490cc5b1366475b1678d18fba6ac48cc1"
    end
  end

  def install
    bin.install "tdash"
    pkgshare.install "examples"
    doc.install "README.md", "SPEC.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tdash --version")
  end
end
