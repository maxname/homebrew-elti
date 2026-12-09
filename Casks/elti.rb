cask "elti" do
  version "0.5.0"
  sha256 "0f207451fabb5bb12b88f43ea4e9adb184c1e014610a4288fe9d06009a919d94"

  url "https://github.com/maxname/elti/releases/download/v#{version}/Elti_#{version}_universal.dmg"
  name "Elti"
  desc "SSH client with split terminals, SFTP and port forwarding"
  homepage "https://elti.sh/"

  depends_on macos: ">= :big_sur"

  app "Elti.app"
  binary "#{appdir}/Elti.app/Contents/MacOS/elti"
end
