cask "schwarzterm" do
  version "1.0.1"
  sha256 "aaffb59cdcd89efaad7104f8add61fb13f3f22174eab5d2ea5c09158ef27348f"

  url "https://github.com/phillipschwarz/schwarzterm/releases/download/v#{version}/schwarzterm.zip"
  name "schwarzterm"
  desc "Terminal and editor app"
  homepage "https://github.com/phillipschwarz/schwarzterm"

  app "schwarzterm.app"
  
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/schwarzterm.app"],
                   sudo: false
  end
end
