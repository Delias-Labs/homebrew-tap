# frozen_string_literal: true

# Written by formula.sh from the release; edits here are lost.
class Delias < Formula
  desc "Local-first memory for AI agents"
  homepage "https://github.com/Delias-Labs/Delias"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Delias-Labs/Delias/releases/download/v0.1.3/delias-aarch64-apple-darwin.tar.gz"
      sha256 "e1d56939fbbcaa6bad00be257291eafa1537b7ac8ba7c38598d2bfed4286712d"
    end
    on_intel do
      url "https://github.com/Delias-Labs/Delias/releases/download/v0.1.3/delias-x86_64-apple-darwin.tar.gz"
      sha256 "68cfd002e4b517436e085f4fd231810be671b57851cc95b0bc805386b4cc560c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Delias-Labs/Delias/releases/download/v0.1.3/delias-aarch64-unknown-linux-musl.tar.gz"
      sha256 "996dcc105d2d4cd58d7a1f4d9d90dd53105e1e57789286a29f1cd76bdf998ffd"
    end
    on_intel do
      url "https://github.com/Delias-Labs/Delias/releases/download/v0.1.3/delias-x86_64-unknown-linux-musl.tar.gz"
      sha256 "20e996a8eaa050e4b3a51b2af9863307b7386e0447fc7c848e6e593afec2bad6"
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
