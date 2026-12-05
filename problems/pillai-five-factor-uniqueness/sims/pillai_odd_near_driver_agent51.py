#!/usr/bin/env python3
"""Generate the exact residual q manifest; summarize a completed terminal run."""
import math, sys, hashlib
from collections import Counter
def primes_to(n):
    z=bytearray(b'\1')*(n+1)
    if n>=1:z[:2]=b'\0\0'
    else:z[0]=0
    for p in range(2,math.isqrt(n)+1):
        if z[p]:z[p*p::p]=b'\0'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if z[p]]
def intervals(path,rmin,rmax,den):
    for line in open(path):
        row=tuple(map(int,line.split()))
        pp=row[:4];A,B,a,lo,hi=row[4:]
        if not (rmin*a*a<B<=rmax*a*a):continue
        hi=min(hi,(B*(2*den+1)-1)//(a*den))
        yield pp,A,B,a,lo,hi
def tasks(rows):
    if not rows:return
    ps=primes_to(math.isqrt(max(hi for *_,hi in rows)))
    for pp,A,B,a,lo,hi in rows:
        if hi<lo:continue
        z=bytearray(b'\1')*(hi-lo+1)
        for p in ps:
            if p*p>hi:break
            j=max(p*p,((lo+p-1)//p)*p)-lo
            if j<len(z):z[j::p]=b'\0'*((len(z)-1-j)//p+1)
        for j,flag in enumerate(z):
            q=lo+j
            if flag and q>=2 and B%q and math.gcd(122*A,2*q-1)==1:
                yield (*pp,A,B,a,q)
def main():
    if len(sys.argv) not in (5,6):
        raise SystemExit("usage: driver prefixes.txt Rmin Rmax denominator [terminal-output]")
    rows=list(intervals(sys.argv[1],*map(int,sys.argv[2:5])))
    ts=list(tasks(rows))
    if len(sys.argv)==5:
        for t in ts:print(*t)
        return
    path=sys.argv[5]
    lines=[line.split() for line in open(path)]
    assert len(ts)==len(lines)
    status=Counter();bad=set();tested=0
    for t,line in zip(ts,lines):
        assert tuple(map(int,line[:5]))==(*t[:4],t[-1])
        s=int(line[5]);assert s in (0,1,2,-1)
        status[s,line[7]]+=1
        tested+=int(line[6])
        if s!=1:bad.add(t[:4])
    print("prefixes",len(rows),"raw",sum(max(0,hi-lo+1) for *_,lo,hi in rows),
          "compatible",len(ts),"statuses",sorted(status.items()),"tests",tested)
    print("closed-prefixes",len(rows)-len(bad),"closed-raw",sum(max(0,hi-lo+1)
          for pp,A,B,a,lo,hi in rows if pp not in bad))
    print("output-sha256",hashlib.sha256(open(path,'rb').read()).hexdigest())
if __name__=="__main__":main()
