# typed: false
# frozen_string_literal: true

class Picket < Formula
  desc "Native AOT secrets scanner with Gitleaks-compatible and Picket-native modes"
  homepage "https://github.com/willibrandon/picket"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/willibrandon/picket/releases/download/v0.3.0/picket-v0.3.0-osx-arm64.tar.gz"
      sha256 "e8803fc615804bd1ca98df79d2cd5d61e7c8ff7896d92c18639929c8eb22bdcd"
    end
    on_intel do
      url "https://github.com/willibrandon/picket/releases/download/v0.3.0/picket-v0.3.0-osx-x64.tar.gz"
      sha256 "c74ef34dacd50fe2fc6caaedc8d731fcd9df478604e7f6bf57d38717e413c2f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/willibrandon/picket/releases/download/v0.3.0/picket-v0.3.0-linux-arm64.tar.gz"
      sha256 "96b63166e40ff2bbc41a9fba53ab56caf9c00366ec20a0f19def27e82bb2746c"
    end
    on_intel do
      url "https://github.com/willibrandon/picket/releases/download/v0.3.0/picket-v0.3.0-linux-x64.tar.gz"
      sha256 "77e3a7d67365259142cd621a2bc827d8ab86d6f4c4eb986192d6afdf15534a96"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"picket"
    bin.write_exec_script libexec/"picket-tui"
  end

  test do
    system "#{bin}/picket", "version"
    system "#{bin}/picket-tui", "--help"
  end
end