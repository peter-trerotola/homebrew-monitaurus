# typed: false
# frozen_string_literal: true

class Monitaurus < Formula
  desc "Eats every event stream, spits out only what you want - token-free event waiting for AI agents"
  homepage "https://github.com/peter-trerotola/monitaurus"
  version "1.2.0"
  license "MIT"

  on_macos do
    url "https://github.com/peter-trerotola/monitaurus/releases/download/v1.2.0/monitaurus_1.2.0_darwin_all.tar.gz"
    sha256 "408b02b07b74d6e32e606cd0d1312d4d0df9ed91ddc27cd885a689f384a4217f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/peter-trerotola/monitaurus/releases/download/v1.2.0/monitaurus_1.2.0_linux_arm64.tar.gz"
      sha256 "e247c62ee0704a2476d867de7ed5019a76fdbef17ef0fbbcadd78c29964fcd6f"
    else
      url "https://github.com/peter-trerotola/monitaurus/releases/download/v1.2.0/monitaurus_1.2.0_linux_amd64.tar.gz"
      sha256 "8f6c18b081dbcbe91cf61fbb679a35096b82157d28803dac4d77c7caf457637d"
    end
  end

  def install
    bin.install "monitaurus"
  end

  test do
    system "#{bin}/monitaurus", "version"
  end
end
