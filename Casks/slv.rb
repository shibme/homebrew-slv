cask "slv" do
  arch arm: "arm64", intel: "amd64"

  version "0.36.0"
  sha256 arm:   "3a0755e74b02b0141755cbcc44957cc3f0e82990312b502eb5626c98b7c3256a",
         intel: "381e40050129db089704eca9884af412a25f94c368f1f8d826796f91f9ae4c2a"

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
