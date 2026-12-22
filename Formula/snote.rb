class Snote < Formula
  desc "Terminal client for Simplenote notes"
  homepage "https://github.com/donnishcomau/snote"
  license "GPL-2.0-only"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/donnishcomau/snote/releases/download/v0.2.17/snote-0.2.17-darwin-arm64.tar.xz"
      sha256 "550790a57a0add07a97335719ada729e3dc3532261c46cdcf2357e9416418d93"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/donnishcomau/snote/releases/download/v0.2.17/snote-0.2.17-linux-x64.tar.xz"
      sha256 "620747eb4f69cf1097b45dc151cb146e31428eb224cc2c39e19f49423c26ed86"
    end
  end

  def install
    libexec.install Dir["*"] - ["update-helper"]
    (bin/"snote").write <<~SH
      #!/bin/bash
      for v in $(compgen -e); do [[ $v == BUN_* ]] && unset "$v"; done
      exec "#{libexec}/snote" "$@"
    SH
  end

  test do
    assert_match "snote #{version}", shell_output("/usr/bin/env BUN_BE_BUN=1 #{bin}/snote --version")
  end
end
