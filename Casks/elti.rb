cask "elti" do
  version "0.3.0"
  sha256 "e28a07ef7fe1f363c72e04aa993f0163d9ccfbeab00bafb5c5ec4c279692aa40"

  url "https://github.com/maxname/elti/releases/download/v#{version}/Elti_#{version}_universal.dmg"
  name "Elti"
  desc "SSH client with split terminals, SFTP and port forwarding"
  homepage "https://elti.sh/"

  depends_on macos: ">= :big_sur"

  app "Elti.app"
  binary "#{appdir}/Elti.app/Contents/MacOS/elti"
end
