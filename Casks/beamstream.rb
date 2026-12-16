cask "beamstream" do
  version "0.1.0"
  sha256 "683a87108a39fc393e837268af583e609a7b09f7bcc8a10df5fa27e8287cd999"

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
