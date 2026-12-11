class CodeForge < Formula
  desc "Forge by Antinomy: AI coding agent CLI for your terminal"
  homepage "https://antinomy.ai"
  version "v2.14.0"
  
  # Based on the architecture, set the URL
  if Hardware::CPU.intel?
    url "https://release-download.tailcall.workers.dev/download/v2.14.0/forge-x86_64-apple-darwin"
    sha256 "159bd81b583ee09075fbc0431ac37076180d9dc7a688355e19ced94ad112081d"
  elsif Hardware::CPU.arm?
    url "https://release-download.tailcall.workers.dev/download/v2.14.0/forge-aarch64-apple-darwin"
    sha256 "159bd81b583ee09075fbc0431ac37076180d9dc7a688355e19ced94ad112081d"
  end

  def install
    if Hardware::CPU.intel?
        executable_name = "forge-x86_64-apple-darwin"
    elsif Hardware::CPU.arm?
        executable_name = "forge-aarch64-apple-darwin"
    end
    bin.install executable_name => "forge"
  end
end
