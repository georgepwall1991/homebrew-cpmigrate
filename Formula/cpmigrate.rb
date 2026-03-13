class Cpmigrate < Formula
  desc "NuGet Central Package Management migration and dependency analysis tool for .NET teams"
  homepage "https://georgepwall1991.github.io/CPMigrate/"
  url "https://github.com/georgepwall1991/CPMigrate/releases/download/v3.3.2/CPMigrate.3.3.2.nupkg"
  sha256 "63d4fc084704875faced0ce79963af93d7a95ffb79cf865571f6575be67bac51"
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
    assert_match "CPMigrate", shell_output("#{bin}/cpmigrate --help")
  end
end
