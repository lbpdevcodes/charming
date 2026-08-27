# frozen_string_literal: true

require "tmpdir"

RSpec.describe Charming::Audio::System do
  describe "#which?" do
    it "finds Windows executables through their extension" do
      Dir.mktmpdir do |dir|
        exe = File.join(dir, "ffplay.exe")
        File.write(exe, "")
        File.chmod(0o755, exe)

        system = described_class.new(host_os: "x64-mingw-ucrt", path: dir)
        expect(system.which?("ffplay")).to be(true)
      end
    end

    it "does not apply Windows extensions on POSIX platforms" do
      Dir.mktmpdir do |dir|
        exe = File.join(dir, "ffplay.exe")
        File.write(exe, "")
        File.chmod(0o755, exe)

        system = described_class.new(host_os: "linux-gnu", path: dir)
        expect(system.which?("ffplay")).to be(false)
      end
    end
  end
end
