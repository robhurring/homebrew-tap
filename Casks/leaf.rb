cask "leaf" do
  version "0.4.0"
  sha256 "3cee4ef269b6c2580af34f443ef56bce502d787f60d135ebf6f1ac9bc0fe42f3"

  url "https://github.com/robhurring/leaf/releases/download/v#{version}/leaf-#{version}-macos-universal.zip"
  name "leaf"
  desc "Markdown reader for folders of notes and docs"
  homepage "https://github.com/robhurring/leaf"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "leaf reader.app"
  binary "#{appdir}/leaf reader.app/Contents/MacOS/leaf"

  zap trash: "~/.config/leaf"
end
