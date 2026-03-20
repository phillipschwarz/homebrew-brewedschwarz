cask "schwarzterm" do
  version "1.0.2"
  sha256 "e324c20fc53644d61d132000bdebad1895ac34e1fc962fe25fdb8cb930f50854"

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
