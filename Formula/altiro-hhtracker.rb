class AltiroHhtracker < Formula
  desc "Work-hours MCP tracker for AI coding sessions"
  homepage "https://github.com/serumax/altiro-hhtracker"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/serumax/altiro-hhtracker/releases/download/v0.5.0/altiro-hhtracker_0.5.0_darwin_arm64.tar.gz"
      sha256 "cf14f964c348af82a85012a9782db04c062d5f475a31616ac1ba6d9524c0410e"
    end
    on_intel do
      url "https://github.com/serumax/altiro-hhtracker/releases/download/v0.5.0/altiro-hhtracker_0.5.0_darwin_amd64.tar.gz"
      sha256 "356fc1fcaa46a6210c043a679c690eb2fa682023d1081eef2aac2c16f2a1fee6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/serumax/altiro-hhtracker/releases/download/v0.5.0/altiro-hhtracker_0.5.0_linux_amd64.tar.gz"
      sha256 "e0a75fe289ddca67414f73f22f6c7eb3fe772eafc53adbc68f1ffd7b895b1d9f"
    end
  end

  def install
    bin.install "altiro-hhtracker"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/altiro-hhtracker --version")
  end
end
