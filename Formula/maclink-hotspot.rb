class MaclinkHotspot < Formula
  desc "Direct macOS awdl0 and LAN proxy companion for MacLink Hotspot"
  homepage "https://satyamkumar.me/maclink-hotspot/"
  url "https://github.com/Satyamjha108/maclink-hotspot/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "22abc467ea00964bf83cfddf89257d90135f5584d2db51bdea1c73c05dc65eeb"

  depends_on :macos

  def install
    system ENV.cc, "-O3", "-pthread", "-Wall", "-Wextra", "mac_wifi_bridge.c", "-o", "mac_wifi_bridge"
    bin.install "mac_wifi_bridge"
    bin.install "wifi-bridge-wg"

    (bin/"wifi-bridge").write <<~SH
      #!/usr/bin/env bash
      set -euo pipefail
      PORT="${2:-8888}"
      case "${1:-status}" in
        run)
          exec "#{opt_bin}/mac_wifi_bridge" "$PORT"
          ;;
        status)
          echo "LAN IP:  $(ipconfig getifaddr en0 2>/dev/null || echo 'disconnected'):${PORT}"
          echo "AWDL v6: $(ifconfig awdl0 2>/dev/null | awk '/inet6 fe80/{print $2; exit}')"
          ;;
        ip)
          echo "$(ipconfig getifaddr en0 2>/dev/null || echo 'disconnected'):${PORT}"
          ;;
        usb)
          adb reverse "tcp:${PORT}" "tcp:${PORT}"
          echo "USB reverse tunnel ready: Phone 127.0.0.1:${PORT} -> Mac :${PORT}"
          ;;
        *)
          echo "Usage: wifi-bridge {run|status|ip|usb} [port]"
          exit 1
          ;;
      esac
    SH
    chmod 0755, bin/"wifi-bridge"

    pkgshare.install "setup_mac.sh", "awdl_start_redmi.sh", "awdl_stop_redmi.sh", "wg_start_redmi.sh", "wg_stop_redmi.sh", "macos-menubar"
  end

  def caveats
    <<~EOS
      Run the dual-stack proxy manually:
        wifi-bridge run 8888

      Check your Mac LAN IP & AWDL IPv6 address:
        wifi-bridge status

      Optional LaunchAgent installer & SwiftUI menu bar app live in:
        #{opt_pkgshare}/setup_mac.sh
        #{opt_pkgshare}/macos-menubar/build.sh

      Android APK, owl daemon, and RAM-only kernel module (SHA256SUMS.txt):
        https://github.com/Satyamjha108/maclink-hotspot/releases/tag/v1.3.0
    EOS
  end

  test do
    assert_match "LAN IP:", shell_output("#{bin}/wifi-bridge status")
    assert_predicate bin/"mac_wifi_bridge", :exist?
    assert_predicate bin/"wifi-bridge-wg", :exist?
  end
end
