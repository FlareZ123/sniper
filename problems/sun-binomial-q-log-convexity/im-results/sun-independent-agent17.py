from math import factorial
from sympy.polys.rings import ring
from sympy import QQ
R,h,x=ring('h,x',QQ)
Z,z=ring('z',R.to_domain())
def coeff(P,i):return P.get((i,),R.zero)
def positive(p):return bool(p) and all(v>=0 for v in p.values()) and p.get((0,0),0)>0

def large(kind,shift,extra=0):
 s=x+shift;n=s+h+extra;N=n+1;k=(Z(s)+z)/2;l=(Z(s)-z)/2
 if kind=='F':
  B=lambda k:(N-k)**3*(n-k)**3
  P=N**3*(B(k)+B(l))-2*n**3*(N-k)**3*(N-l)**3
  d=(k*(N-l))**3;b=(l*(N-k))**3
 elif kind=='B':
  B=lambda k:(N-k)**2*(n-k)**2
  A=lambda k:n*(N-k)**2*(n+k)
  C=lambda k:n*N*(n+k)*(n+k+1)
  P=B(k)*C(l)+B(l)*C(k)-2*A(k)*A(l)
  d=k**3*(N-l)**2*(n+l);b=l**3*(N-k)**2*(n+k)
 elif kind=='R':
  B=lambda k:n*N*(n-k)**3*(N-k)**3
  A=lambda k:n**2*N*(N-k)**3*(2*n-k)*(2*n-1-k)
  C=lambda k:n**2*N**2*(2*n+2-k)*(2*n+1-k)*(2*n-k)*(2*n-1-k)
  P=B(k)*C(l)+B(l)*C(k)-2*A(k)*A(l)
  d=k**2*(2*n-1-k)*(N-l)**3;b=l**2*(2*n-1-l)*(N-k)**3
 else: raise ValueError(kind)
 H=z*(d-b)-(d+b)
 Q=-Z(coeff(H,0))*P+Z(coeff(P,0))*H
 J=z*(d-b)*(z*z+2)-3*z*z*(d+b)
 assert all(i[0]%2==0 for p in (P,H,Q,J) for i in p)
 assert not coeff(Q,0) and not coeff(J,0)
 assert all(i[0]<=10 for i in Q) and all(i[0]<=8 for i in J)
 A,B,C,E,F=[coeff(Q,2*j) for j in range(1,6)]
 L0,L1,L2,L3=[coeff(J,2*j+2) for j in range(4)]
 T=E*L1-B*L3
 polys=[L1,A*L1-B*L0]
 if kind=='F':
  polys += [C*L1-B*L2,T]; assert not F
 else:
  polys += [C*L1-B*L2+T*s*s,-T]
  if kind=='R': polys += [F]
  else: assert not F
 assert all(positive(p) for p in polys)
 print('large',kind,shift,extra,'monomial counts',[len(p) for p in polys],flush=True)

U,t=ring('t',QQ)
def choose(v,k):
 r=U.one
 for j in range(k):r*=v-j
 return r/factorial(k)
def direct(v,k,kind):
 return choose(v,k)**3 if kind=='F' else choose(v,k)**2*choose(v+k,k)
def positive1(p):return bool(p) and all(v>=0 for v in p.values()) and p.get((0,),0)>0
def small(kind,stop):
 for s in range(1,stop+1):
  n=t+max(9,s) if kind=='F' else t+s
  p=sum(direct(n-1,k,kind)*direct(n+1,s-k,kind)-direct(n,k,kind)*direct(n,s-k,kind) for k in range(s+1))
  assert positive1(p),(kind,s,p)
 print('small',kind,'degrees',1,stop,'PASS',flush=True)
def rev_norm(v,k):
 num=choose(v,k)**2;den=U.one
 for j in range(k):num*=v-j;den*=2*v-j
 return num,den
def mul(f,g):return f[0]*g[0],f[1]*g[1]
def reverse_small(stop):
 for s in range(stop+1):
  n=t+s+1;ratio=(n*(2*n+1),(n+1)*(2*n-1))
  pos=[];neg=[]
  for k in range(s+1):
   pos.append(mul(ratio,mul(rev_norm(n-1,k),rev_norm(n+1,s-k))))
   neg.append(mul(rev_norm(n,k),rev_norm(n,s-k)))
  terms=[(1,a,b) for a,b in pos]+[(-1,a,b) for a,b in neg]
  den=U.one
  for _,_,b in terms:den*=b
  num=sum(sign*a*den.exquo(b) for sign,a,b in terms)
  assert positive1(num) and positive1(den),(s,num,den)
 print('small R degrees 0..',stop,'PASS',flush=True)
def powers():
 n=t+2;den=2*n*n;a=(n-1)*(n-2);b=n*(n+1);c=n*(n-1);d=2*(n*n-1)
 g=lambda m:a**m+b**m-2*c**m
 p=den**4-d**4-g(4)
 assert positive1(p)
 print('power m=4 base numerator coefficients',sorted(p.items()),flush=True)
 for m in (4,5,6):
  p=den*g(m)-g(m+1)
  assert positive1(p)
  print('g_%d-g_%d numerator coefficients'%(m,m+1),sorted(p.items()),flush=True)
 D=choose(n-1,2)**3+choose(n+1,2)**3-2*choose(n,2)**3+(n*n-1)**3-n**6
 assert D==3*n*(n-1)*(n*n-9*n+6)/4
 assert all(D.evaluate(t,i)<0 for i in range(7))
 print('m=3 threshold obstruction PASS',flush=True)
if __name__=='__main__':
 large('F',15);large('B',7);large('R',6,1)
 small('F',14);small('B',6);reverse_small(5);powers()
