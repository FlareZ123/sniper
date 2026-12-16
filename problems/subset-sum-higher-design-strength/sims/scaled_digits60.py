"""Exact diagnostics of the valuation-layer recurrence for cyclic scaled lines."""
from fractions import Fraction
from math import comb,gcd
from random import Random
from scaled_terminal60 import J,count_residue,raw,vp

def divisors(n):
 return [d for d in range(1,n+1) if n%d==0]

def mu(n):
 s=1;d=2
 while d*d<=n:
  if n%d==0:
   n//=d;s=-s
   if n%d==0:return 0
  d+=1
 return -s if n>1 else s

def modp(v,p):
 v=Fraction(v)
 assert v.denominator%p, (v,p)
 return v.numerator*pow(v.denominator,-1,p)%p

def contrast(h,p,a,d,H,U,X,t):
 if a<=t:return Fraction(0)
 # T_(h*p^a*d)(h*U-1,h*X;h*H*Y) at Y=0 minus mean of v_p(Y)=t.
 m=p**(a-t);ans=Fraction(0)
 for A in range(1-U,U):
  if (X-A)%d:continue
  off=(X-A)//d;R=h*(U-abs(A));par=(U-1-A)%2
  if off%p**a==0:ans+=R//2
  if off%p**t:continue
  z=vp(off//p**t,p,a-t)
  if z==a-t:ans-=count_residue(R,par,m,0)
  else:
   num=count_residue(R,par,p**z,0)-count_residue(R,par,p**(z+1),0)
   ans-=Fraction(num,(p-1)*p**(a-t-z-1))
 return ans

def E(h,p,a,d,H,U,X,t):
 return Fraction(2*p**a,h*p**t)*contrast(h,p,a,d,H,U,X,t)

def pred(p,lam,a,d,U,X,t):
 if a<=t:return 0
 return -J(U,d*p**t,X)+(J(U,d*p**(t+lam),X) if a>t+lam else 0)

def B(N,s):
 return (-1)**s*comb(N-1,s)

def C(p,e,H,U,X,t):
 F=p**e;M=p*F
 return sum(B(H//D,(U-1)//(M*D))*sum(mu(D//d)*d*J(U,d*p**t,X) for d in divisors(D)) for D in divisors(H))

def full_contrast(p,lam,e,H,U,X,t):
 h=p**lam;F=p**e;M=p*F
 val=H*E(h,p,e+1,H,H,U,X,t)
 for g in range(e+1):
  for D in divisors(H):
   R=p**(g+1)*D;N=F*H//(p**g*D)
   for l in range(1,(U-1)//R+1):
    Up=U-l*R
    val+=(-1)**l*comb(N,l)*sum(mu(D//d)*d*(E(h,p,g+1,d,H,Up,X,t)-E(h,p,g,d,H,Up,X,t)) for d in divisors(D))
 return val

if __name__=='__main__':
 rng=Random(6014);direct=0;local=0;period=0;lucas=0;rec=0;reduced=0
 for _ in range(2000):
  p=rng.choice([3,5,7,11,13]);lam=rng.randrange(1,5);h=p**lam;a=rng.randrange(1,6);t=rng.randrange(a)
  H=rng.choice([d for d in range(3,30,2) if d%p]);d=rng.choice(divisors(H));U=rng.randrange(1,50);X=rng.randrange(0,10000)
  z=E(h,p,a,d,H,U,X,t);assert modp(z,p)==pred(p,lam,a,d,U,X,t)%p
  local+=1
  if h*U<=10000 and p**a<=300 and h*U<h*p**a*d:
   m=h*p**a*d;k=h*U-1
   val=raw(m,k,h*X,0)-Fraction(sum(raw(m,k,h*X,h*H*(p**t)*Y) for Y in range(p**(a-t)) if Y%p),(p-1)*p**(a-t-1))
   assert val==contrast(h,p,a,d,H,U,X,t),(p,lam,a,d,U,X,t,val,contrast(h,p,a,d,H,U,X,t))
   direct+=1
  v=rng.randrange(4);b=d*p**v;V=rng.randrange(1,100);l=rng.randrange(1,10)
  assert (J(V+b*l,b,X)-J(V,b,X))*b==(V+b*l)**2-V**2
  period+=1
 for _ in range(500):
  p=rng.choice([3,5,7,11]);lam=rng.randrange(1,4);e=rng.randrange(3);H=rng.choice([d for d in range(3,20,2) if d%p]);M=p**(e+1)
  U=rng.randrange(1,min(100,(M*H+1)//2)+1);X=rng.randrange(M*H)
  for t in range(e+1):
   val=full_contrast(p,lam,e,H,U,X,t)
   expected=-C(p,e,H,U,X,t)+(C(p,e,H,U,X,t+lam) if t+lam<=e else 0)
   assert modp(val,p)==expected%p,(p,lam,e,H,U,X,t,val,expected)
   rec+=1
  for D in divisors(H):
   for g in range(e+1):
    s=(U-1)//(p**(g+1)*D)
    assert (B(p**(e-g)*H//D,s)-B(H//D,(U-1)//(M*D)))%p==0
    lucas+=1
  if U%H==0 and H<p and U%p:
   assert C(p,e,H,U,X,0)%p;reduced+=1
 print('PASS local',local,'raw',direct,'periodization',period,'Lucas',lucas,'recurrences',rec,'H<p examples',reduced)
