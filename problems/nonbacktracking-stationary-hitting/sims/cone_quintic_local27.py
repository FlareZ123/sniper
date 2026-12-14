"""Exact local spectral and moment certificates for degree-five complements."""
from itertools import combinations, permutations
from math import lcm
from fractions import Fraction as F
import sympy as S

def representatives(n):
    edges=list(combinations(range(n),2)); index={e:i for i,e in enumerate(edges)}
    maps=[tuple(index[tuple(sorted((p[i],p[j])))] for i,j in edges)
          for p in permutations(range(n))]
    seen=set();reps=[]
    for mask in range(1<<len(edges)):
        if mask in seen:continue
        reps.append(mask)
        orbit={sum(1<<m[i] for i in range(len(edges)) if (mask>>i)&1) for m in maps}
        assert mask in orbit and not (seen&orbit)
        seen.update(orbit)
    assert len(seen)==1<<len(edges)
    return edges,reps

def certs(n=5):
    z=S.symbols('z');edges,reps=representatives(n);out={}
    for mask in reps:
        A=S.zeros(n)
        for i,(r,s) in enumerate(edges):
            if mask>>i&1:A[r,s]=A[s,r]=1
        A=-A;one=S.ones(n,1)
        C=S.Matrix.hstack(*[A**k*one for k in range(n)])
        C=C[:,list(C.rref()[1])]
        left=(C.T*C).inv()*C.T
        H=left*A*C
        assert C*H==A*C
        full=S.Poly(A.charpoly(z).as_expr(),z,domain=S.ZZ)
        obs=S.Poly(H.charpoly(z).as_expr(),z,domain=S.ZZ)
        h=full.exquo(obs).sqf_part()
        Q=S.zeros(n)
        for coef in h.all_coeffs():Q=Q*A+coef*S.eye(n)
        B=left*Q;d=lcm(*[int(v.q) for v in B]);D=d*B
        assert all(v.q==1 for v in D) and C*D==d*Q
        key=S.factor(h.as_expr());out[key]=lcm(out.get(key,1),d)
    assert len(reps)==(34 if n==5 else 11)
    return out

def scalar_checks():
    t,r=F(75,139),F(19,139)
    assert t>=2*r
    gap=2*t+8*t*r-F(1,2)*(1+5*t*t+20*r*r)
    mass=1+5*t+20*r
    assert gap>0 and mass*mass/(2*gap)==F(894,11)<82
    for n in range(5,23):
        B=max(F(0),1-F(15,2*n))
        t=1/(1+2*B)
        assert t-B*t*t>0
        assert F(n)*(1+t)**2/(2*(t-B*t*t))==2*n*(1+B)<=73
    assert F(4,7)**2 < F(1,3) and F(7,4)**2>3
    assert F(1,2)*F(11,4)**2 / (F(8,7)-1) < 27

if __name__=='__main__':
    z=S.symbols('z');got=certs()
    expected={z:6,z-1:6,z*(z-1):2,(z-1)*(z+1):1,z*z-z-1:3,z*(z-2):1}
    assert {S.expand(k):v for k,v in got.items()}=={S.expand(k):v for k,v in expected.items()},got
    scalar_checks();print('PASS: 1024 labelled 5-vertex graphs, 34 representatives; identities',got,'; signed spectral scalars')
