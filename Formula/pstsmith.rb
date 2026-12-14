class Pstsmith < Formula
  desc "Convert EML, MBOX and Maildir mail to Outlook PST files, without Outlook"
  homepage "https://github.com/baozdemir/pstsmith"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/baozdemir/pstsmith/releases/download/v0.1.1/pstsmith-aarch64-apple-darwin.tar.gz"
      sha256 "7b29b5bab228b07b5161cdc9ef7341f797e250173ef9d2d61fe10b6fc24a6f63"
    end
    on_intel do
      url "https://github.com/baozdemir/pstsmith/releases/download/v0.1.1/pstsmith-x86_64-apple-darwin.tar.gz"
      sha256 "bb8ee2b3aee43c5a1e01d781e18ac900c7fc152fddce6efe1406a2e363dcdc28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/baozdemir/pstsmith/releases/download/v0.1.1/pstsmith-aarch64-unknown-linux-musl.tar.gz"
      sha256 "36040963bec922821605926f9bf883874df30755385b6b9b194287a4429ca3e2"
    end
    on_intel do
      url "https://github.com/baozdemir/pstsmith/releases/download/v0.1.1/pstsmith-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7b1d393c87ba69cae33773490deeecd4a6aae1d43cfc54f0fb82ea48107ccdbf"
    end
  end

  def install
    bin.install "pstsmith"
  end

  test do
    assert_match "pstsmith #{version}", shell_output("#{bin}/pstsmith --version")
  end
end
