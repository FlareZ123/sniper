"""Exact rational threshold-relaxation diagnostic (Python 3)."""
from functools import lru_cache
from itertools import product,combinations
from fractions import Fraction
from math import comb
@lru_cache(None)
def rec(bits,k,s):
    n=len(bits)
    if k<0 or s<0 or 2*k>n:return 0
    if k==0:return 1
    if bits[-1]:return rec(bits[:-1],k,s+1)+rec(bits[:-1],k-1,s)
    return rec(bits[:-1],k,s)+rec(bits[:-1],k-1,s-1)
def feasible(bits,k,s):
    n=len(bits)
    for S in combinations(range(n),k):
        if all(sum(j<l for j in S)<=l//2 for l in range(1,n+1)) and all(sum(j>=l for j in S)<=sum(bits[l:])+s for l in range(n)):
            yield S
def rank(bits,k,s):
    n=len(bits);B={}
    def generate(av,k,s,poly):
        if not k:yield poly;return
        if av.bit_count()<2*k or s<0:return
        u=(av&-av).bit_length()-1;av^=1<<u
        yield from generate(av,k,s,poly)
        cand=av
        while cand:
            b=cand&-cand;cand^=b;v=b.bit_length()-1
            if s or bits[v]:
                row={i|1<<u:a for i,a in poly.items()};row.update({i|b:-a for i,a in poly.items()})
                yield from generate(av^b,k-1,s-int(not bits[v]),row)
    for row in generate((1<<n)-1,k,s,{0:1}):
        row={j:Fraction(v) for j,v in row.items()}
        while row:
            j=max(row);a=row[j]
            if j not in B:
                B[j]={i:v/a for i,v in row.items()};break
            for i,v in B[j].items():
                z=row.get(i,0)-a*v
                if z:row[i]=z
                else:row.pop(i,None)
    return len(B),set(B)
if __name__=='__main__':
    import sys
    nmax=int(sys.argv[1]) if len(sys.argv)>1 else 8
    total=0
    for n in range(1,nmax+1):
        for b in product((0,1),repeat=n-1):
            bits=(0,)+b
            for k in range(1,n//2+1):
                for s in range(k+1):
                    F=list(feasible(bits,k,s));d=rec(bits,k,s)
                    r,piv=rank(bits,k,s)
                    assert r==d==len(F),(bits,k,s,r,d,len(F))
                    assert piv=={sum(1<<j for j in S) for S in F}
                    total+=1
                assert (rec(bits,k,0)==comb(n,k)-comb(n,k-1))==all(bits[-k:])
        print('n',n,'cumulative checks',total,flush=True)
    print('PASS',total)
