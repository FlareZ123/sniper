"""Exact basis matrix and histogram merger. Requires SymPy for matrix mode only."""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import combinations
from math import factorial, prod
import sys

@lru_cache(None)
def partitions(n, cap=None):
    if n == 0: return ((),)
    cap = min(n, cap) if cap else n
    return tuple((i,) + p for i in range(cap, 0, -1) for p in partitions(n-i, i))

@lru_cache(None)
def elementary(lam, mu):
    if not lam: return int(not any(mu))
    k, *rest = lam
    ans = 0
    for cols in combinations([i for i,x in enumerate(mu) if x], k):
        r = list(mu)
        for i in cols: r[i] -= 1
        ans += elementary(tuple(rest), tuple(sorted(r, reverse=True)))
    return ans

def matrix(n):
    import sympy as sp
    p = partitions(n)
    M = sp.Matrix([[elementary(lam,mu) for lam in p] for mu in p])
    B = M.inv()
    assert all(x.q == 1 for x in B)
    # Each monomial coefficient is at most n!, via injections of blocks into colors.
    assert max(sum(abs(int(x)) for x in B.row(i)) for i in range(len(p))) * factorial(n) < 2**63
    with open(f'mat{n}.txt','w') as f:
        print(len(p),file=f)
        for mu in p:
            print(sum(1 << (4*(k-1)) for k in mu), prod(factorial(k) for k in Counter(mu).values()), file=f)
        for i in range(len(p)): print(*(int(x) for x in B.row(i)),file=f)

def merge(paths):
    H=[defaultdict(lambda:[0,0]) for _ in range(4)]
    for path in paths:
        with open(path) as f:
            for line in f:
                i,a,b,N,P=map(int,line.split())
                k=Fraction(a,b) if b else None
                H[i][k][0]+=N;H[i][k][1]+=P
    for i, hist in enumerate(H):
        for reg in ('omit','zero','one') if i==0 else ('omit',):
            h={k:v.copy() for k,v in hist.items()}; u=h.pop(None,[0,0])
            if reg!='omit':
                z=h.setdefault(Fraction(reg=='one'),[0,0]); z[0]+=u[0];z[1]+=u[1]
            P=sum(v[1] for v in h.values());N=sum(v[0] for v in h.values())
            if not (P and N): continue
            pc=nc=0; bad=[]; strict=0
            maxP=max(k for k,v in h.items() if v[1]);maxN=max(k for k,v in h.items() if v[0])
            for t,v in sorted(h.items()):
                nc+=v[0];pc+=v[1]
                gap=Fraction((pc*N-nc*P)*(1 if i<2 else -1),P*N)
                if gap>0:bad.append((gap,t,pc,nc))
                if t>=0 and gap<0:strict+=1
            print(i,reg,P,N,'bad',len(bad),'worst',max(bad) if bad else None,'maxima',maxP,maxN,'strict',strict,'undefined',u)

if __name__=='__main__':
    if sys.argv[1]=='matrix':
        for n in range(3,int(sys.argv[2])+1): matrix(n)
    elif sys.argv[1]=='merge': merge(sys.argv[2:])
    else: raise SystemExit('matrix N | merge HIST ...')
