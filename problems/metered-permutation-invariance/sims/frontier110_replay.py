"""Recompute the signed integer certificates in frontier110.tsv from source."""
import math
import hashlib
from pathlib import Path
import subprocess
import sys
import os

def run(binary,job):
    n,t,L,K,A = job
    sign=1 if t==10 else -1
    assert t in (10,11) and 0<A<10000*n and n>L+t
    cmd = [binary,*map(str,(n,t,L,K,sign,A,10000,90))]
    return subprocess.check_output(cmd,env=dict(os.environ,OMP_NUM_THREADS=os.environ.get("OMP_NUM_THREADS","4")))

def row(job,raw):
    n,t,L,K,A = job
    info,*steps=raw.decode().splitlines()
    fields=dict(item.split("=") for item in info.split())
    def census(p):
        return sum(math.comb(L,j)*math.comb(p,j)*math.perm(j,min(j,K)) for j in range(min(p,L)+1))
    full,total=census(t),sum(census(p) for p in range(t+1))
    assert int(fields["full"])==full and int(fields["total"])==total
    H=len(steps)-1
    early=[]
    for h,line in enumerate(steps):
        j,mn,mx,e=map(int,line.split())
        assert j==h and -10**9<=mn<=e<=mx<=10**9
        if h>=23 and h<H:
            assert e>0
            early.append(e)
    assert mn>0
    return (*job,full,total,H,mn,min(early,default=0),hashlib.sha256(raw).hexdigest())

if __name__=="__main__":
    assert __debug__
    table=Path(__file__).resolve().parents[1]/'im-results/frontier110.tsv'
    seen={}
    for line in table.read_text().splitlines()[1:]:
        data=line.split()
        job=tuple(map(int,data[:5]))
        n,t,L,K,A=job
        assert t not in seen.setdefault(n,{})
        seen[n][t]=A
        assert list(map(str,row(job,run(sys.argv[1],job))))==data
        print("PASS",*job,flush=True)
    for n,x in seen.items():
        assert x[10]==x[11] and len(x)==2
    print("Paired certificates",sorted(seen))
