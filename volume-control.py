import re
import subprocess

UPDATE = re.compile(r"GESTURE_SWIPE_UPDATE.*?/ ?(-?\d+\.\d+)")

out = subprocess.check_output(["amixer", "sget", "Master"], text=True)
volume = float(re.search(r"(\d+)%", out).group(1))

proc = subprocess.Popen(["libinput", "debug-events"], stdout=subprocess.PIPE, text=True, bufsize=1)
for line in proc.stdout:
    if m := UPDATE.search(line):
        volume = max(0.0, min(volume - float(m.group(1)) / 5, 100.0))
        subprocess.run(["amixer", "-q", "sset", "Master", f"{volume:.0f}%"], check=False)
