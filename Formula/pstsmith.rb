class Pstsmith < Formula
  desc "Convert EML, MBOX and Maildir mail to Outlook PST files, without Outlook"
  homepage "https://github.com/baozdemir/pstsmith"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/baozdemir/pstsmith/releases/download/v0.1.2/pstsmith-aarch64-apple-darwin.tar.gz"
      sha256 "8587d1e26e8c8dea1826cddf4979ad3f70da6c4d5eb9828c567ae4c9cc3ccff4"
    end
    on_intel do
      url "https://github.com/baozdemir/pstsmith/releases/download/v0.1.2/pstsmith-x86_64-apple-darwin.tar.gz"
      sha256 "be7b6dfc75454c8aec5fcd49989825a23f5dec5520feda68600c8072f62732ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/baozdemir/pstsmith/releases/download/v0.1.2/pstsmith-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d11dd50e719278c05694e87ed0ecf2020baba279a9de89a082a3879f7f0d622a"
    end
    on_intel do
      url "https://github.com/baozdemir/pstsmith/releases/download/v0.1.2/pstsmith-x86_64-unknown-linux-musl.tar.gz"
      sha256 "29c66a8fdb9e75036209cfd3b09a2085f4a9a343c161bd8c87eaa33a8f997adf"
    end
  end

  def install
    bin.install "pstsmith"
  end

  test do
    assert_match "pstsmith #{version}", shell_output("#{bin}/pstsmith --version")
  end
end
