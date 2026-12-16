cask "beamstream" do
  version "0.1.1"
  sha256 "6ebe70cd3df2292869a4d139b32791d22072b0ba10df14b2565214d6704337f6"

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
