# PowerShell itself is MIT-licensed (Microsoft/PowerShell) - see
#  https://github.com/PowerShell/PowerShell/blob/master/LICENSE.txt.
cask "powershell-pkg" do
  arch arm: "arm64", intel: "x64"

  version "7.7.1"
  sha256 arm:   "0fcd8b476277acba49521c1c7ef54aa01977efa92c02297361ab9c1bd8cb48d6",
         intel: "4d859077718f1f09a6062e2a0681118b55a8b4811ad5c2fe19e8362bd529a8a2"

  url "https://github.com/PowerShell/PowerShell/releases/download/v#{version}/powershell-#{version}-osx-#{arch}.pkg"
  name "PowerShell"
  desc "Command-line shell and scripting language"
  homepage "https://github.com/PowerShell/PowerShell"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :macos

  pkg "powershell-#{version}-osx-#{arch}.pkg"

  uninstall pkgutil: "com.microsoft.powershell"

  zap trash: [
    "~/.cache/powershell",
    "~/.config/powershell",
    "~/.local/share/powershell",
  ]

  caveats <<~EOS
    To use Homebrew in PowerShell, run the following in a PowerShell session:
      New-Item -Path (Split-Path -Parent -Path $PROFILE.CurrentUserAllHosts) -ItemType Directory -Force
      Add-Content -Path $PROFILE.CurrentUserAllHosts -Value '$(#{HOMEBREW_PREFIX}/bin/brew shellenv) | Invoke-Expression'
  EOS
end
