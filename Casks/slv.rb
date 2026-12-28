cask "slv" do
  arch arm: "arm64", intel: "amd64"

  version "0.31.1"
  sha256 arm:   "45d9ec73cfb812a7e6abc7dcaac561124195f79001bc26d27fecc19e2290873e",
         intel: "23aeaf3614c09183b788bc278d674dd9cb994ec2ecfca3cd3f262b91c8bd850e"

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
