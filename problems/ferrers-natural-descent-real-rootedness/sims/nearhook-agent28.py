"""Exact coefficient replay; independent tableau DP, standard library only."""
from math import comb
from fractions import Fraction
from functools import lru_cache

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def trim(a):
    while len(a)>1 and not a[-1]: a=a[:-1]
    return tuple(a)

def formula(p,q):
    s=p+q+2
    out=[1]
    for k in range(1,min(p,q)+2):
        v=(k+1)*C(p,k)*C(q,k)+(Fraction(s*(k-1),k)-k)*C(p,k-1)*C(q,k-1)
        assert v.denominator==1
        out.append(v.numerator)
    return trim(out)

def two_row(a,b):
    return trim([C(a-1,k)*C(b,k)-C(a-1,k-1)*C(b,k+1) for k in range(b+1)])

def tableau(shape):
    @lru_cache(None)
    def go(counts,last):
        if counts==shape:return (1,)
        out=[0]*(sum(shape)-sum(counts)+1)
        for i,c in enumerate(counts):
            if c==shape[i] or (i and c==counts[i-1]):continue
            nxt=list(counts);nxt[i]+=1
            for j,v in enumerate(go(tuple(nxt),i)):
                out[j+(i<last)]+=v
        return trim(out)
    return go((0,)*len(shape),-1)

if __name__=="__main__":
    for p in range(1,16):
        for q in range(1,16):
            shape=(p+1,2)+(1,)*(q-1)
            assert formula(p,q)==tableau(shape),(p,q)
    for a in range(1,25):
        for b in range(1,a+1):
            assert two_row(a,b)==tableau((a,b)),(a,b)
    print("225 near-hook and 300 two-row exact coefficient comparisons passed")
