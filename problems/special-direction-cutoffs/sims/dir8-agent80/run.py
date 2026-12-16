#!/usr/bin/env python3
"""Exhaustive reproduction of the T8 bracket. Run with assertions enabled."""
from fractions import Fraction
from pathlib import Path
import tempfile,subprocess,os
from collections import Counter
here=Path(__file__).resolve().parent
os.environ.setdefault("OMP_NUM_THREADS","4")
u=Fraction(355,113)**2/8
gamma=1-u/2+u*u/24-u**3/720
assert gamma>0
for p,d in [(127,6),(82,5),(46,4),(21,3)]:
    assert p*gamma**2>(d-1)**2
# Direct independent point and line check of the lower-bound witness.
p=31;n=15;D=[31,0,1,2,3,4,6,7]
A=[1,30,23,30,5,30,12,25];E=[15,15,0,15,15,15,15,15]
def ell(t,x,y):return y if t==p else (x+t*y)%p
S=[]
for x in range(p):
    for y in range(p):
        z=sum((a*pow(ell(t,x,y),5,p)+e)%p for t,a,e in zip(D,A,E))
        assert z in (7*n,7*n+p)
        if z==7*n+p:S.append((x,y))
assert len(S)==p*n
special=[]
for t in range(p+1):
    h=Counter(ell(t,x,y) for x,y in S)
    if any(h[i]!=n for i in range(p)):special.append(t)
assert set(special)==set(D)
print("PASS p31 witness",len(S),special,flush=True)
with tempfile.TemporaryDirectory() as tmp:
    tmp=Path(tmp)
    for name in ["scan","prof","join","anchor","fifthprof","fifthjoin"]:
        subprocess.run(["g++","-O3","-std=c++17","-fopenmp",str(here/(name+".cpp")),"-o",str(tmp/name)],check=True)
    def call(name,*args):
        s=subprocess.check_output([str(tmp/name),*map(str,args)],text=True)
        print(s,end="",flush=True);return s
    def scan(p,d):
        s=call("scan",p,d)
        v=list(map(int,s.split("mins ")[1].strip().rstrip(",").split(",")))
        assert len(v)==p//2
        return [0]+v
    large=[41,43,47,53,59,61,67,71,73,79,83,89,97,101,103,107,109,113]
    keep={41:list(range(11,21)),43:list(range(15,22)),47:[21,22,23],53:[23,24,25,26]}
    minima={}
    for p in large:
        v=scan(p,6);ns=[n for n in range(1,p//2+1) if 8*v[n]<=n*(p-n)]
        assert ns==keep.get(p,[]),(p,ns)
        minima[p]=v
        for d in [4,5]:
            if p*gamma**2<=(d-1)**2:
                w=scan(p,d)
                assert all(8*w[n]>n*(p-n) for n in range(1,p//2+1))
    for p in [53,47,43,41]:
        ns=keep[p];fn=tmp/("prof"+str(p)+".txt")
        args=[]
        for n in ns:args.extend([n,60 if p==41 else n*(p-n)-7*minima[p][n]])
        with fn.open("w") as f:subprocess.run([str(tmp/"prof"),str(p),*map(str,args)],stdout=f,check=True)
        out=call("join",p,fn,*reversed(ns))
        assert out.count("NO n=")==len(ns) and "WITNESS" not in out
    # p41 variance gap and all cases with >=3 exceptional profiles.
    out=call("anchor",*reversed(keep[41]))
    assert out.count("NO anchor n=")==len(keep[41]) and "WITNESS" not in out
    v=scan(37,5);w=scan(37,4)
    assert min(v[1:])==42 and min(w[1:])==54
    for d,expected in [(1,114),(2,84),(3,68)]:
        assert min(scan(37,d)[1:])==expected
    assert [n for n in range(1,19) if 8*v[n]<=n*(37-n)]==[16,17,18]
    s=call("fifthprof",37,16,18,42)
    assert set(s.splitlines())=={f"{n} 1 21 0 26 {n} 42" for n in [16,17,18]}
    assert "NO degree5 p37" in call("fifthjoin")
print("PASS T8 is 31 or 37; p37 remaining all sextic.")
