cask "beamstream" do
  version "0.1.2"
  sha256 "5c8fc544550e2609b903405b32a8cf105fc9139868ac906d04ca8a5458c0e7bf"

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
