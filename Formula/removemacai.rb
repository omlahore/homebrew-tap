class Removemacai < Formula
  desc "Debloat macOS: turn off Apple Intelligence, analytics, ads and pop-ups"
  homepage "https://github.com/omlahore/RemoveMacAI"
  url "https://github.com/omlahore/RemoveMacAI/releases/download/v1.4.0/removemacai-darwin-arm64.tar.gz"
  version "1.4.0"
  sha256 "d26e15807f09f34d84f238431d3240bfb0b04e32ee560efb53b07e1bd7452706"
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
