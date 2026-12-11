cask "monitaurus" do
  version "1.2.0"
  sha256 "408b02b07b74d6e32e606cd0d1312d4d0df9ed91ddc27cd885a689f384a4217f"

  url "https://github.com/peter-trerotola/monitaurus/releases/download/v#{version}/monitaurus_#{version}_darwin_all.tar.gz"
  name "monitaurus"
  desc "Eats every event stream, spits out only what you want - token-free event waiting for AI agents"
  homepage "https://github.com/peter-trerotola/monitaurus"

  binary "monitaurus"

  # The binary is a universal static build, but it is not yet signed or
  # notarized, so Gatekeeper would block the first run. The checksum above
  # is the integrity guarantee; drop the quarantine flag after staging.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{staged_path}/monitaurus"],
                   must_succeed: false
  end
end
