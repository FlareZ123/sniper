#!/usr/bin/env python3
"""Finite diagnostics for the direct marker injection Y_A(n) -> P(floor(n/2))."""
from collections import Counter
from functools import lru_cache

@lru_cache(None)
def partitions(n,lo=1):
    if n==0: return ((),)
    return tuple((a,)+p for a in range(lo,n+1) for p in partitions(n-a,a))

def transpose(partition):
    return tuple(sorted(sum(x>=i for x in partition) for i in range(1,max(partition,default=0)+1)))

def source_to_marker(p):
    e=sum(p)%2
    ev=tuple(a for a in p if a%2==0)
    od=tuple(a for a in p if a%2)
    d,k=len(ev),len(od)
    if not d or len(set(ev))!=d or (od and ev[-1]>=od[0]): return None
    r=(k-e)//2
    baseline=tuple(2*i for i in range(1,d+1))+(2*d+1,)*k
    offsets=tuple((a-b)//2 for a,b in zip(p,baseline))
    assert tuple(sorted(offsets))==offsets and min(offsets)>=0
    return e,d,r,transpose(offsets)

def marker_to_source(e,d,r,lam):
    k=2*r+e;j=k+d
    offsets=transpose(lam)
    assert len(offsets)<=j
    offsets=(0,)*(j-len(offsets))+offsets
    baseline=tuple(2*i for i in range(1,d+1))+(2*d+1,)*k
    return tuple(b+2*a for a,b in zip(offsets,baseline))

def encode(e,d,r,lam):
    k=2*r+e;j=k+d;h=d*k+d*(d+1)//2+r
    assert max(lam,default=0)<=j
    if d<=3: a=3*r+e+d;s=1
    else: a=j+1;s=d//2
    f=h-s*a
    assert f>=0
    return tuple(sorted(lam+(a,)*s+(1,)*f))

def decode(e,out):
    if not out:return None
    a=max(out);s=out.count(a)
    if a<=e+3 or s==1:
        d=(a-e-1)%3+1;r=(a-e-d)//3;s=1
        if r<0:return None
    else:
        j=a-1;d=2*s+((a-1-e)%2);k=j-d;r=(k-e)//2
        if d<4 or r<0 or k%2!=e:return None
    k=2*r+e;j=k+d;h=d*k+d*(d+1)//2+r;f=h-s*a
    if f<0:return None
    c=Counter(out);c[a]-=s;c[1]-=f
    if min(c.values())<0:return None
    lam=tuple(sorted(c.elements()))
    if max(lam,default=0)>j:return None
    if encode(e,d,r,lam)!=out:return None
    return d,r,lam

def main():
    checked=0; marker_count=0
    for e in (0,1):
        for d in range(1,151):
            for r in range(100):
                j=2*r+e+d
                for lam in [(),(1,), (1,1,j),(j,j)]:
                    out=encode(e,d,r,lam)
                    assert decode(e,out)==(d,r,lam)
                    assert sum(out)==sum(lam)+d*(2*r+e)+d*(d+1)//2+r
                    marker_count+=1
    for n in range(1,37):
        N,e=divmod(n,2);seen=set()
        for p in partitions(n):
            marker=source_to_marker(p)
            if marker is None:continue
            ee,d,r,lam=marker
            assert ee==e and marker_to_source(ee,d,r,lam)==p
            out=encode(*marker)
            assert sum(out)==N and out not in seen
            assert decode(e,out)==(d,r,lam)
            seen.add(out);checked+=1
        target=partitions(N)
        assert len(seen)<=len(target)
        assert (len(seen)==len(target))==(n==2)
        if e: spare=(1,)*N
        elif N>=2 and N%2==0:spare=(2,)*(N//2)
        elif N>=3:spare=(2,)*((N-3)//2)+(3,)
        else:continue
        assert spare not in seen
    print(f'PASS: {checked} literal source partitions through n=36; {marker_count} marker round-trips; equality only n=2; explicit spare checks')
if __name__=='__main__':main()
