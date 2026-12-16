class Snote < Formula
  desc "Terminal client for Simplenote notes"
  homepage "https://github.com/donnishcomau/snote"
  url "https://github.com/donnishcomau/snote/releases/download/v0.2.15/snote-0.2.15.tar.gz"
  sha256 "9ac0a95e3d8d037e53d9311b5e47bef37b988a226c8a76af1776ffe9da1afd11"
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
