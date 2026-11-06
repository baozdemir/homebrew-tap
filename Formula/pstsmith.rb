class Pstsmith < Formula
  desc "Convert EML, MBOX and Maildir mail to Outlook PST files, without Outlook"
  homepage "https://github.com/baozdemir/pstsmith"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/baozdemir/pstsmith/releases/download/v0.1.0/pstsmith-aarch64-apple-darwin.tar.gz"
      sha256 "5c6e1404fd61d71d196620fd3dce90a4172f4efe700f4e88150a0d2a6ac6855d"
    end
    on_intel do
      url "https://github.com/baozdemir/pstsmith/releases/download/v0.1.0/pstsmith-x86_64-apple-darwin.tar.gz"
      sha256 "e4d04547ff0922debe46c1a88dab9f8766bad4aff48013c31816aef3abfe479e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/baozdemir/pstsmith/releases/download/v0.1.0/pstsmith-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e39334c5f59e6904ca3204cc21f890795ed0337a7c3c333888b922f011363050"
    end
    on_intel do
      url "https://github.com/baozdemir/pstsmith/releases/download/v0.1.0/pstsmith-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4a23b73528bb33bacbd06d914fc1d3a65301712c4af65b89222107b07fe5f090"
    end
  end

  def install
    bin.install "pstsmith"
  end

  test do
    assert_match "pstsmith #{version}", shell_output("#{bin}/pstsmith --version")
  end
end
