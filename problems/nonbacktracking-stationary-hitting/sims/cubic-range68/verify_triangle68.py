"""Exact rational Farkas certificates for the trivalent 853-adic support cases.
No optimization library is needed by this checker. The recorded integer
multipliers may be arbitrary; each inequality is checked over the full box.
"""
from fractions import Fraction as F
from itertools import combinations, product
from pathlib import Path
import json
from gates68 import scalars

X,b,a,Y,g,v0=(110,33,1854,6180,5584,595)
s=scalars(X,b,a,Y,g,v0)
beta=F(b,X); d=s['ds']/s['s0']; rho=s['c']**2/(s['s0']*s['L']**2*s['go']); K=s['K']/s['s0']; q0=s['Bc']/s['s0']; ell=1-2*q0

def verify(H,E,n,pairs,tests,eqmult):
    P=[p for p in product(range(2),repeat=n) if all(p) or not any(p[i] and p[j] for i,j in H)]
    zero=[0]*len(E); m=len(P); N=m+len(E)
    eq=[([1]*m+zero,F(1))]
    for i in range(n): eq.append(([p[i] for p in P]+zero,beta))
    for i,j,q in pairs: eq.append(([p[i]*p[j] for p in P]+zero,F(q,Y)))
    for i in range(n):
        vv=[int(i in e) for e in E]
        if sum(vv)==3: eq.append(([0]*m+vv,F(1)))
    assert len(eq)==len(eqmult)
    coeff=[F(0)]*N; rhs=F(0)
    for (row,v),mu in zip(eq,eqmult):
        assert isinstance(mu,int)
        coeff=[c+mu*x for c,x in zip(coeff,row)];rhs+=mu*v
    for (typ,y),u in tests:
        assert len(y)==n and typ in ('K','P') and isinstance(u,int) and u<0
        z=[sum(y[i]*p[i] for i in range(n))-beta*sum(y) for p in P]
        row=[(K if typ=='K' else rho)*Y*(zz if typ=='K' else max(0,zz))**2 for zz in z]+[2*y[i]*y[j] for i,j in E]
        rhs+=u*(sum(v*v for v in y)-d*(sum(v*v for v in y)-F(sum(y)**2,X)))
        coeff=[c+u*x for c,x in zip(coeff,row)]
    # Each feasible probability lies in [0,1], each weight in [ell,q0].
    maximum=sum(max(0,c) for c in coeff[:m])+sum(max(c*ell,c*q0) for c in coeff[m:])
    gap=rhs-maximum
    assert gap>0,(H,E,pairs,gap)
    return gap

def main():
    certs=json.loads(Path(__file__).with_name('triangle_certs.json').read_text())
    expected=[]
    for same in (True,False):
        for mask in range(1<<(1 if same else 3)):
            pairs=list(combinations(range(3,5 if same else 6),2))
            extras=[e for i,e in enumerate(pairs) if mask>>i&1]
            for qxy in ([382,1235] if (4,5) in extras else [382]): expected.append((same,extras,qxy))
    assert len(certs)==len(expected)==14
    gaps=[]
    for cert,(same,extras,qxy) in zip(certs,expected):
        assert (cert['same'],[tuple(e) for e in cert['extra']],cert['qxy'])==(same,extras,qxy)
        n=5 if same else 6; yidx=4 if same else 5
        H=[(0,1),(0,2),(0,3),(1,4),(2,yidx)]
        E=H+[(1,2)]+extras
        overlaps=[(1,2,1235),(1,3,382),(2,3,382),(0,4,382),(0,yidx,382)]+([] if same else [(4,5,qxy)])
        gaps.append(verify(H,E,n,overlaps,cert['tests'],cert['eq']))
    assert min(gaps)>10**7 # integer certificate multipliers scaled by 10**9
    print('14 exact trivalent-neighborhood Farkas certificates pass; minimum gap > 1/100 after scale 10^9')
if __name__=='__main__':main()
