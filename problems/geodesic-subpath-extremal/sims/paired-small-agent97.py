"""Extend the pinned A105 paired-endpoint code to new orders.
This is a conditional census, not an independent proof of the predecessor bounds.
Every OPEN, failure or timeout remains explicit. No generated file in the repo.
"""
import hashlib
import pathlib
import subprocess
import sys
import tempfile

src = pathlib.Path(__file__).with_name("geodesic-paired-endpoints-full-agent105.cpp")
raw = src.read_bytes()
assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest() == "fadfa0854720d498db4a4c9507d708b66ef4de20"
old = b"assert(n>=35&&n<=39&&D<=DMAX&&D>=4);"
new = b"assert(n>=11&&n<=39&&D<=DMAX&&D>=4);"
assert raw.count(old) == 1
lo, hi = map(int, sys.argv[1:3])
assert 11 <= lo <= hi <= 24
bad = []
with tempfile.TemporaryDirectory(prefix="geodesic97-") as tmp:
    cc = pathlib.Path(tmp)/"worker.cpp"
    exe = pathlib.Path(tmp)/"worker"
    cc.write_bytes(raw.replace(old,new))
    subprocess.run(["g++","-std=c++17","-O2","-fsanitize=undefined",
                    "-fno-sanitize-recover=all",str(cc),"-o",str(exe)],check=True)
    for n in range(lo,hi+1):
        for d in range(4 if n<=15 else 5 if n==16 else 6,n):
            try:
                r = subprocess.run([str(exe),str(n),str(d)],text=True,
                                   capture_output=True,timeout=60)
                print(r.stdout.strip(),flush=True)
                if r.returncode != 0:
                    bad.append((n,d,r.returncode))
                    print(r.stderr[-4000:],flush=True)
            except subprocess.TimeoutExpired:
                bad.append((n,d,"timeout"))
                print("TIMEOUT",n,d,flush=True)
print("UNRESOLVED",bad,flush=True)
sys.exit(bool(bad))
