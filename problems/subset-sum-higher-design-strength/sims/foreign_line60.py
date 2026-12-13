"""Exact arithmetic remainder for all cyclic generating two-deletion singleton cases.
The unbounded part is the foreign-line projection and cotangent argument in the proof.
"""
from math import comb, gcd
from fractions import Fraction
from random import Random
from top_digit60 import div, factors, prime, theta_R
from scaled_digits60 import mu

def delta(d,b,y):
 if d==1:return 0
 b%=d
 i=((-1-b*(1+y))*pow(2,-1,d))%d
 return int(i>=d-b)

def B(H,s,D):return (-1)**(s//D)*comb(H//D-1,s//D)

def vector(H,s,p):
 vals=[0]*H
 ds=div(H)
 for d in ds[1:]:
  C=d*sum(mu(D//d)*B(H,s,D) for D in ds if D%d==0)
  if not C:continue
  f=[sum(delta(d,p*j,y) for j in range(1,s%d+1)) for y in range(d)]
  for y in range(H):vals[y]+=C*f[y%d]
 return vals

def tri(d,k,x,y):
 inv=pow(2,-1,d) if d>1 else 0
 ans=0
 for r in range(1,k+1):
  i=((k-r+x-r*y)*inv)%d
  ans+=max(0,1+(k-r-i)//d)
 return ans

def line_raw(n,k,x,y0,p,H):
 # Original signed Fourier triangle formula summed over a whole CRT line,
 # divided by p. p-divisible-order top Ramanujan factors have a p factor;
 # p-free terms are constant on the line. This evaluates the division exactly.
 ans=0
 for Q in div(n):
  for l in range(k//Q+1):
   K=k-Q*l
   if K<=0:continue
   weight=(-1)**l*comb(n//Q,l)
   for d in div(Q):
    z=mu(Q//d)*d
    if not z:continue
    if d%p:ans+=weight*z*tri(d,K,x,y0)
    else:ans+=weight*(z//p)*sum(tri(d,K,x,y0+H*Y) for Y in range(p))
 return ans

def audit():
 rng=Random(6016);local=full=0
 for _ in range(300):
  H=rng.randrange(3,40,2);p=rng.choice([z for z in range(3,24,2) if prime(z) and H%z])
  d=rng.choice(div(H));u=H*rng.randrange(1,p//2+1);x=H*rng.randrange(p)
  y,z=rng.randrange(H),rng.randrange(H)
  # Direct raw triangle comparisons for a single Ramanujan modulus.
  assert tri(d,u-1,x,y)*d==(u*u-u)//2
  lhs=d*sum(tri(p*d,u-1,x,y+H*Y)-tri(p*d,u-1,x,z+H*Y) for Y in range(p))
  rhs=d*sum(delta(d,p*j,y)-delta(d,p*j,z) for j in range(1,(u-1)//p+1))
  assert (lhs-rhs)%p==0,(H,p,d,u,x,y,z,lhs,rhs)
  local+=1
  if _<100:
   v=vector(H,(u-1)//p,p)
   lhs=line_raw(p*H,u-1,x,y,p,H)-line_raw(p*H,u-1,x,z,p,H)
   assert (lhs-v[y]+v[z])%p==0,(H,p,u,x,y,z,lhs,v[y],v[z])
   full+=1
 print('raw local/full audits',local,full,flush=True)

def first_margin(m,s,p):
 # A30's coarse strict inequality suffices at all k<p(s+1).
 return comb(m-2,s-1)**2>49*m*p*p*(s+1)**2*comb(m//3,s//3)**2

def sharp(n,k,p):
 E=p
 while n%(E*p)==0:E*=p
 F=E//p;H=n//E;m=n//p;s=k//p
 tau=1
 while F>1:tau+=1;F//=p
 T,R=theta_R(H);R*=Fraction(p+1,p-1)
 alpha=Fraction(1,p-1) if all(a==1 for _,a in factors(n)) else 0
 V=comb(m//3,s//3)
 return comb(m-2,s-1)>k*V*(tau*T-1)+2*k*R/(1-alpha)

def certificate():
 generic=0
 for m in range(31,123,2):
  for s in range(7,(m-1)//2+1):
   assert first_margin(m,s,m),(m,s)
   generic+=1
 print('generic margins m=31..121:',generic,flush=True)
 small=0
 # If a prime r<=m=n/r has m<31 and largest P>=23, then
 # n=P*r (P=23,29, 15<r<P prime) or n=23*25,23*27.
 ns=[P*r for P in (23,29) for r in range(17,P,2) if prime(r)]+[23*25,23*27]
 for n in ns:
  P=max(r for r,a in factors(n))
  for k in range(7*P+1,(n-3)//2+1):
   for r,a in factors(n):
    m=n//r
    if r>m or m>=31:continue
    assert sharp(n,k,r),(n,k,r)
    small+=1
 print('small first-digit exact margins:',small,flush=True)
 pairs=trial=0;bad=[]
 for H in range(15,1201,2):
  omega=len(factors(H))
  for s in range(7,(H-1)//2+1):
   pairs+=1
   M=3*2**(omega-1)*s
   if first_margin(H,s,M):continue
   bad.append((H,s,M))
   for p in range(max(H+2,23),M+1,2):
    if not prime(p) or first_margin(H,s,p):continue
    vals=vector(H,s,p)
    assert len({vals[y]%p for y in range(H) if y not in (1,H-1)})>1,(H,s,p)
    trial+=1
 print('foreign overlap pairs',pairs,'coarse exceptions',len(bad),'exact modular exclusions',trial,flush=True)
 print('exception table',bad,flush=True)
 assert len(bad)==19 and trial==40

if __name__=='__main__':
 audit();certificate()
