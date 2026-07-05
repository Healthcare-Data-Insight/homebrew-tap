# Generated with JReleaser 1.25.0 at 2026-07-05T19:02:36.937645-04:00

class Ediconvert < Formula
  desc "EDI Converter command line tool"
  homepage "https://datainsight.health/products/edi-convert/"
  url "https://datainsight.health/ediconvert-cli/ediconvert-2.15.1.zip"
  version "2.15.1"
  sha256 "7f5f057cd67f824215083f5bf6b4799dc3a7819dd991147c6b44e7d3d16379fd"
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
