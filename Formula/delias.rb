# frozen_string_literal: true

# Written by formula.sh from the release; edits here are lost.
class Delias < Formula
  desc "Local-first memory for AI agents"
  homepage "https://github.com/Delias-Labs/Delias"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Delias-Labs/Delias/releases/download/v0.1.2/delias-aarch64-apple-darwin.tar.gz"
      sha256 "0f8e812503c18e0cc935247f1b320ba1d29fbc58a9c0ac1220ab596ed339c70a"
    end
    on_intel do
      url "https://github.com/Delias-Labs/Delias/releases/download/v0.1.2/delias-x86_64-apple-darwin.tar.gz"
      sha256 "7e927b5ba64d8430f99360e82a9573a9869f14c88276372bc7f262377c8e26d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Delias-Labs/Delias/releases/download/v0.1.2/delias-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0ef067ff6f628df1ed424e73375c1e9ec4c657c09a485a7fddb1ff6810a5c687"
    end
    on_intel do
      url "https://github.com/Delias-Labs/Delias/releases/download/v0.1.2/delias-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d40c6d3a99f957226dd9b7889970ba0039fd39f2783dafae6f1b02d9d5f0f82c"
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
