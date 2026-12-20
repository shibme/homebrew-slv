cask "slv" do
  arch arm: "arm64", intel: "amd64"

  version "0.26.3"
  sha256 arm:   "8fcfd35f157bdd7ddee4d2abfedd13d499ce03e2c3ed35fc5baca5464a485b6c",
         intel: "632028f5cbad18e9c8005d006643d07b4b002f195156415b9ee1aa5a183e4720"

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
