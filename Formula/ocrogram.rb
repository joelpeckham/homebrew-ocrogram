# frozen_string_literal: true

class Ocrogram < Formula
  desc "OCR macOS screenshots onto the clipboard with Apple Vision"
  homepage "https://ocrogram.com"
  version "0.1.1"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/joelpeckham/ocrogram/releases/download/v0.1.1/ocrogram-darwin-arm64.tar.gz"
    sha256 "e071b05e45a79a7f38f98028633709f0c419a3b7bb30e0c42d0e0b3edb38166b"
  else
    url "https://github.com/joelpeckham/ocrogram/releases/download/v0.1.1/ocrogram-darwin-amd64.tar.gz"
    sha256 "5af9786b2b4f45a0f4d184bda0acd4188c4bf6a429bd796188d7642a136d99e1"
  end

  head do
    url "https://github.com/joelpeckham/ocrogram.git", branch: "main"
    depends_on "go" => :build
    uses_from_macos "swift" => :build
  end

  depends_on macos: :sonoma

  def install
    if build.head?
      system "make", "VERSION=#{version}"
      bin.install "bin/ocrogram"
      bin.install "bin/ocrogram-helper"
    else
      bin.install "ocrogram"
      bin.install "ocrogram-helper"
    end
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
