import re
import subprocess

UPDATE = re.compile(r"GESTURE_SWIPE_UPDATE.*?(\S*)/ ?(\S*)")

out = subprocess.check_output(["amixer", "sget", "Master"], text=True)
volume = float(re.search(r"(\d+)%", out).group(1))

proc = subprocess.Popen(["libinput", "debug-events"], stdout=subprocess.PIPE, text=True, bufsize=1)
for line in proc.stdout:
    if match := UPDATE.search(line):
        horizontal = float(match.group(1))
        vertical = float(match.group(2))
        if abs(horizontal) > abs(vertical): continue
        volume = max(0.0, min(volume - vertical / 5, 100.0))
        subprocess.run(["amixer", "-q", "sset", "Master", f"{volume:.0f}%"], check=False)
    # elif "GESTURE_HOLD_BEGIN" in line and line.endswith("3\n"):
    #     subprocess.run(["playerctl", "play-pause", "-s"])
