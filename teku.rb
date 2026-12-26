class Teku < Formula
  desc "Teku Ethereum 2 beacon chain client"
  homepage "https://github.com/Consensys-Incorporated/teku"
  url "https://github.com/Consensys-Incorporated/teku/releases/download/26.12.1/teku-26.12.1.zip"
  # update with: ./updateTeku.sh <new-version>
  sha256 "197865d907b6a160d6f789bc2569ede9101c6897ad8515e8827f68cf486c8bd9"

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
