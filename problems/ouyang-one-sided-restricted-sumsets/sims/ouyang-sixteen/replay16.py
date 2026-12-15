"""Replay the exact n=16 scalar and finite certificates."""
import subprocess,sys
from pathlib import Path
def run(args):return subprocess.check_output(args,text=True)
if sys.argv[1]=="scalar":
    configs=[("hist16",1009,23,26,16,24),("hist16-prefix",1009,27,27,16,24)]
    configs += [("hist16-prefix",p,23,27,m,m) for p,m in [(139,17),(109,18),(89,19),(83,20),(79,21)]]
    configs += [("hist16-prefix",73,23,27,22,23)]
    for exe,p,r0,r1,m0,m1 in configs:
        data=run(["./"+exe,*map(str,[p,p,r0,r1,m0,m1])])
        for l in data.splitlines():
            a=list(map(int,l.split(",")));assert a[11]==0,(p,l)
        print(data,flush=True)
    print("SCALAR PASS",flush=True)
else:
    p=int(sys.argv[1]);assert p>=71
    totals=[0]*7;surv=set()
    for w in range(6,16):
        proc=subprocess.run(["./runs16",str(p),str(w),"22"],text=True,stdout=subprocess.PIPE,stderr=subprocess.DEVNULL,check=True)
        for l in proc.stdout.splitlines():
            if l.startswith("SURV "):surv.add(l)
            if l.startswith("DONE "):
                a=[int(s.split("=")[1]) for s in l.split()[4:]]
                assert len(a)==7
                totals=[x+y for x,y in zip(totals,a)]
    cases=sum(int(l.split()[4]).bit_count() for l in surv)
    if p>=128:assert not surv
    Path("survivors.txt").write_text("\n".join(sorted(surv))+("\n" if surv else ""))
    if surv:
        with open("survivors.txt") as f,open("witness-receipt.txt","w") as out:
            subprocess.run(["./witness16"],stdin=f,stdout=out,check=True)
        lines=Path("witness-receipt.txt").read_text().splitlines()
        assert len(lines)==cases and all(l.startswith("CASE ") and l.endswith("found=0") for l in lines)
    print("FINITE PASS",p,*totals,len(surv),cases,flush=True)
