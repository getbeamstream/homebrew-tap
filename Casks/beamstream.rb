cask "beamstream" do
  version "0.1.2"
  sha256 "15e04e78f0451cf7b9b1f8f7cd47f9392a59b2a2ac4225c18fc131e4ac75980b"

  url "https://github.com/getbeamstream/beamstream/releases/download/v#{version}/Beamstream.zip"
  name "Beamstream"
  desc "Keyboard launcher with clipboard history, snippets and window layouts"
  homepage "https://github.com/getbeamstream/beamstream"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Beamstream.app"

  uninstall quit: "io.github.getbeamstream.beamstream"

  zap trash: "~/Library/Application Support/Beamstream"
end
