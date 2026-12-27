cask "slv" do
  arch arm: "arm64", intel: "amd64"

  version "0.29.0"
  sha256 arm:   "97423afabde7cc9cd4d33c4a4057e3d38b3a67236596220c4d36159a0e40b045",
         intel: "a84f22b4e202e3acbb4dda478ea54cb18e2b6ceb4096f8adbd8088e770a477a2"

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
