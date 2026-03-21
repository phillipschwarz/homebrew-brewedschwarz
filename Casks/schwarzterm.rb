cask "schwarzterm" do
  version "1.0.21"
  sha256 "05fa0ec3afe074fa929fc912991fd9c637f268fd57a919d55c1f5e2948ac8fa3"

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
