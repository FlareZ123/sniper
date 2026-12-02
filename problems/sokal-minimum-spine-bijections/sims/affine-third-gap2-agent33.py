"""Unbounded-rank certificate for the no-unit-cut third band."""
from pathlib import Path
exec(Path(__file__).with_name('affine-third-agent33.py').read_text().split('N=S.Poly(num,*M)')[0])
c,k,s,v=S.symbols('c k s v')
F=S.cancel(F.subs({M[j-1]:r*c**j for j in range(1,5)})).subs(r,s)
N=k*(t+k-1);M0=2*k+t-2
U=(2*N+k+M0+1)*a+(N+k)*z
P=S.cancel(lam**6*(F-s*(s+1)*U*(U+3*a+z)))
assert S.denom(P).is_number
count=0
for delta in (-1,0,1,2,3,4,5):
 cc=2*k+t+2 if delta<=4 else s-2
 ss=2*k+t+delta if delta<=4 else 2*k+t+5+h
 q=S.Poly(S.expand(P.subs(c,cc).subs(s,ss).subs({k:1+u,t:v})),a,z,u,v,h)
 assert all(co>=0 for co in q.coeffs())
 count+=len(q.terms());print('delta',delta,'coefs',len(q.terms()))
assert count==2268
q=S.Poly(S.expand(S.cancel(lam**6*(F.subs(c,c+v)-F)).subs(s,4+h)),a,z,c,v,h)
assert all(co>=0 for co in q.coeffs());assert len(q.terms())==360
print('Monotonicity coefficients',len(q.terms()))
