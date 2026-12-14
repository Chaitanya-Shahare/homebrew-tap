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
  depends_on :macos

  audio_unit_plugin "YT Grab.component"
  vst3_plugin "YT Grab.vst3"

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

    If your DAW refuses to load the plug-in, run:
      xattr -dr com.apple.quarantine ~/Library/Audio/Plug-Ins/VST3/"YT Grab.vst3" ~/Library/Audio/Plug-Ins/Components/"YT Grab.component"
  EOS
end
