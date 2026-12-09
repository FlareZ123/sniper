"""Exact degree-(7,7,7) Bernstein certificate for the three-bit budget.
Reuse the preceding standard-library polynomial engine (its import also
replays the earlier certificates). No floating-point calculation.
"""
from fractions import Fraction as F
from check_compatible_all_nonsingleton_agent19 import Poly, prod
x=[Poly.var(3,i) for i in range(3)]
for pat,zero_count in [((1,1,1),1),((-1,1,1),83)]:
    u=[pat[i]*x[i] for i in range(3)]
    s=F(1,4)*(1+u[0]*u[1]+u[0]*u[2]+u[1]*u[2])
    v=[F(1,4)*(1-z*z) for z in x]
    r=[prod(v[j] for j in range(3) if j!=i) for i in range(3)]
    D=[s-r_i for r_i in r]
    P=F(3,4)*(1-s)*prod(D)-s*sum((1+x[i])**2*r[i]*prod(D[j] for j in range(3) if j!=i) for i in range(3))
    B=P.bernstein((7,7,7))
    assert min(B.values())==0 and sum(c==0 for c in B.values())==zero_count
    print('sign pattern',pat,'coefficients',len(B),'zeros',zero_count,'min',min(B.values()))
print('PASS: all 1024 exact rational Bernstein coefficients nonnegative')
