class Agentkernel < Formula
  desc "Run AI coding agents in secure, isolated microVMs"
  homepage "https://thrashr888.github.io/agentkernel/"
  version "0.21.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.8/agentkernel-darwin-arm64.tar.gz"
      sha256 "7c87d4ef438f6abe8a43ad36faa202d473519be282160d6add1cd84d98fe9ef5"
    end
    on_intel do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.8/agentkernel-darwin-x64.tar.gz"
      sha256 "8ea3ae54f6b04e80fabbe4a835b5abb5f66df5510b07e5b8a3c905f72d271e40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.8/agentkernel-linux-arm64.tar.gz"
      sha256 "f7bb4151cbbb98f20d27a1c4448ddd308e2ca77a979fbc21644e6f028340a14e"
    end
    on_intel do
      url "https://github.com/thrashr888/agentkernel/releases/download/v0.21.8/agentkernel-linux-x64.tar.gz"
      sha256 "ee95b2996dad87fadc7eedb615f763843b9c615d4ba713af56c5fae39ed3ecfc"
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
