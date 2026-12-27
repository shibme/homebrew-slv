cask "slv" do
  arch arm: "arm64", intel: "amd64"

  version "0.30.0"
  sha256 arm:   "bc459da4bbf624da577c8dc8235c1ce4347148a2bb2d3ad4c867d8aae9f888ae",
         intel: "bc4e3470b0d9e6ef0626b6aed968316d5dad1f4aea163641918426aa6eef20d1"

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
