class Cpmigrate < Formula
  desc "NuGet Central Package Management migration and dependency analysis tool for .NET teams"
  homepage "https://georgepwall1991.github.io/CPMigrate/"
  url "https://github.com/georgepwall1991/CPMigrate/releases/download/v3.3.2/CPMigrate.3.3.2.nupkg"
  sha256 "310dbe1b1e8df2c3eecd351b6c0d323be443cd5d965eb2064259b015467f879d"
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
