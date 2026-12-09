cask "elti" do
  version "0.4.0"
  sha256 "7a2d74458133c68815ef38091e5b21faf52ba11fdf8ab84e52595165456fcae0"

  url "https://github.com/maxname/elti/releases/download/v#{version}/Elti_#{version}_universal.dmg"
  name "Elti"
  desc "SSH client with split terminals, SFTP and port forwarding"
  homepage "https://elti.sh/"

  depends_on macos: ">= :big_sur"

  app "Elti.app"
  binary "#{appdir}/Elti.app/Contents/MacOS/elti"
end
