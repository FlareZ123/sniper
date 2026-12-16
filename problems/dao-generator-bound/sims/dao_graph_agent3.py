#!/usr/bin/env python3
"""Independent binomial graph check for Dao exponents; no CAS or author code."""
from itertools import product
from functools import lru_cache


def checker(D,r,s):
    a,b=D-s,D-r
    @lru_cache(None)
    def rep(m):
        x,y,z,w=m
        if x>=D or y>=D: return None
        # All monomials reachable by the binomial move, including killed endpoints.
        t0=-min(x//r,w//b)
        t1=min(y//s,z//a)
        if x+r*t1>=D or y-s*t0>=D: return None
        return x+r*t0,y-s*t0,z-a*t0,w+b*t0
    def cls(m):
        return rep(tuple(m))
    def mul(m,i,k=1):
        n=list(m); n[i]+=k
        return cls(n)
    def mons(n):
        for x in range(min(D-1,n)+1):
            for y in range(min(D-1,n-x)+1):
                for z in range(n-x-y+1):
                    yield x,y,z,n-x-y-z
    def torsion(n):
        # z^N/w^N for N=D*max(a,b) suffice: after N steps each
        # movable endpoint in x,y is available independent of other exponents.
        N=D*max(a,b)
        return {v for m in mons(n) if (v:=cls(m)) is not None and mul(v,2,N) is None and mul(v,3,N) is None}
    P=(D+r-1)//r; Q=(D+s-1)//s
    h=D-(P-1)*r; k=D-(Q-1)*s
    if r<s: top=(D-r)*Q+r*P+h+k-4
    else: top=(D-s)*P+s*Q+h+k-4
    # No torsion above this independent bound: in a surviving two-endpoint
    # class x,y < D, z and w individually below D*a,D*b.
    # Sharper: number of binomial steps available <=D-1, so z/a+w/b<=D-2.
    # A conservative finite bound for total degree follows.
    bound=2*(D-1)+(D-1)*(a+b)
    ts={n:torsion(n) for n in range(bound+1)}
    observed=max(n for n,v in ts.items() if v)
    assert observed==top,(D,r,s,observed,top)
    assert len(ts[top])==1,(D,r,s,top,ts[top])
    assert all(mul(v,i) is None for v in ts[top] for i in range(4))
    if max(r,s)==D-1 and min(r,s) in (1,D-1):
        # Torsion is one cyclic chain; each nonzero graded component has dimension one.
        assert max(map(len,ts.values()))==1
        for n in range(top):
            for v in ts[n]:
                assert any(mul(v,i) is not None for i in range(4)),(D,r,s,n,v)
    else:
        # Distinct nonzero 0/1 multiplication vectors are linearly independent
        # in every characteristic. Two directions imply a nonsocle linear kernel.
        vectors={tuple(int(mul(v,i) is not None) for i in range(4)) for v in ts[top-1]}
        vectors.discard((0,0,0,0))
        assert len(vectors)>=2,(D,r,s,vectors)
    rep.cache_clear()
    return top

if __name__=='__main__':
    import sys
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 7
    n=0
    for D in range(2,lim+1):
        for r,s in product(range(1,D),repeat=2):
            checker(D,r,s);n+=1
        print('degree',D,'PASS',flush=True)
    print(n,'ordered exponent pairs PASS')
