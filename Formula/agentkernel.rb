class Agentkernel < Formula
  desc "Run AI coding agents in secure, isolated microVMs"
  homepage "https://thrashr888.github.io/agentkernel/"
  version "0.21.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.10/agentkernel-darwin-arm64.tar.gz"
      sha256 "425da9543dce3cc7d3c85d69e29eb8ecb5e71062244870965a2bbeba617d982c"
    end
    on_intel do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.10/agentkernel-darwin-x64.tar.gz"
      sha256 "cb25eef58732999d4fb093a543d850c94cdf24d9b847480d856366d901594fec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.10/agentkernel-linux-arm64.tar.gz"
      sha256 "2758d75011e6678da4f53b55768edf41281fe99a1d0390eb950f8c89baa13388"
    end
    on_intel do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.10/agentkernel-linux-x64.tar.gz"
      sha256 "71488998810ac2f1955ad26f355a36993d7ac65be48b41769369ceafdb9268ea"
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
