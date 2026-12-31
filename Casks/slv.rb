cask "slv" do
  arch arm: "arm64", intel: "amd64"

  version "0.34.0"
  sha256 arm:   "833287bcc5e2c4a8c56c73c044897d0a71da13c69a58c2d59323719bdf59fed8",
         intel: "f9c775b5401262efbd17a272541c2548054b48b3e489938c33eee2ecb7f2f03e"

  url "https://github.com/shibme/slv/releases/download/v#{version}/slv_darwin_#{arch}.zip"
  name "SLV"
  desc "Securely store, share, and access secrets alongside your codebase"
  homepage "https://slv.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "slv"
  bash_completion "completions/slv.bash"
  zsh_completion "completions/_slv"
  fish_completion "completions/slv.fish"

  preflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "slv"], chdir: "."
    end
  end
end
