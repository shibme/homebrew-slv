cask "slv" do
  arch arm: "arm64", intel: "amd64"

  version "0.27.1"
  sha256 arm:   "d2ae5383c541715e2ccd954ae30c247328c19651486716a77051ef28cf33067f",
         intel: "fb1b71abeb130625f4a54483b1d40faf33e107866439eb137cfb9f976859c792"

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
