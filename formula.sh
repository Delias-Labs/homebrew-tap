#!/bin/sh
# Prints the formula for a published version of Delias: sh formula.sh 0.1.1
set -eu
version=$1
url="https://github.com/Delias-Labs/Delias/releases/download/v$version"

# The address and the sum of one target's file, in the formula's words.
file() {
  sum=$(curl -fsSL "$url/delias-$1.tar.gz.sha256" | cut -d' ' -f1)
  [ ${#sum} = 64 ] || { echo "no sha256 for $1" >&2; exit 1; }
  printf '      url "%s/delias-%s.tar.gz"\n      sha256 "%s"' "$url" "$1" "$sum"
}
mac_arm=$(file aarch64-apple-darwin)
mac_intel=$(file x86_64-apple-darwin)
linux_arm=$(file aarch64-unknown-linux-musl)
linux_intel=$(file x86_64-unknown-linux-musl)

cat <<RUBY
# frozen_string_literal: true

# Written by formula.sh from the release; edits here are lost.
class Delias < Formula
  desc "Local-first memory for AI agents"
  homepage "https://github.com/Delias-Labs/Delias"
  version "$version"
  license "Apache-2.0"

  on_macos do
    on_arm do
$mac_arm
    end
    on_intel do
$mac_intel
    end
  end

  on_linux do
    on_arm do
$linux_arm
    end
    on_intel do
$linux_intel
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
      conversations. To use none: delias install --model none
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/delias --version")
  end
end
RUBY
