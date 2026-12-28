cask "slv" do
  arch arm: "arm64", intel: "amd64"

  version "0.31.0"
  sha256 arm:   "2d94b4394214e635cfd60af9ff8182e13116e435d5e2166ff059a75ce1f26d20",
         intel: "cc2aeafbb86f58a7d6a862d45a7ab40268d321dae93b293037de60edf71e166d"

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
