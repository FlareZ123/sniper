"""Exact centered-power-sum comparison for the third bulk coefficient."""
from pathlib import Path
exec(Path(__file__).with_name('affine-third-agent33.py').read_text().split('N=S.Poly(num,*M)')[0])
c,V2,V3,V4=S.symbols('c V2 V3 V4')
F0=S.cancel(F.subs({M[j-1]:r*c**j for j in range(1,5)}))
V=[r,0,V2,V3,V4]
centered=S.Poly(S.expand(num.subs({M[j-1]:sum(S.binomial(j,k)*c**(j-k)*V[k] for k in range(j+1)) for j in range(1,5)})),V2,V3,V4)
assert set(centered.monoms())=={(0,0,0),(1,0,0),(0,1,0),(2,0,0),(0,0,1)}
assert S.cancel(centered.coeff_monomial(1)/den-F0)==0
C2=S.cancel(centered.coeff_monomial(V2)/den)
C3=z*(2*a+z)*(r+1)*(r+2)/12
C4=lam**2*r*(r+1)/24
assert S.cancel(centered.coeff_monomial(V3)/den+C3)==0
assert S.cancel(centered.coeff_monomial(V4)/den+C4)==0
assert S.cancel(centered.coeff_monomial(V2**2)/den-3*C4)==0
for P in (S.cancel(lam**2*(C2-C3*(r-1)*c)), S.cancel(lam**2*(2*C2-3*C3*(r-2)*c))):
 assert S.denom(P).is_number
 pol=S.Poly(S.expand(P.subs(r,4+h)),a,z,c,h)
 assert all(co>=0 for co in pol.coeffs());assert len(pol.terms())==59
 print('Unbounded-rank comparison terms',len(pol.terms()))
for rr in (2,3):
 P=S.cancel((lam**min(rr-1,2)*(2*C2-3*C3*(r-2)*c)).subs({r:rr,c:1+h}))
 assert S.denom(P).is_number
 pol=S.Poly(S.expand(P),a,z,h)
 assert all(co>=0 for co in pol.coeffs())
 print('Small-rank comparison',rr,len(pol.terms()))
