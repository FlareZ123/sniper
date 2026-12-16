"""Exact replay of multibase rounding certificates and single-base obstruction.
The theorem proves identities for every sufficiently large n, not only samples.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import gcd, isqrt

# Each group: (c, b, e, [(u,v,m), ...]). Baseline p*n+b occurs
# c*n+e-sum(m) times; outlier (v/u)*(p*n+b) occurs m times.
TABLES = {
    (13,112): {
        2: [(13,14,2,[(7,8,3)])],
        3: [(13,21,3,[(7,16,1)])],
        4: [(13,26,4,[(1,56,1)])],
        5: [(13,35,5,[(1,16,1)])],
        6: [(13,48,6,[(4,7,1)])],
        7: [(13,52,7,[(1,28,1)])],
        8: [(13,63,8,[(7,8,1),(7,16,1)])],
        9: [(13,69,9,[(1,112,1)])],
        10: [(13,80,10,[(2,7,1)])],
        11: [(1,98,1,[(7,8,1)]),(12,91,10,[(7,8,2)])],
        12: [(13,96,12,[(1,7,1)])],
    },
    (8,323): {
        2: [(8,51,2,[(17,19,7)])],
        3: [(3,85,1,[(17,19,2)]),(5,102,2,[(17,19,4)])],
        4: [(8,136,4,[(17,19,6)])],
        5: [(1,187,1,[(17,19,4)]),(7,170,4,[(17,19,3)])],
        6: [(8,202,6,[(1,323,1)])],
        7: [(1,255,1,[(17,19,2)]),(7,272,6,[(17,19,1)])],
    },
}

@lru_cache(None)
def divisors(n):
    ds=set()
    for i in range(1,isqrt(n)+1):
        if n%i==0:ds.update((i,n//i))
    return sorted(ds)

def reachable(gens,B):
    s={0}
    for x in range(B+1):
        if x in s:s.update(x+d for d in gens if x+d<=B)
    return s

def earlier_coverage(q,p):
    ds=divisors(p);sq=divisors(p*p)
    assert not any((d+p)%q==0 for d in sq) # two-unit split
    assert not any(v>q and p%(v*(v-1))==0 for v in ds if v>1)
    # Union across all v: stronger than any one fixed-v certificate.
    gap={0,1};affine={0,1};multi={0,1}
    for v in ds:
        g=[v-u for u in ds if u<v]
        gap.update(x*pow(v,-1,q)%q for x in reachable(g,v))
    for h in sq:
        m=h//p+1;s=m*p-h
        affine.update(j*s*pow(p,-1,q)%q for j in range(1,p//s+1))
    for g in ds:
        B=p//g
        G=[B//c for c in divisors(B) if c>=2 and g%(c-1)==0]
        multi.update(x*pow(B,-1,q)%q for x in reachable(G,B))
    return gap,affine,multi

@lru_cache(None)
def delta_reachable(g,delta):
    """Exhaustive all possible rational deficits for a fixed base gcd g."""
    if delta==0:return True
    ratios=sorted({F(v-u,v) for u in divisors(g)
        for v in range(u+1,u*delta.denominator//(delta.denominator-delta.numerator)+1)
        if gcd(u,v)==1 and F(v-u,v)<=delta},reverse=True)
    @lru_cache(None)
    def dfs(i,x):
        if not x:return True
        if i==len(ratios):return False
        d=ratios[i]
        return any(dfs(i+1,x-k*d) for k in range(x//d+1))
    return dfs(0,delta)

def single_base(q,p,r):
    B=((r-1)*p+q-1)//q
    return any(delta_reachable(gcd(p,b),F(r*p-q*b,p))
               for b in range(B,r*p//q+1))

def verify(q,p,tab):
    assert gcd(q,p)==1 and 1<q<p
    assert set(tab)==set(range(2,q))
    count=0
    for r,groups in tab.items():
        assert sum(c for c,b,e,us in groups)==q
        assert sum(e for c,b,e,us in groups)==r
        for c,b,e,us in groups:
            assert c>0 and q*b>=(r-1)*p
            assert all(0<u<v and gcd(u,v)==1 and gcd(p,b)%u==0 and m>0 for u,v,m in us)
            assert F(e)-F(c*b,p)==sum(m*(1-F(u,v)) for u,v,m in us)
        for n in range(4,104):
            t=q*n+r;total=0;rec=F(0)
            for c,b,e,us in groups:
                y=p*n+b;m0=c*n+e-sum(m for u,v,m in us)
                assert y*q>=(t-1)*p and m0>0
                rec+=F(m0,y);total+=m0
                for u,v,m in us:
                    assert y%u==0
                    z=v*(y//u);assert z>=y
                    rec+=F(m,z);total+=m
            assert total==t and rec==F(q,p)
            count+=1
    missing=set(range(q))
    for covered in earlier_coverage(q,p):missing-=covered
    full_missing={r for r in range(2,q) if not single_base(q,p,r)}
    assert missing and full_missing and full_missing<=missing
    print(f'{q}/{p}: {count} exact checks; earlier combined missing {sorted(missing)}; all single-base missing {sorted(full_missing)}')
    return count

if __name__=='__main__':
    n=sum(verify(q,p,tab) for (q,p),tab in TABLES.items())
    assert n==1700
    print('PASS: 1700 exact identities and finite old-criterion / single-base exclusions')
