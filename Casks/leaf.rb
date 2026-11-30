cask "leaf" do
  version "0.3.0"
  sha256 "84d3267e37399a8aa083af24fa4e2a042bbc9769ec781c4bf445cbf61b648ff4"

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
