cask "yt-grab" do
  version "1.0.0"
  sha256 "e266cd2f140f67955a335c53db974f3335cc1055c10cc58b71915e67d781a274"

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
  depends_on :macos

  audio_unit_plugin "YT Grab.component"
  vst3_plugin "YT Grab.vst3"

  # The plug-in is ad-hoc signed, not notarized, so Gatekeeper rejects it while
  # it carries the download quarantine flag. Clear it before it is moved into place.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  # Make macOS re-read its Audio Unit list so hosts see the new version.
  postflight_steps do
    terminate_process "AudioComponentRegistrar"
  end

  caveats <<~EOS
    In Ableton Live, open Settings > Plug-Ins, turn on
    "Use VST3 Plug-In System Folders" (or "Use Audio Units v2"),
    then click Rescan. YT Grab appears under Plug-Ins > YTGrab.

    Downloads are saved to ~/Music/YT Grab.
    If downloads fail with HTTP 403, run: brew upgrade yt-dlp
  EOS
end
