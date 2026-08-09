class Cpmigrate < Formula
  desc "NuGet Central Package Management migration and dependency analysis tool for .NET teams"
  homepage "https://georgepwall1991.github.io/CPMigrate/"
  url "https://github.com/georgepwall1991/CPMigrate/releases/download/v3.57.3/CPMigrate.3.57.3.nupkg"
  sha256 "e14055a2e717402a22fdf09d6fbb2b63e29ad939871bf7ea38e1286c9dd22d7f"
  license "MIT"

  def install
    nupkg = Dir["*.nupkg"].fetch(0)
    mkdir "pkg"
    system "unzip", "-q", nupkg, "-d", "pkg"
    libexec.install Dir["pkg/tools/net10.0/any/*"]
    (bin/"cpmigrate").write <<~EOS
      #!/bin/bash
      exec "dotnet" "#{libexec}/CPMigrate.dll" "$@"
    EOS
    chmod 0755, bin/"cpmigrate"
  end

  test do
    # CommandLineParser writes version/help text to stderr. Capture both streams so the formula's
    # own test checks the installed tool instead of comparing an empty stdout string.
    output = shell_output("#{bin}/cpmigrate --version 2>&1")
    assert_match(/\ACPMigrate 3\.57\.3(?:\+\S+)?\s*\z/, output)
  end
end
