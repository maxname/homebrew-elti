cask "elti" do
  version "0.3.1"
  sha256 "8598de0e4532d6c491706a05dd819f90d2e8d3a2608876bcb05f45c16bdd3daa"

  url "https://github.com/maxname/elti/releases/download/v#{version}/Elti_#{version}_universal.dmg"
  name "Elti"
  desc "SSH client with split terminals, SFTP and port forwarding"
  homepage "https://elti.sh/"

  depends_on macos: ">= :big_sur"

  app "Elti.app"
  binary "#{appdir}/Elti.app/Contents/MacOS/elti"
end
