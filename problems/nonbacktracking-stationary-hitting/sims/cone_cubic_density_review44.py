"""A57 density proof replay with independently derived common denominators and scaled rank slack (A44)."""
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
for small in (False, True):
 r,x,y,z=ring('x,y,z',QQ)
 m=r(3) if small else 4+y
 k=x+4 if small else x
 X=4*m+k;b=X-m;a=(b+z)/10;u=X-4;q=b+1;d=u+a+1
 S=X*(a+b);E0=(a+b)*u;E1=d*(b*u+a*q);E=E0+E1
 gi=S*d-b*d-S;go=S*q*d-b*q*d-u*S;i=d-2;cd=q*d-q-u;cn=q*d
 LD=gi*i*cd;LN=S*d*i*cd+X*d*gi*cd+a*cn*gi*i
 AD=d*d*S*S*(S-b)*E
 DL=(d-2)*(S*E-b*d*E0)*S*(S-b)
 AN=d*S*S*(S-b)*E-X*(S-b+a)*S*S*E+b*X*(S-2*b)*E0*d*d*(S-b)
 ZN=DL-AN;EN=LD*AD-LN*AN
 CN=(LN-3*d*gi*cd)*DL-d*gi*cd*ZN-LD*AD
 M=LN*LN;MN=ZN*M-2*d*LD*gi*cd*AD
 CC=b*(S-2*b)*E1*q*d*d+(S-b*d)*(u*S-b*q*d)*E
 RON=S*q*d*CC*cd+b*cn*(S-b*d)*(u-q)*S*E*go
 P=RON*(S-b)*M-3*cn*MN*q*go
 G=((4*b-3*X)*CN+(b-3)*EN)*M-6*b*d*gi*cd*MN
 expected=(450,441) if small else (5620,5665)
 for label,poly,n in [('P',P,expected[0]),('G',G,expected[1])]:
  assert len(poly)==n and poly.get((0,0,0),0)>0 and min(poly.values())>0
  print(small,label,len(poly),'constant',poly[(0,0,0)],flush=True)
