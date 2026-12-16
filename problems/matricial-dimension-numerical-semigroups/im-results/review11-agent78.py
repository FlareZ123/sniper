"""Independent exact matrix-basis check of the F=11 table.
Input: author manuscript Markdown (or its table rows), NOT a cached expected histogram.
Uses SymPy exact HNF to construct a rational multiplication matrix and checks its powers.
"""
from collections import Counter
from itertools import product
from functools import reduce
from math import gcd
from pathlib import Path
import sys
import sympy as sp
from sympy.matrices.normalforms import hermite_normal_form

def parse(text):
    out = {}
    for line in text.splitlines():
        cells = [x.strip() for x in line.strip().strip('|').split('|')]
        if len(cells) != 3 or not cells[1].isdigit(): continue
        s, d, c = cells
        if s not in ('','-') and not all(x.strip().isdigit() for x in s.split(',')): continue
        s = frozenset(map(int,s.split(','))) if s not in ('','-') else frozenset()
        assert s not in out
        out[s]=(int(d), list(map(int,c.split(','))))
    return out

def closed(s):
    return all(a+b>11 or a+b in s for a,b in product(s,s))

def elementary_lower(s):
    ans = 2
    for t in range(1,12):
        gaps = [n for n in range(1,12//t+1) if n*t <=11 and n*t not in s]
        if not gaps: continue
        f=max(gaps)
        earlier = [n for n in range(1,f) if n*t in s]
        if earlier and reduce(gcd,earlier)==1: ans=max(ans,3)
        for g in gaps:
            j=g-1
            while j>=0 and (j==0 or j*t in s): j-=1
            ans=max(ans,g-j)
    return ans

def check(s,d,c):
    assert len(c)==d and c[0]!=0
    C=sp.zeros(d)
    for i in range(d-1): C[i+1,i]=1
    for i in range(d): C[i,d-1]=-c[i]
    # Generate the order by all allowed powers through F+d.
    cols=[]; v=sp.eye(d)[:,0]
    for n in range(12+d):
        if n==0 or n in s or n>=12: cols.append(v)
        v=C*v
    H=hermite_normal_form(sp.Matrix.hstack(*cols))
    assert H.shape==(d,d) and H.det()!=0
    B=H.inv()*C*H
    # Verify the actual rational matrix, not just projected minors.
    X=sp.eye(d)
    for n in range(12+d):
        assert all(x.q==1 for x in X)==(n==0 or n in s or n>=12),(s,n)
        X=B*X
    # d consecutive present exponents plus integral characteristic polynomial extend forever.
    assert list(B.charpoly().all_coeffs())==[1]+list(reversed(c))

def main():
    rows=parse(Path(sys.argv[1]).read_text())
    universe={frozenset(i+1 for i in range(10) if mask>>i&1) for mask in range(1024)}
    universe={s for s in universe if closed(s)}
    assert rows.keys()==universe
    exceptional={frozenset((5,7,8,10)),frozenset((5,7,9,10)),frozenset((6,8,9))}
    uncovered=set()
    for s,(d,c) in rows.items():
        check(s,d,c)
        lower=elementary_lower(s)
        assert lower<=d
        if lower!=d:
            assert lower==3 and d==4 and s in exceptional
            uncovered.add(s)
    assert uncovered==exceptional
    print('Exact independent rational matrices verified:',len(rows))
    print('Histogram:',dict(sorted(Counter(d for d,c in rows.values()).items())))
    print('Remaining universal cubic lower-bound cases:', sorted(map(sorted,uncovered)))

if __name__=='__main__': main()
