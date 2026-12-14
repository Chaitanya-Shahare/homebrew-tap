cask "yt-grab" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/Chaitanya-Shahare/yt-grab/releases/download/v#{version}/YT-Grab-#{version}.zip"
  name "YT Grab"
  desc "Audio plug-in that turns a YouTube link into an MP3 inside your DAW"
  homepage "https://github.com/Chaitanya-Shahare/yt-grab"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "ffmpeg"
  depends_on formula: "yt-dlp"
  depends_on macos: ">= :big_sur"

  audio_unit_plugin "YT Grab.component"
  vst3_plugin "YT Grab.vst3"

  # The plug-in is ad-hoc signed, not notarized. Clear the download quarantine
  # before it is moved into place, otherwise DAWs refuse to load it.
  preflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", staged_path.to_s]
  end

  # Make macOS re-read its Audio Unit list so hosts see the new version.
  postflight do
    system_command "/usr/bin/killall",
                   args:         ["-9", "AudioComponentRegistrar"],
                   must_succeed: false,
                   print_stderr: false
  end

  caveats <<~EOS
    In Ableton Live, open Settings > Plug-Ins, turn on
    "Use VST3 Plug-In System Folders" (or "Use Audio Units v2"),
    then click Rescan. YT Grab appears under Plug-Ins > YTGrab.

    Downloads are saved to ~/Music/YT Grab.
    If downloads fail with HTTP 403, run: brew upgrade yt-dlp
  EOS
end
