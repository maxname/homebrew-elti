cask "elti" do
  version "0.2.0"
  sha256 "869af55a4a3ec5d44a64837bc993524c1d8be47f87ee9456662fd6a8b545798b"

  url "https://github.com/maxname/elti/releases/download/v#{version}/Elti_#{version}_universal.dmg"
  name "Elti"
  desc "SSH client with split terminals, SFTP and port forwarding"
  homepage "https://elti.sh/"

  depends_on macos: ">= :big_sur"

  app "Elti.app"
  binary "#{appdir}/Elti.app/Contents/MacOS/elti"
end
