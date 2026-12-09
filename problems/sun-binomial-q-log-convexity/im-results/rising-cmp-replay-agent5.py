"""Independent exact replay of Agent36's integer CMP dispersion lemma, used in the large-scale theorem."""
from fractions import Fraction as F
from math import comb, factorial
import sympy as S
s,d,x,u=S.symbols("s d x u")
for m,N in zip(range(2,8),[2,6,13,22,34,48]):
    T=lambda p:S.expand(((s+d)**m*(d-1)**p-(s-d)**m*(d+1)**p)/2)
    c=S.Rational((m-1)**2,6)
    P=S.Poly(S.expand(s**2*(m*s**(m-1)*d**2-s**m)-(s*s+c)*T(1)+c*T(3)),d)
    assert all(e[0]%2==0 for e,a in P.terms())
    P=S.Poly(sum(a*u**(e[0]//2) for e,a in P.terms()).subs(s,x+N).expand(),u,x)
    assert P.coeff_monomial(u)>0 and all(a>=0 for a in P.coeffs())
    B=lambda j:sum(comb(j,k)**m*(m*(2*k-j)**2-j) for k in range(j+1))
    neg=[j for j in range(1,N) if B(j)<0]
    assert neg==({2:[],3:[],4:[2],5:[2],6:[2,4],7:[2,4,6]}[m])
    b=lambda j:F(B(j),factorial(j)**m)
    D=b(1)
    assert D>0
    for j in [3,5,7]:
        D=b(j)-min(b(j-1),0)**2/(4*D)
        assert D>0
    print(m,"negative degrees",neg)
assert F(5,6)*(F(6,5)+F(2,3))+F(25,36)*F(3,8)==F(523,288)
assert F(1,2)-F(523,1152)==F(53,1152)>0
print("all shifted expansions, finite lists, 24 pivots and curvature constants: PASS")
