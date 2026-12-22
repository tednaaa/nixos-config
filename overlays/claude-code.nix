final: prev: {
  claude-code = prev.claude-code.override {
    manifest = {
      version = "2.1.355";
      platforms.linux-x64 = {
        binary = "claude.zst";
        checksum = "e0e4c62c5d9c9ae6b8c66104ab3dedca89d8b702fddd21a219a44e4a57a18426";
      };
    };
  };
}
