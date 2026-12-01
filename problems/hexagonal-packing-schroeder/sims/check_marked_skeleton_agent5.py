"""Exhaustive marked-skeleton and area checks; no external dependencies."""
from functools import lru_cache
from itertools import permutations
from collections import Counter
from math import comb
import sys

@lru_cache(None)
def forests(n):
    if n == 0:
        return ((),)
    return tuple((t,) + rest for j in range(1, n + 1)
                 for t in forests(j - 1) for rest in forests(n-j))

def vertices(f, p=()):
    return [(p+(i,), not t) for i,t in enumerate(f)] + [
        v for i,t in enumerate(f) for v in vertices(t,p+(i,))]

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def count(m,l,s,b):
    if s > m:
        return 0
    r=m-s+b
    P=2*s-2*b+1
    num=C(r,l)*(P*C(r+P-1,l-b-1)+b*C(r+P,l-b))
    assert num % r == 0
    return num//r

def signature(marks):
    R={v[:i] for v in marks for i in range(1,len(v)+1)}
    kids={p:sorted(v for v in R if v[:-1]==p) for p in R|{()}}
    def shape(p):
        return (marks.index(p)+1 if p in marks else 0,
                tuple(shape(v) for v in kids[p]))
    return shape(()),len(R),sum(not kids[v] for v in R)

# Truncated polynomials keyed by (vertices, leaves, absolute area).
def mul(a,b,M):
    out=Counter()
    for (m,l,q),c in a.items():
        for (n,j,t),d in b.items():
            if m+n <= M:
                out[m+n,l+j,q+t]+=c*d
    return out

@lru_cache(None)
def D(h,M):
    out=Counter()
    for n in range(M+1):
        for f in forests(n):
            v=vertices(f)
            out[n,sum(b for _,b in v),sum(h+len(p) for p,_ in v)]+=1
    return out

def area_poly(shape,M):
    one=Counter({(0,0,0):1})
    def power(base,k):
        result=one
        for _ in range(k):
            result=mul(result,base,M)
        return result
    def go(sh,h):
        _,kids=sh
        if not kids:
            assert h>0
            P=Counter(D(h,M-1))
            del P[0,0,0]
            P[0,1,0]+=1
            return Counter({(m+1,l,q+h):c for (m,l,q),c in P.items()})
        out=power(D(h,M),len(kids)+1)
        if h:
            out=mul(out,Counter({(1,0,h):1}),M)
        for child in kids:
            out=mul(out,go(child,h+1),M)
        return out
    return go(shape,0)

def main(M=7):
    total=0
    for m in range(1,M+1):
        for k in range(1,min(3,m)+1):
            vals=Counter()
            areas=Counter()
            for f in forests(m):
                v=vertices(f)
                l=sum(b for _,b in v)
                a=sum(len(p) for p,_ in v)
                for marks in permutations([p for p,_ in v],k):
                    shape,s,b=signature(marks)
                    vals[l,shape,s,b]+=1
                    areas[shape,l,a]+=1
            for (l,shape,s,b),c in vals.items():
                assert c==count(m,l,s,b),(m,k,l,shape,s,b,c)
            # All shape/area coefficients for smaller sizes; finite check only.
            if m<=5:
                for shape in {x[1] for x in vals}:
                    expected={(l,a):c for (n,l,a),c in area_poly(shape,m).items() if n==m}
                    actual={(l,a):c for (sh,l,a),c in areas.items() if sh==shape}
                    assert expected==actual,(m,k,shape,expected,actual)
            total+=len(vals)
            print(m,k,len(vals))
    print("checked shape/leaf coefficients:",total)
if __name__=="__main__":
    main(int(sys.argv[1]) if len(sys.argv)>1 else 7)
