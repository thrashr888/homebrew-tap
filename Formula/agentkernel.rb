class Agentkernel < Formula
  desc "Run AI coding agents in secure, isolated microVMs"
  homepage "https://thrashr888.github.io/agentkernel/"
  version "0.21.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.7/agentkernel-darwin-arm64.tar.gz"
      sha256 "dcebf78d0da317898ad2204651d0ef72c807d5277795a6bb232b6a9a53dee8a6"
    end
    on_intel do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.7/agentkernel-darwin-x64.tar.gz"
      sha256 "48b93d78f09e452f03df7711ee90723ccbb72aea0db9671fc55c9395e0bcace9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.7/agentkernel-linux-arm64.tar.gz"
      sha256 "0caed75140ca2d7e9bf1961023bb2c4c65eaa9fcddeb93aa831bb3c4f8ec8dee"
    end
    on_intel do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.7/agentkernel-linux-x64.tar.gz"
      sha256 "4d150d275f12f93c850738c1f1bd2c3a8cf1279175d503ca2638df90c4c1cc9e"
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
