cask "slv" do
  arch arm: "arm64", intel: "amd64"

  version "0.26.2"
  sha256 arm:   "527a87a3f9a4260508e721e571f8d8f1a7a7ec4851169064d620713d1ddd0c90",
         intel: "5acc5992cdf722b7725f2d5eeca1ac592fada9de265b3e94ea171806335e7e92"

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
