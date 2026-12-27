class Agentkernel < Formula
  desc "Run AI coding agents in secure, isolated microVMs"
  homepage "https://thrashr888.github.io/agentkernel/"
  version "0.21.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.9/agentkernel-darwin-arm64.tar.gz"
      sha256 "1bbc8c6b39420cc5007ec7df279167d2c41a36682c7d49b4f2469f9315209690"
    end
    on_intel do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.9/agentkernel-darwin-x64.tar.gz"
      sha256 "a9682048c64d1f5b12fb83f3e6e5830078e053cf2a71fd07c82abedc9544984d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.9/agentkernel-linux-arm64.tar.gz"
      sha256 "40f5b65dcb4e3a362a7f42952f2492e5b04338f53afecd35c90bc01789eacbc1"
    end
    on_intel do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.9/agentkernel-linux-x64.tar.gz"
      sha256 "11a32faece51f6736e7f4ce8429894c094d5445abd63e219be8930a4b0471e54"
    end
  end

  def install
    bin.install "agentkernel"
  end

  service do
    run [opt_bin/"agentkernel", "serve", "--host", "127.0.0.1", "--port", "18888"]
    environment_variables PATH: "#{HOMEBREW_PREFIX}/bin:#{HOMEBREW_PREFIX}/sbin:/usr/local/bin:/usr/local/sbin:/Applications/Docker.app/Contents/Resources/bin:/usr/bin:/bin:/usr/sbin:/sbin"
    keep_alive true
    log_path var/"log/agentkernel.log"
    error_log_path var/"log/agentkernel.error.log"
    working_dir HOMEBREW_PREFIX
  end

  test do
    assert_match "agentkernel", shell_output("#{bin}/agentkernel --version")
  end
end
