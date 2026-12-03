"""Finite diagnostics for shifted signed-coset lattice construction."""
from collections import Counter
from math import comb

def data(g,variant):
    d=g+2; a=(d+1)//2; c=d//2
    cols=[1]*a+[2]*a+[3]*(c+variant)+[0]*(1-variant)
    piv0,piv1=cols.index(1),cols.index(2)
    free=[j for j in range(len(cols)) if j not in (piv0,piv1)]
    k=len(free); m=[]
    for p in range(1<<k):
        syndrome=2; w=p.bit_count()
        for i,j in enumerate(free):
            if p>>i&1: syndrome^=cols[j]
        w+=syndrome.bit_count() # pivot entries solve the two parity equations
        m.append(w-1)
    return cols,m,k

def poly(M,a):
    w=2*a
    return [(comb(M,j)-sum((-1)**i*comb(w,i)*comb(M-w,j-i)
              for i in range(max(0,j-M+w),min(j,w)+1)))//4 for j in range(M+1)]

cases=0
for g in range(1,9):
    d=g+2; a=(d+1)//2;c=d//2;M=2*a+c+1
    cols0,m0,k=data(g,0);cols1,m1,k1=data(g,1)
    assert k==k1==M-2 and len(m0)==2**k
    expected=Counter({j-1:v for j,v in enumerate(poly(M,a)) if v})
    assert Counter(m0)==Counter(m1)==expected
    assert min(m0)==min(m1)==0 and expected[0]==a
    assert sum(m0)==sum(m1)==k*2**(k-1)
    for cols,m in [(cols0,m0),(cols1,m1)]:
        assert 2**k>2*a+4 and a<2**(k-2)
        assert 2**(k-2)*(k-1)>8
        # All affine-code weights checked directly through g=4.
        if g<=4:
            ws=[sum(v for p,v in enumerate(m) if (p&u).bit_count()%2==b)
                 for u in range(1,2**k) for b in (0,1)]
            assert min(ws)>8 and all(w%4==0 for w in ws)
            H={p for p,v in enumerate(m) if v}
            # Explicitly separate every two positive point blocks by a 4-point plane.
            for p in H:
                for q in H-{p}:
                    r=next(r for r in H if r!=p and r!=q)
                    s=next(s for s in H if s not in (p,q,r) and (p^r^s) in H and (p^r^s)!=q)
                    t=p^r^s
                    assert len({p,r,s,t})==4 and q not in {p,r,s,t}
                    cases+=1
    print('g=',g,'k=',k,'rank=',2*sum(m0),'zeros=',expected[0], 'minC=',2**(k-2)*(k-1))
print('PASS: all parameter histograms; explicit separating planes',cases)
