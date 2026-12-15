"""Exact dense n=15 replay. Expected table records the completed shape phase."""
import csv, subprocess, sys
from pathlib import Path
p=int(sys.argv[1])
rows={int(r[0]):list(map(int,r[1:])) for r in list(csv.reader(open("expected-runs24-dense.csv")))[1:]}
assert p in rows
def run(args):
    return subprocess.check_output(args,text=True)
def scalar(args, capped=False):
    data=run(args)
    for line in data.splitlines():
        a=list(map(int,line.split(",")))
        assert len(a)==13
        if a[11]:
            assert not capped
            assert a[1]==21 and a[2] in (15,16,17)
            assert a[12]>=(13 if a[2]==17 else 12),a
    return data
print(scalar(["./histthreshold24cap",str(p),str(p),"21","23","15","26"]),flush=True)
if p<79:
    print(scalar(["./histthreshold24cap",str(p),str(p),"14","23","15","26","7"],True),flush=True)
counts=[0]*7
surv=set()
for cap,ws in [(20,range(8 if p<79 else 6,15)),(21,range(12,15))]:
    for w in ws:
        proc=subprocess.run(["./runs24-dense",str(p),str(w),str(cap)],text=True,stdout=subprocess.PIPE,stderr=subprocess.DEVNULL,check=True)
        for l in proc.stdout.splitlines():
            if l.startswith("SURV "):surv.add(l)
            if l.startswith("DONE "):
                a=[int(s.split("=")[1]) for s in l.split()[4:]]
                assert len(a)==7
                counts=[x+y for x,y in zip(counts,a)]
cases=sum(int(l.split()[4]).bit_count() for l in surv)
assert counts+[len(surv),cases]==rows[p],(p,counts,len(surv),cases,rows[p])
Path("survivors.txt").write_text("\n".join(sorted(surv))+("\n" if surv else ""))
# Run each shape once; the program tests every bit of its surviving size mask.
with open("survivors.txt") as f,open("witness-receipt.txt","w") as out:
    subprocess.run(["./witness24-bit"],stdin=f,stdout=out,check=True)
lines=Path("witness-receipt.txt").read_text().splitlines()
assert len(lines)==cases and all(l.startswith("CASE ") and l.endswith("found=0") for l in lines)
print("DENSE PASS",p,*counts,len(surv),cases,flush=True)
