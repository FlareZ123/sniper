#!/usr/bin/env python3
"""Finite diagnostics for the arbitrary-core intersection/cyclic-descent theorem.
Universal proof is analytic; no finite search is a premise."""
from functools import lru_cache
from itertools import permutations
from math import factorial, prod
from random import Random

def shape(b):
    return tuple(x+i+1 for i,x in enumerate(sorted(b,reverse=True)) if x+i+1>0)

def contains(a,b):
    return len(a)>=len(b) and all(x>=y for x,y in zip(a,b))

def cells(a):
    return {(i,j) for i,r in enumerate(a) for j in range(r)}

def skew(a,b):
    # Independent literal skew-diagram poset linear-extension count.
    assert contains(a,b)
    t=sorted(cells(a)-cells(b)); ix={x:i for i,x in enumerate(t)}
    preds=[]
    for i,j in t:
        preds.append(sum(1<<ix[x] for x in ((i-1,j),(i,j-1)) if x in ix))
    @lru_cache(None)
    def go(mask):
        if mask==(1<<len(t))-1:return 1
        return sum(go(mask|(1<<i)) for i,m in enumerate(preds)
                   if not (mask>>i)&1 and m&mask==m)
    return go(0)

@lru_cache(None)
def cyc(p,R):
    R=set(R)
    if len(R)>p-len(R):return cyc(p,tuple(sorted(set(range(p))-R)))
    if not R:return 0
    # Count assignments with descent set exactly R by inclusion-exclusion.
    # A nonempty allowed set U cuts the circle into increasing chains.
    R=sorted(R); ans=0
    for mask in range(1,1<<len(R)):
        U=[r for i,r in enumerate(R) if mask>>i&1]
        gaps=[b-a for a,b in zip(U,U[1:]+[U[0]+p])]
        ans+=(-1)**(len(R)-len(U))*factorial(p)//prod(map(factorial,gaps))
    return ans

def check(p,c):
    ts=sorted([r-p+p*a for r,a in enumerate(c)],reverse=True)
    L=p*(2+max(map(abs,c)))
    B={x for t in ts for x in range(t,-L-1,-p)}
    assert len(B)==L
    k=shape(B)
    bs=[(B-{x})|{x+p} for x in ts]
    ls=[shape(b) for b in bs]
    R=set(); m=0
    for i,(x,a) in enumerate(zip(ts,ls)):
        v=skew(a,k)
        R.add(x%p)
        cnext=cyc(p,tuple(sorted(R)))
        assert v==m+cnext
        assert cnext>0 if i<p-1 else cnext==0
        m=cnext
    both=0; separated=0
    for i,(x,y) in enumerate(zip(ts,ts[1:])):
        I=tuple(min(a,b) for a,b in zip(ls[i],ls[i+1]))
        if x-y<p:
            core=(B-{x})|{y+p}
            assert all(t-p<-L or t-p in core for t in core)
            assert shape(core)==I
            assert [j for j,a in enumerate(ls) if contains(a,I)]==[i,i+1]
            assert skew(ls[i],I)==skew(ls[i+1],I)>0
            both+=1
        else:
            assert I==k
            separated+=1
    return both,separated

def main():
    for p in (2,3,5,7):
        hist={}
        for a in permutations(range(p)):
            R=tuple(i for i in range(p) if a[i-1]>a[i])
            hist[R]=hist.get(R,0)+1
        for mask in range(1<<p):
            R=tuple(i for i in range(p) if mask>>i&1)
            assert cyc(p,R)==hist.get(R,0)
    rng=Random(20261210)
    cores=vertices=close=far=0
    for p in (2,3,5,7,11,13):
        # Broad charge differences, including very large core hook lengths.
        for i in range(100 if p<=7 else 40):
            c=[rng.randint(-5,5) for _ in range(p-1)]
            c.append(-sum(c));rng.shuffle(c)
            a,b=check(p,c)
            close+=a;far+=b;cores+=1;vertices+=p
        print('p',p,'PASS',flush=True)
    print('PASS cores',cores,'ribbon vertices',vertices,'close/far pairs',close,far)
if __name__=='__main__':main()
