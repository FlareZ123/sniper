"""All solid third-band certificate; run alongside affine-third-agent33.py."""
from pathlib import Path
from runpy import run_path
from itertools import product
import sympy as S
B=run_path(str(Path(__file__).with_name('affine-third-agent33.py')))
r,t,a,z=B['r'],B['t'],B['a'],B['z']; M=B['M']; L=a+z
u,v,k,s,j,b=S.symbols('u v k s j b')
F=S.cancel(B['F'].subs({M[i-1]:r*t**i for i in range(1,5)})).subs({r:s,t:t+2*k})
C=(6*a**4+16*a**3*z+15*a**2*z**2+8*a*z**3+2*z**4)/12
R1=lambda c0,sigma: s*a*((2*s-4)*a+(s-3)*z)/(2*L)+s*(s-1)*(s-2)*C/L**3+s*c0*a+L*s*c0*(s/2-1)+L*s*c0**2/2+s*(s-1)*c0*a**2/(2*L)+L*(s+1)*sigma/2
N=k*(t+k-1); c=t+2*k
lower=(N+k+1)*L+(2*k-1)*a
U0=N+k+t+2*(k-1)+1;Uz=N+k;upper=(U0+N)*a+Uz*z
KA=R1(c,0)+a+(k+2)*z-2*s*(R1(c-1/s,(s-1)/s)+k*z)+(s-1)*(2*s-1)*lower
KD=F+k*z*R1(c,0)+k*(k+1)/2*z**2
A6=S.Poly(S.cancel(KA*L**6)+(s-1)*(2*s-1)*j*a*L**6,a,z);D6=S.Poly(S.cancel(KD*L**6),a,z)
Q=[]
for i in range(9):
 cD=D6.coeff_monomial(a**i*z**(8-i))
 ca=A6.coeff_monomial(a**(i-1)*z**(8-i)) if i else S.S(0)
 cz=A6.coeff_monomial(a**i*z**(7-i)) if i<8 else S.S(0)
 for da,dz in product((0,1),repeat=2):
  cc=S.expand(cD+da*(U0+j)*ca.subs(j,j+1)+dz*Uz*cz)
  Q.append((i,da,dz,cc))
count=0
for d,k0,t0,fix_t in ((-1,1,1,None),(-1,1,0,0),(0,1,0,None),(1,1,0,None),(2,1,0,None)):
 for i,da,dz,c in Q:
  cc=S.Poly(S.expand(c.subs(s,2*k+t+d).subs(j,N*b).subs({k:k0+u,t:t0+v if fix_t is None else fix_t})),b)
  assert cc.degree()<=2
  for x in (cc.nth(0),cc.nth(0)+cc.nth(1)/2,cc.nth(0)+cc.nth(1)+cc.nth(2)):
   p=S.Poly(S.expand(x),u,v);assert all(c>=0 for c in p.coeffs()),(d,i,da,dz)
   count+=len(p.terms())
print('Minimizing-prefix operator Bernstein coefficients:',count,flush=True)
count=0
for d,k0,t0 in ((-2,1,2),(-2,2,0),(3,1,0)):
 Q=S.cancel(L**3*(R1(t+2*k,0)+k*z-(2*s-1)*upper)).subs(s,2*k+t+d)
 p=S.Poly(S.expand(Q.subs({k:k0+u,t:t0+v})),a,z,u,v)
 assert all(c>=0 for c in p.coeffs());count+=len(p.terms())
print('One-above-minimum certificates:',count,flush=True)
small=set()
for rr in range(3,6):
 for tt in range(4):
  es=[k0*k0+k0*tt+(rr-k0)*(rr-k0-1)//2 for k0 in range(rr+1)]
  if any(rr-k0<=3 and es[k0]<=min(es)+1 for k0 in range(1,rr+1)):small.add((rr,tt))
assert small=={(3,0),(4,0),(3,1),(4,1),(3,2),(4,2),(4,3),(5,0),(5,1)},small
from math import comb, factorial
from collections import defaultdict
from itertools import permutations
mm=[{(0,0):1}]
for n in range(12):
 p=defaultdict(int)
 for (i,j),c in mm[-1].items():
  for l in range(i+1):
   for e in range(1,l+2):
    p[e,j+i-l]+=c*comb(i,l)*(factorial(l+1)//factorial(e))
 mm.append(dict(p))
mm=[{(n-i,j):c for (i,j),c in m.items()} for n,m in enumerate(mm)]
for rr,tt in sorted(small):
 E=min(k0*k0+k0*tt+(rr-k0)*(rr-k0-1)//2 for k0 in range(rr+1));degree=E+2
 D=defaultdict(int)
 for perm in permutations(range(rr)):
  sign=(-1)**sum(perm[i]>perm[j] for i in range(rr) for j in range(i+1,rr))
  p={(0,0):sign}
  for i,j in enumerate(perm):
   q=defaultdict(int)
   for (d,e),c in p.items():
    for (f,g),v0 in mm[i+j+tt].items():
     if d+f<=degree:q[d+f,e+g]+=c*v0
   p=q
  for (d,e),c in p.items():D[d,e]+=c
 p={e:c for (d,e),c in D.items() if d==degree and c}
 assert all(c>=0 for c in p.values()),(rr,tt,p)
 print('exception',rr,tt,'third coefficient at a=1:',sorted(p.items()),flush=True)
print(len(small),'exceptional solid minors PASS',flush=True)
