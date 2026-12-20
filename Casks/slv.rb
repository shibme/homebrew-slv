cask "slv" do
  arch arm: "arm64", intel: "amd64"

  version "0.26.1"
  sha256 arm:   "0ae224163abfbddec4cb4e89977c7fa71fb3ec44512ab6261481c3909212ff0f",
         intel: "820ae1d4439fed475deda9e0fe10ddb5ed6e2f4798a7e1b29f0efe30e543ee72"

  url "https://github.com/shibme/slv/releases/download/v#{version}/slv_darwin_#{arch}.zip"
  name "SLV"
  desc "Securely store, share, and access secrets alongside your codebase"
  homepage "https://slv.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "slv"
  generate_completions_from_executable(bin/"slv", shell_parameter_format: :cobra)

  preflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "slv"], chdir: "."
    end
  end
end
