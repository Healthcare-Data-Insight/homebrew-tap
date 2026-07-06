# Generated with JReleaser 1.25.0 at 2026-07-06T11:34:42.303891-04:00

class Ediconvert < Formula
  desc "EDI Converter command line tool"
  homepage "https://datainsight.health/products/edi-convert/"
  url "https://datainsight.health/ediconvert-cli/ediconvert-2.15.1.zip"
  version "2.15.1"
  sha256 "d435ef791c39db18967ef5920f0a7d494d6bb138e33054ce80e47a0c0cd42f7e"
  license "LicenseRef-Proprietary"

  depends_on "openjdk@25"

  def install
    libexec.install Dir["*"]
    (bin/"ediconvert").write_env_script libexec/"bin/ediconvert",
      JAVA_HOME: "${JAVA_HOME:-#{Formula["openjdk@25"].opt_libexec}/openjdk.jdk/Contents/Home}"
  end

  test do
    output = shell_output("#{bin}/ediconvert -V")
    assert_match "2.15.1", output
  end
end
