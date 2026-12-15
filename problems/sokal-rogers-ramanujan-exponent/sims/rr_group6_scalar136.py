#!/usr/bin/env python3
"""Exact group-6 scalar constants and independently checked slab coverage."""
from fractions import Fraction as F
import json,re,sys
q=F(82,100); R=F(1,2); Rt=F(501,1000); U=8; L=F(458,1000); H=F(462,1000); M=4; sn=F(1,20)
v=F(8,25); eps=F(1,10**11); j0=42
c=F(1)
for j in range(3,j0+1): c*=(1+q)**(j-1)/sum(q**i for i in range(j))
assert c<10**196 and (1+q)*Rt<1
for k in (0,1):
 ratio=(1+q)**j0*Rt**(j0-1)*U*F(j0+1,j0+1-k)
 assert ratio<1
 assert (1 if k==0 else j0)*10**196*Rt**((j0-1)*(j0-2)//2)*U**(j0-k)/(1-ratio)<eps
ratio=(1+q)**3*R**2*v
assert ratio<1 and v+v*v+F(4,3)*R*v**3/(1-ratio)<R and (R/v)**3<4
assert 0<L<H<R and F(1,9)<L/M<1 and sn<=F(1,5)/M
# p in [1,3/2]: (L/M)^p >= (L/M)/3 since L/M>1/9.
def mass(n):
 return sum((H-L)/4*F(1,3)*(L/M)*sn/(4*H)*(R/(L+j*(H-L)/4))**n for j in range(1,5))
assert mass(159)>2
assert F(48,10000)<=((1-q)/(1+q))**2<=((1-F(808,1000))/(1+F(808,1000)))**2<=F(146,10000)
print('SCALAR PASS: tails < 1e-11; sharp-exponent tail cutoff 159')
if len(sys.argv)>1:
 lo,hi=int(sys.argv[1]),int(sys.argv[2]); S=1<<56
 rows=json.load(open(f'/tmp/rr_boundary_quarter_6_{lo}_{hi}.json'))
 assert rows
 cursor=F(lo,1000)
 maxrho=0; maxnorm=0; minre=10*S; minim=10*S; maxmass=0
 for row in rows:
  assert row['group']==6
  m=re.fullmatch(r'BOUNDARY PASS q=(\d+),(\d+) pair=\d+ poles=\d+ d=\d+ nodes=\d+ leaves=\d+ winding=0 critical=(\d+) norm=(\d+) lip=(\d+),(\d+) mass=(\d+),(\d+),(\d+) derivative=(\d+)',row['result'])
  assert m, row['result']
  a,b,rho,norm,lr,li,mr,mi,mn,der=map(int,m.groups())
  assert (a,b)==(row['lo'],row['hi']) and F(a,S)<=cursor<=F(b,S)
  assert F(a,S)>=F(807999,1000000) and F(b,S)<=F(820001,1000000)
  assert F(rho,S)<L and norm<8*S and lr>S and li>0 and mr>S and 5*mi>S and mn<4*S and der>0
  cursor=F(b,S); maxrho=max(maxrho,rho); maxnorm=max(maxnorm,norm); minre=min(minre,mr); minim=min(minim,mi); maxmass=max(maxmass,mn)
 assert cursor>=F(hi,1000)
 print(f'GEOMETRY PASS {lo}..{hi}: {len(rows)} slabs; exact maxima rho={maxrho}, norm={maxnorm}, massnorm={maxmass}; min mass Re={minre}, Im={minim}; denominator={S}')
