cask "slv" do
  arch arm: "arm64", intel: "amd64"

  version "0.35.0"
  sha256 arm:   "d89b065ae8aa181d5d04059b4698f4238d05cf60aff317ec5e3b353a5ae13ab3",
         intel: "906c314530236048688838bac968027288c27553110f9b6f682ac41560a013c0"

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
