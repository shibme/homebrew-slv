cask "slv" do
  arch arm: "arm64", intel: "amd64"

  version "0.32.0"
  sha256 arm:   "68388d7fd1fa9452a689041dddb3ae67af0b7c67999cc445770656663af84248",
         intel: "a3c695ad847c677f35d2a95d1eca244b67425aa0773682e7efe856b0bbabab8e"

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
