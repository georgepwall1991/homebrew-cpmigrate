class Cpmigrate < Formula
  desc "NuGet Central Package Management migration and dependency analysis tool for .NET teams"
  homepage "https://georgepwall1991.github.io/CPMigrate/"
  url "https://github.com/georgepwall1991/CPMigrate/releases/download/v3.57.2/CPMigrate.3.57.2.nupkg"
  sha256 "48d86bd028833e8dede13596e8e9330fbccef81699007f13746a43a5e5ed1bbe"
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
