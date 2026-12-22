class Snote < Formula
  desc "Terminal client for Simplenote notes"
  homepage "https://github.com/donnishcomau/snote"
  license "GPL-2.0-only"

  on_macos do
    url "https://github.com/donnishcomau/snote/releases/download/v0.2.16/snote-0.2.16-darwin-arm64.tar.xz"
    sha256 "b36bbb5ba14cbc544b45f0ac5edd18640663cb334912afff95d400bfe9d17fce"
    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/donnishcomau/snote/releases/download/v0.2.16/snote-0.2.16-linux-x64.tar.xz"
    sha256 "096b71adc1d896f4fddb9abaca2d6dee165a6cf67b2047d45c0115868432000a"
    depends_on arch: :x86_64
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
