class Agentkernel < Formula
  desc "Run AI coding agents in secure, isolated microVMs"
  homepage "https://thrashr888.github.io/agentkernel/"
  version "0.21.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.5/agentkernel-darwin-arm64.tar.gz"
      sha256 "7e4f4cef586c84bfea046280d56d6708597bb67bca74bc67b683886897dc8b5c"
    end
    on_intel do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.5/agentkernel-darwin-x64.tar.gz"
      sha256 "1297a18128246d2b25551bd8aa2b10c9b065254f2f6db630a7f7239d8d7c817c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.5/agentkernel-linux-arm64.tar.gz"
      sha256 "f086a5ef853139d0b7af04759fe3ac9e970183dabbb268d79767919d58ae9573"
    end
    on_intel do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.5/agentkernel-linux-x64.tar.gz"
      sha256 "4e75c0345d05c475b76334c37546f9b0494707fb6c542611888c8568ab081cdf"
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
