cask "slv" do
  arch arm: "arm64", intel: "amd64"

  version "0.33.0"
  sha256 arm:   "bec0aab6f2938615c79dee29a4caa959eb0a5c2bce69657476b271595f968f4a",
         intel: "c3e6d852a512dc23a92d69543156abc796891c1399b1f5c34e40fb4fe858f9ae"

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
