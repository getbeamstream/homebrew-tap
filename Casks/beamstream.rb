cask "beamstream" do
  version "0.1.1"
  sha256 "f902c3ddc67964970dce801af454c240fed9eb5ac7727830c74885a0cdb6c073"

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
