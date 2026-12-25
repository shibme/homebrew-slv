cask "slv" do
  arch arm: "arm64", intel: "amd64"

  version "0.27.0"
  sha256 arm:   "7b150b1aca660d347f2fc8d563fc281d3ada07a4d5a0bcb0793fbc79c026f797",
         intel: "be91e3aaa7053151d99b334c75d1c74ca26131bf9d733c39d933937d471f86eb"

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
