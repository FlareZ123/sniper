#!/usr/bin/env python3
"""Replay the eight-class golden-quartic census; compare every completed interval."""
import argparse, concurrent.futures, gzip, hashlib, pathlib, re, subprocess, tempfile
D=pathlib.Path(__file__).resolve().parent
p=argparse.ArgumentParser()
p.add_argument("--jobs",type=int,default=3)
p.add_argument("--cxx",default="g++")
a=p.parse_args()
assert a.jobs>0
with gzip.open(D/"golden-nd8-results-agent90.tsv.gz","rt") as f:
    assert f.readline().strip()=="lo\thi\tprefix\tmod1\tmod2\texact\tdisconnected"
    rows=[tuple(map(int,l.split())) for l in f if l.strip()]
assert len(rows)==103 and rows[0][0]==0 and rows[-1][1]==12346
assert all(x[1]==y[0] for x,y in zip(rows,rows[1:]))
assert tuple(sum(x[j] for x in rows) for j in range(2,7))==(27260657968,6663541199,149471,0,1229)
with tempfile.TemporaryDirectory(prefix="golden-nd8-") as tmp:
    tmp=pathlib.Path(tmp)
    exe=tmp/"nd8"; sk=tmp/"skeletons8.txt"
    subprocess.run([a.cxx,"-O3","-std=c++17",str(D/"golden-nd8-agent90.cpp"),"-o",str(exe)],check=True)
    with sk.open("wb") as f:
        subprocess.run([str(exe),"generate"],stdout=f,check=True)
    assert hashlib.sha256(sk.read_bytes()).hexdigest()=="48b8c623532463a6dca75d29756a751045125c3b1a3fb942f245c7f58f9d045c"
    def run(row):
        lo,hi,*counts=row
        s=subprocess.run([str(exe),"26",str(sk),str(lo),str(hi)],check=True,capture_output=True,text=True)
        assert "WITNESS" not in s.stdout
        m=re.search(r"^COMPLETE N=26 interval=(\d+):(\d+) prefix=(\d+) mod1=(\d+) mod2=(\d+) exact=(\d+) disconnected=(\d+)$",s.stdout,re.M)
        assert m and tuple(map(int,m.groups()))==row,(row,s.stdout)
        return lo,hi
    with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as pool:
        for lo,hi in pool.map(run,rows):
            print("PASS",lo,hi,flush=True)
print("COMPLETE PASS: all 12346 quotient types, 149471 exact survivors, zero witnesses")
