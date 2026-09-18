# Generated with JReleaser 1.25.0 at 2026-09-18T11:18:22.934004-04:00

class Ediconvert < Formula
  desc "EDI Converter command line tool"
  homepage "https://datainsight.health/products/edi-convert/"
  url "https://datainsight.health/ediconvert-cli/ediconvert-2.15.5.zip"
  version "2.15.5"
  sha256 "d5ae2641ae4972ab972e2798cfa901a52a023b0311254a2ebceb089960fcfe96"
  license "LicenseRef-Proprietary"

  depends_on "openjdk@25"

  def install
    libexec.install Dir["*"]
    (bin/"ediconvert").write_env_script libexec/"bin/ediconvert",
      JAVA_HOME: "${JAVA_HOME:-#{Formula["openjdk@25"].opt_libexec}/openjdk.jdk/Contents/Home}"
  end

  test do
    output = shell_output("#{bin}/ediconvert -V")
    assert_match "2.15.5", output
  end
end
