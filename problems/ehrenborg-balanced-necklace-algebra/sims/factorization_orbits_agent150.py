"""Independent coefficient-factor check for EKS Q8.1; no normal basis required."""
from itertools import combinations
from math import comb

def mul(a,b,f):
    out=0
    while b:
        if b&1: out^=a
        b>>=1; a<<=1
        if a >= 1<<(f.bit_length()-1): a^=f
    return out

def rem(a,b):
    while a and a.bit_length()>=b.bit_length():
        a^=b<<(a.bit_length()-b.bit_length())
    return a

def gcd(a,b):
    while b: a,b=b,rem(a,b)
    return a

def irreducible(f,n):
    x=2; z=x
    for i in range(1,n+1):
        z=mul(z,z,f)
        if i<=n//2 and gcd(z^x,f)!=1: return False
    return z==x

def irreducibles(n,num=2):
    k=0
    for f in range((1<<n)|1,1<<(n+1),2):
        if irreducible(f,n):
            yield f
            k+=1
            if k==num: return

def linear_factors(xs,f):
    coeff=[1]
    for x in xs:
        nxt=[0]*(len(coeff)+1)
        for i,c in enumerate(coeff):
            nxt[i]^=mul(x,c,f); nxt[i+1]^=c
        coeff=nxt
    return tuple(coeff)

def frob4(p,f):
    return tuple(mul(s,s,f) for s in (mul(x,x,f) for x in p))

def check(d,f):
    roots=[2]
    for _ in range(1,2*d): roots.append(mul(roots[-1],roots[-1],f))
    assert len(set(roots))==2*d
    assert linear_factors(roots,f)==tuple((f>>i)&1 for i in range(2*d+1))
    polys={linear_factors(s,f) for s in combinations(roots,d)}
    assert len(polys)==comb(2*d,d)
    seen=set(); hist={}
    for p in polys:
        if p in seen: continue
        orbit={p}; q=frob4(p,f)
        while q!=p:
            assert q in polys and q not in orbit
            orbit.add(q); q=frob4(q,f)
        e=len(orbit)
        assert d%e==0 and not (orbit&seen)
        seen.update(orbit); hist[e]=hist.get(e,0)+1
    assert seen==polys
    for e in range(1,d+1):
        if d%e==0:
            assert sum(h*hist.get(h,0) for h in range(1,e+1) if e%h==0)==comb(2*e,e)
    return hist

if __name__=="__main__":
    for d in range(1,8):
        hist=None
        for f in irreducibles(2*d):
            h=check(d,f)
            assert hist is None or hist==h
            hist=h
        assert hist is not None
        print(f"d={d} full coefficient-factor orbit distribution {hist}",flush=True)
    print("Q8.1 coefficient factor interpretation: PASS",flush=True)
