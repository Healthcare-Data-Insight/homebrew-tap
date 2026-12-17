# Generated with JReleaser 1.25.0 at 2026-12-17T14:14:14.226587-05:00

class Ediconvert < Formula
  desc "EDI Converter command line tool"
  homepage "https://datainsight.health/products/edi-convert/"
  url "https://datainsight.health/ediconvert-cli/ediconvert-2.16.1.zip"
  version "2.16.1"
  sha256 "86877228f63d8c0a6c1d99931a4dab8bbb039bb1f557b776ca4a8dcc03edeb54"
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
