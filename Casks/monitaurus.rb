cask "monitaurus" do
  version "1.2.0"
  sha256 "408b02b07b74d6e32e606cd0d1312d4d0df9ed91ddc27cd885a689f384a4217f"

  url "https://github.com/peter-trerotola/monitaurus/releases/download/v#{version}/monitaurus_#{version}_darwin_all.tar.gz"
  name "monitaurus"
  desc "Eats every event stream, spits out only what you want - token-free event waiting for AI agents"
  homepage "https://github.com/peter-trerotola/monitaurus"

  binary "monitaurus"

  # The tarball holds a universal (arm64 + x86_64) static binary, so no
  # arch stanza and no Command Line Tools are needed.
end
