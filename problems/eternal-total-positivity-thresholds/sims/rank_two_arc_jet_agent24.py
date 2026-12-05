"""Exact rational jet/Bernstein certificate for uniform TP orders 2..16.
Run: python rank_two_arc_jet_agent24.py (SymPy).
No floating point. The proof of the polynomial recurrence and coefficient
interpretation is in rank-two-arc-small-power-agent24.md.
"""
import sympy as s
from math import comb, factorial
from itertools import combinations
c,t,z,w=s.symbols('c t z w')
P=[s.Poly(1,t,c),s.Poly(1,t,c)]
for k in range(1,16):
    p=P[-1]; pc=p.diff(c); pcc=pc.diff(c)
    new=(s.Poly(k*t*c,t,c)*p*p+s.Poly(1-c*c,t,c)*(pc*pc-p*pcc)+s.Poly(c,t,c)*p*pc).exquo(P[-2])
    P.append(new)
    r=k+1; m=r//2
    if r<4: continue
    L=1-s.Rational(121,49*m*m)
    for (j,),v in s.Poly(new.as_expr(),t).terms():
        if r%2==0 and j==m*m:
            q=s.cancel(v/s.chebyshevt(m,c))
            assert q.is_constant() and q>0
            continue
        terms=s.Poly(v,c).terms()
        e=min(exps[0] for exps,co in terms)
        assert all((exps[0]-e)%2==0 for exps,co in terms)
        h=sum(co*z**((exps[0]-e)//2) for exps,co in terms)
        a=s.Poly(h.subs(z,L+(1-L)*w),w); d=a.degree()
        bern=[sum(a.nth(j)*s.Rational(comb(i,j),comb(d,j)) for j in range(i+1)) for i in range(d+1)]
        assert min(bern)>=0, (r,j)
    print('PASS jet order',r,'rational lower bound',L)
assert P[2].as_expr()==t*c
assert s.expand(P[3].as_expr()-(t*t+2*t**3*c**3))==0
# Small-degree frequency sets, finite illustrative replay of the analytic enumeration.
for m in range(2,7):
    k=2*m; a=tuple(range(-m+1,m))+(m+1,); b=tuple(j-1 for j in a)
    ref=lambda S:tuple(sorted(-j for j in S))
    target={a,ref(a),b,ref(b)}
    got={S for S in combinations(range(-m-1,m+2),k) if sum(map(abs,S))==m*m+1}
    assert got==target
    den=lambda S:s.prod(factorial(abs(j)) for j in S)
    assert s.Rational(den(a),den(b))==s.Rational(m+1,m)
for n in range(3,101):
    assert max(m*(n-2*m) for m in range(1,n//2+1))==n*n//8
print('PASS illustrative Fourier subsets and lattice cutoff')
