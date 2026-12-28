class Removemacai < Formula
  desc "Debloat macOS: turn off Apple Intelligence, analytics, ads and pop-ups"
  homepage "https://github.com/omlahore/RemoveMacAI"
  url "https://github.com/omlahore/RemoveMacAI/releases/download/v1.7.0/removemacai-darwin-arm64.tar.gz"
  version "1.7.0"
  sha256 "a527b49b5e65f8cc7ff81c47ec655c7f361aa7ec6a73aa1b122c313b89f7d8b3"
  license "MIT"
  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "removemacai"
    prefix.install "THIRD-PARTY-NOTICES.md"
  end

  def caveats
    <<~EOS
      RemoveMacAI Pro puts your settings back after every macOS update and cleans up every Sunday:
        https://buy.polar.sh/polar_cl_Z54NOJc9JPvxDO9zsGYEZIzKMtxZ4jj2YU1KO1126Dd?utm_source=homebrew
    EOS
  end

  test do
    system bin/"removemacai", "selftest"
  end
end
