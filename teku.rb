class Teku < Formula
  desc "Teku Ethereum 2 beacon chain client"
  homepage "https://github.com/Consensys-Incorporated/teku"
  url "https://github.com/Consensys-Incorporated/teku/releases/download/26.12.0/teku-26.12.0.zip"
  # update with: ./updateTeku.sh <new-version>
  sha256 "5cb17f05e028d8413fe6deb34c890b8b1456a9fc52190d856008020b562d1b55"

  depends_on "openjdk"

  def install
    cp_r ".", "#{prefix}/dist"
    bin.install_symlink "#{prefix}/dist/bin/teku"

    (buildpath/"teku.yaml").write <<~EOS
      # Default Homebrew Teku config
      network: "mainnet"
      data-path: "#{etc}/teku.yaml"
    EOS
    etc.install "teku.yaml"
  end

  def post_install
    # Make sure the var/teku directory exists
    (var/"teku").mkpath
  end

  service do
    run [opt_bin/"teku", "--config-file=#{etc}/teku.yaml"]
    keep_alive true
    working_dir var/"teku"
  end

  test do
    system "#{bin}/teku" "--version"
  end
end
