# frozen_string_literal: true

class Ocrogram < Formula
  desc "OCR macOS screenshots onto the clipboard with Apple Vision"
  homepage "https://ocrogram.com"
  url "https://github.com/joelpeckham/ocrogram/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "b815a185718c0f7e9a732d3e03c545a86a68ca91705a9a15b7ea48e1c98642ab"
  license "MIT"
  head "https://github.com/joelpeckham/ocrogram.git", branch: "main"

  depends_on :macos
  depends_on "go" => :build
  uses_from_macos "swift" => :build

  def install
    system "make", "VERSION=#{version}"
    bin.install "bin/ocrogram"
    bin.install "bin/ocrogram-helper"
  end

  def caveats
    <<~EOS
      Run `ocrogram start` to enable the login item.
      `ocrogram stop` removes it.
      Docs: https://ocrogram.com/#install
    EOS
  end

  test do
    assert_match "ocrogram", shell_output("#{bin}/ocrogram --version")
    assert_match "usage: ocrogram-helper", shell_output("#{bin}/ocrogram-helper 2>&1", 2)
  end
end
