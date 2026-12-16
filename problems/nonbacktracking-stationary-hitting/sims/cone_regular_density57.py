"""Exact generalized density certificate (Agent57), no floating point."""
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
import sys
r,x,y,z=ring('x,y,z',QQ)
f,m0=map(int,sys.argv[1:3])
m=m0+y; X=(f+1)*m+x; b=X-m; a=b/(1+f*f)+z
u=X-1-f; q=b+1; d=u+a+1
S=X*(a+b); E0=(a+b)*u; E1=d*(b*u+a*q); E=E0+E1
GiD=S*d-b*d-S; GoD=S*q*d-b*q*d-u*S; ciD=d-2; cD=q*d-q-u; cN=q*d
LD=GiD*ciD*cD; LN=S*d*ciD*cD+X*d*GiD*cD+a*cN*GiD*ciD
AD=d*d*S*S*(S-b)*E
DL=(d-2)*(S*E-b*d*E0)*S*(S-b)
AN=d*S*S*(S-b)*E-X*(S-b+a)*S*S*E+b*X*(S-2*b)*E0*d*d*(S-b)
ZN=DL-AN; EN=LD*AD-LN*AN
CN=(LN-f*d*GiD*cD)*DL-d*GiD*cD*ZN-LD*AD
M=LN*LN; MN=ZN*M-(f-1)*d*LD*GiD*cD*AD
CC=b*(S-2*b)*E1*q*d*d+(S-b*d)*(u*S-b*q*d)*E
RON=S*q*d*CC*cD+b*cN*(S-b*d)*(u-q)*S*E*GoD
P=RON*(S-b)*M-f*cN*MN*q*GoD
G=(((f+1)*b-f*X)*CN+(b-f)*EN)*M-f*(f-1)*b*d*GiD*cD*MN
for name,p in [('pos',P),('density',G)]:
    vals=list(p.values()); print(name,'terms',len(vals),'const',p.get((0,0,0),0),'min',min(vals))
    assert min(vals)>0 and p.get((0,0,0),0)>0
assert len(P)==5620 and len(G)==5665
print('PASS',f,m0)
