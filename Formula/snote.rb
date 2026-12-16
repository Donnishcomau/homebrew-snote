class Snote < Formula
  desc "Terminal client for Simplenote notes"
  homepage "https://github.com/donnishcomau/snote"
  url "https://github.com/donnishcomau/snote/releases/download/v0.2.14/snote-0.2.14.tar.gz"
  sha256 "835c64aa8a9a5528a6fa49738ddcca5e47c0f29af943a1eb20e8afc6cb220abf"
  license "GPL-2.0-only"

  depends_on "node"

  on_macos do
    depends_on "flock"
  end

  def install
    libexec.install Dir["*"]
    (bin/"snote").write <<~SH
      #!/bin/bash
      exec /usr/bin/env -u NODE_OPTIONS "#{formula_opt_bin("node")}/node" "#{libexec}/cli.js" "$@"
    SH
  end

  test do
    assert_match "snote #{version}", shell_output("#{bin}/snote --version")
  end
end
