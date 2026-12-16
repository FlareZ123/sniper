"""Finite diagnostics for the fixed-deficit leading law (not an asymptotic proof)."""
from fractions import Fraction as F
from itertools import product
from math import comb, gcd
from random import Random

def rho(n,p,r,s,parallel):
    A=F(1,p**(n-1)); B=p*A
    if parallel:
        bad=A+(1-A)*B if r==s==0 else A
    elif r==s==0:
        bad=(3-F(1,p))*A-A*B
    elif r==0 or s==0:
        bad=(2-F(1,p))*A
    else:
        bad=(1-F(1,p))*A
    return 1-bad

def check_local():
    total=0
    for n,p in [(4,2),(4,3),(4,5),(5,2),(5,3),(6,2)]:
        H=p**(n-1)
        V=list(product(range(p),repeat=n))
        for parallel in (True,False):
            j=0 if parallel else 1
            for r,s in product(range(p),repeat=2):
                bad=0
                for d in V:
                    if d[0]!=r: continue
                    if not any(d): bad+=H; continue
                    # Explicit count of dependent e in the second affine fiber.
                    bad+=len({tuple(a*x%p for x in d) for a in range(p) if a*d[j]%p==s})
                assert 1-F(bad,H*H)==rho(n,p,r,s,parallel)
                total+=1
    return total

def compositions(h,k):
    if k==1:
        yield (h,); return
    for a in range(h+1):
        for u in compositions(h-a,k-1): yield (a,)+u

def w(d): return sum(max(0,x) for x in d)
def lin(d,e,a,b): return tuple(a*x+b*y for x,y in zip(d,e))
def full_direction(h,k,rng):
    while True:
        a=rng.randrange(1,k)
        s=set(rng.sample(range(k),a))
        if max(a,k-a)>h: continue
        d=[0]*k
        for inds,sgn in [(sorted(s),1),([i for i in range(k) if i not in s],-1)]:
            cuts=sorted(rng.sample(range(1,h),len(inds)-1))
            parts=[y-x for x,y in zip([0]+cuts,cuts+[h])]
            for i,t in zip(inds,parts): d[i]=sgn*t
        return tuple(d)

def check_pairs():
    rng=Random(99); checked=0; fibers=0
    for k in (5,6,7):
        for _ in range(1500):
            h=rng.randrange(6,15); a=rng.randrange(2); b=rng.randrange(2)
            d=full_direction(h-a,k,rng); e=full_direction(h-b,k,rng)
            assert w(lin(d,e,1,1))+w(lin(d,e,1,-1))+sum(min(abs(x),abs(y)) for x,y in zip(d,e))==2*(w(d)+w(e))
            if min(w(lin(d,e,1,1)),w(lin(d,e,1,-1)))<=h: continue
            minors=[d[i]*e[j]-d[j]*e[i] for i in range(k) for j in range(i+1,k)]
            if gcd(*minors)!=1: continue
            assert all(w(lin(d,e,x,y))>h for x,y in product(range(-4,5),repeat=2) if (x,y) not in [(0,0),(1,0),(-1,0),(0,1),(0,-1)])
            checked+=1
            # Enumerate exactly the edge endpoints, not sumset threshold tables.
            if checked%7: continue
            seen=set()
            for v,off in [(d,a),(e,b)]:
                edges=0
                for z in compositions(off,k):
                    P=tuple(t+max(0,x) for t,x in zip(z,v))
                    Q=tuple(t+max(0,-x) for t,x in zip(z,v))
                    assert sum(P)==sum(Q)==h and P!=Q and P not in seen and Q not in seen
                    seen.update((P,Q)); edges+=1
                assert edges==comb(off+k-1,k-1)
            assert len(seen)==2*(comb(a+k-1,k-1)+comb(b+k-1,k-1))
            fibers+=1
    return checked,fibers

if __name__=='__main__':
    print('finite affine-rank cases:',check_local())
    print('saturated shell pairs / complete edge sets:',check_pairs())
