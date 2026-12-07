class Agentkernel < Formula
  desc "Run AI coding agents in secure, isolated microVMs"
  homepage "https://thrashr888.github.io/agentkernel/"
  version "0.21.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.6/agentkernel-darwin-arm64.tar.gz"
      sha256 "84b164180fd5ac404bab8606f9d3cb6d9cd76e49819a9de09c8bddbefe6f38ae"
    end
    on_intel do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.6/agentkernel-darwin-x64.tar.gz"
      sha256 "010e47926f5a09851f0d028ba24f820e9e178a62b44db2a8e407de9d5ce1cff0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.6/agentkernel-linux-arm64.tar.gz"
      sha256 "1ce9fdd99946715dfc530f859128746e568a19eeb4d024626ddcc58a54b1f29f"
    end
    on_intel do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.6/agentkernel-linux-x64.tar.gz"
      sha256 "9ec26eac228945826fc758a1c740b821718d9a1dee82cd953f08615461ec8818"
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
