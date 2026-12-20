cask "slv" do
  arch arm: "arm64", intel: "amd64"

  version "0.26.0"
  sha256 arm:   "0b9dee6047fbf5a8bed7e4ab21770532b10a852cdae2364dbf49275e9c3bb1cd",
         intel: "7137673b80ba37f0df531a7f59fbabb4267d00ebab36dfd4bf90cef8ad4ee258"

  url "https://github.com/shibme/slv/releases/download/v#{version}/slv_darwin_#{arch}.zip"
  name "SLV"
  desc "Securely store, share, and access secrets alongside your codebase"
  homepage "https://slv.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "slv"
  generate_completions_from_executable(bin/"slv", shell_parameter_format: :cobra)

  preflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "slv"], chdir: "."
    end
  end
end
