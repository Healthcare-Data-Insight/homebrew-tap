# Generated with JReleaser 1.25.0 at 2026-12-18T12:01:36.526893-05:00

class Ediconvert < Formula
  desc "EDI Converter command line tool"
  homepage "https://datainsight.health/products/edi-convert/"
  url "https://datainsight.health/ediconvert-cli/ediconvert-2.16.1-brew.zip"
  version "2.16.1"
  sha256 "2d0b5299c08af899680204aa04046987f48f9d837fc9d4b97c7a6387d37288a1"
  license "LicenseRef-Proprietary"

  depends_on "openjdk@25"

  def install
    libexec.install Dir["*"]
    (bin/"ediconvert").write_env_script libexec/"bin/ediconvert",
      JAVA_HOME: "${JAVA_HOME:-#{Formula["openjdk@25"].opt_libexec}/openjdk.jdk/Contents/Home}"
  end

  test do
    output = shell_output("#{bin}/ediconvert -V")
    assert_match "2.16.1", output
  end
end
