"""Compile the pinned exact solver and independently evaluate a slice of White replies."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import subprocess, sys, tempfile
p = int(sys.argv[1])
seconds = int(sys.argv[2])
ys = list(map(int, sys.argv[3:]))
assert p in (7,11,13,17,19,23,29,31)
assert 1 <= seconds <= 840
assert 1 <= len(ys) <= 4 and len(set(ys)) == len(ys)
assert all(y == 2 or 6 <= y < p for y in ys)
with tempfile.TemporaryDirectory() as td:
    exe = str(Path(td) / "gordon")
    subprocess.run(["g++", "-O3", "-march=native", "-std=c++17",
                    str(Path(__file__).with_name("gordon-agent36.cpp")), "-o", exe], check=True)
    def solve(y):
        r = subprocess.run([exe,str(p),"24",str(seconds),"3",str(y),"10"],
                           stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        return y,r.returncode,r.stdout
    with ThreadPoolExecutor(max_workers=len(ys)) as pool:
        out = list(pool.map(solve,ys))
    for y, code, log in out:
        print("BEGIN WHITE REPLY",y,"status",code,flush=True)
        print(log,flush=True)
    print("Exact black wins:", [y for y,code,_ in out if code==0])
    print("Exact black losses:", [y for y,code,_ in out if code==3])
    print("Unknown:", [y for y,code,_ in out if code not in (0,3)])
    # Nonzero indicates at least one branch is not certified as a Black win.
    sys.exit(0 if all(code==0 for _,code,_ in out) else 1)
