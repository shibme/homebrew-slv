cask "slv" do
  arch arm: "arm64", intel: "amd64"

  version "0.31.2"
  sha256 arm:   "c07faa410d8e34439ac71e354b2d4febda830b43680db736a177ebcbc59901f5",
         intel: "96d5e299bff821043677c753fb74a04cf8a2d1a6627232bff74b3b71e2fedb8e"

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
