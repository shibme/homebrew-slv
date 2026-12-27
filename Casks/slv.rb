cask "slv" do
  arch arm: "arm64", intel: "amd64"

  version "0.28.0"
  sha256 arm:   "27b4d3966df068ea56ae5ec0a89d4e839ab303cd22d2a77c0502db5ff0456e01",
         intel: "a0e47a723db1f40466cb21c99004d3186f93c1aa79582d5ca3292eb2f645db92"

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
