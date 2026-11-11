# PowerShell itself is MIT-licensed (Microsoft/PowerShell) - see
#  https://github.com/PowerShell/PowerShell/blob/master/LICENSE.txt.
cask "powershell-pkg" do
  arch arm: "arm64", intel: "x64"

  version "7.7.0"
  sha256 arm:   "a15e395a9749b67501e69e52e07ef53bbb39ed2c97ed18940d5497e9c0e49a2e",
         intel: "550a8afe52c4d6782bc60b1c26d248a851ef263594758f873bbb92baa48516df"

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
