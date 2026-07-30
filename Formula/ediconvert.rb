# Generated with JReleaser 1.25.0 at 2026-07-30T10:39:03.456915+01:00

class Ediconvert < Formula
  desc "EDI Converter command line tool"
  homepage "https://datainsight.health/products/edi-convert/"
  url "https://datainsight.health/ediconvert-cli/ediconvert-2.15.2.zip"
  version "2.15.2"
  sha256 "7ae0ebf322439bf53a34f60809b0c313f2ec501dff581778c4f6367aece9c3bc"
  license "LicenseRef-Proprietary"

  depends_on "openjdk@25"

  def install
    libexec.install Dir["*"]
    (bin/"ediconvert").write_env_script libexec/"bin/ediconvert",
      JAVA_HOME: "${JAVA_HOME:-#{Formula["openjdk@25"].opt_libexec}/openjdk.jdk/Contents/Home}"
  end

  test do
    output = shell_output("#{bin}/ediconvert -V")
    assert_match "2.15.2", output
  end
end
