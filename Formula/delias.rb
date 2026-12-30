# frozen_string_literal: true

# Written by formula.sh from the release; edits here are lost.
class Delias < Formula
  desc "Local-first memory for AI agents"
  homepage "https://github.com/Delias-Labs/Delias"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Delias-Labs/Delias/releases/download/v0.1.1/delias-aarch64-apple-darwin.tar.gz"
      sha256 "9d84c70c65c053fd557397aa093362b4d5b1f43055bd1c8edce86923b109be1b"
    end
    on_intel do
      url "https://github.com/Delias-Labs/Delias/releases/download/v0.1.1/delias-x86_64-apple-darwin.tar.gz"
      sha256 "227836052ed175db2317ff75883054c957b0a74fc5d8819c27b4f707bb86b486"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Delias-Labs/Delias/releases/download/v0.1.1/delias-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9d1c9e37426dc1192b44d2a20bdc98c7b86dc0188169c990c4c41528dbdb2442"
    end
    on_intel do
      url "https://github.com/Delias-Labs/Delias/releases/download/v0.1.1/delias-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a1166aaae77c8b09ab7e67034f29a78661e906200406a062b8ac2975fa1c69e5"
    end
  end

  def install
    bin.install "delias"
  end

  def caveats
    <<~EOS
      Connect Delias to your agents:
        delias install
      It also picks a model that writes the notes, which is then sent your
      conversations. To choose another: delias setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/delias --version")
  end
end
