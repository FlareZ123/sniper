"""Independent exact scalar terminal checks for X44/X248 (A44, #5749)."""
from cone_cubic_crt_gate44 import data, vp, residue, F
def terms(T):
 d=data(T); X,b,a,Y,g,v0=T
 s,ds,K,ci,co,c,L,lam,C0,Go,go,U,W,cross,Q,delta,zeta,A=[d[k] for k in ('s','ds','K','ci','co','c','L','lam','C0','Go','go','U','W','cross','Q','delta','zeta','A')]
 zmax=s+ci/L**2; eps=1-L*A; ro=(Go+b*c)*cross-b*c*U
 assert ro>3*c*zmax
 q0=1-(1-F(2,X))*ds/s-(1-F(2*b,X))*K*a/s
 if X==44:
  p=37
  assert [vp(k,p) for k in (go,co,c,ci,lam,W,cross)]==[-1,0,0,0,1,0,0]
  assert all(vp(d[k],p)>=0 for k in ('D','U','Q'))
  kap=residue(lam/p,p)*residue(p*go,p)*pow(residue(c,p),-2,p)%p
  assert kap==3
  mass=(X*C0+eps)/(b*c); upper=(ro+3*c*zmax+co*mass)/go
  low=(C0-3*ci*zmax)/(c*upper)
  assert low>162
  full=(s/9-(1-F(50,9*X))*ds)*F(9,2)/(K*(4-F(5*b,X))**2)
  assert full<96 and 2*a+2*188-Y==106
  print('X44: residue 3, contrast >162, full >=106 and <96')
 else:
  p=23;M=p*p
  assert [vp(k,p) for k in (go,co,c,ci,lam,W,cross)]==[-2,0,-1,0,0,0,0]
  assert all(vp(d[k],p)==0 for k in ('D','U','Q'))
  beta=c*c/go
  assert [residue(k,M) for k in (beta,ci/beta,lam/beta,a-lam/beta)]==[151,137,279,411]
  upper=(ro+3*c*zmax)/(Go+b*c)
  low=(C0-ci*delta+lam*ci/L**2-2*ci*zmax+lam*(1-2*q0)*s)/(c*upper)
  assert low>144
  q=928;alpha=F(21,25);gamma=F(3,10);r=co*v0/go
  P=q*F(39,31)**2+2*(a-q)*F(8,31)**2
  N=(Y-2*a+q)*F(23,31)**2
  energy=ds/s*(2-F(4,X))+(c*c/(L**2*s*go))*((2*alpha-alpha**2)*P+(2*gamma-gamma**2-2*r*alpha*gamma)*N)
  assert energy>F(2001,1000)
  assert 3*a-(411+2*548)>Y-a
  assert 6*a-6*411-4*392-2*137-(Y-376)==96
  print('X248: canonical residues 151,137,279,411; edge contrast >144; nonedge energy >2.001; six-window gap 96')
if __name__=='__main__':
 terms((44,19,855,1980,1551,428));terms((248,92,1219,3286,2820,465))
