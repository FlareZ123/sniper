from lift69b import *
from itertools import product
from mixed69finite import representatives,mobius
from functools import lru_cache

@lru_cache(None)
def powers_orbit(M):
 out=[];r=3%M
 while r not in out:
  out.append(r);r=3*r%M
 return tuple(out)

@lru_cache(None)
def terms(m,s,three,E,c,ell,z,ce):
 out=[];f=1
 while f<=three:
  for d in divisors(E):
   v=f*d;M=m//v
   for j0 in range(s//v+1):
    B=3*s+c-3*v*j0
    W=(-1)**j0*f*(1 if M==1 else C(M-2,j0))
    if not W:continue
    L=max(0,B-3*v)
    for u0 in [1,2,4,5]:
     A0=2*ell+1+6*z-f*((d*ce*u0)%6)
     for A in range(A0%(6*f),2*B+1,6*f):
      U=min(3*v,B,A,2*B-A)
      if U>L:out.append((d,v,W,L,U,u0,A))
  f*=3
 return tuple(out)

def rawcoef(h,terms,ram):
 tot=0
 for d,v,W,L,U,u0,A in terms:
  j=((A*h-1)*pow(2,-1,d))%d if d>1 else 0
  hit=(U*h-1-v*u0)//(6*v)-(L*h-1-v*u0)//(6*v)
  tot+=W*ram[d][j]*hit
 return tot

def Ram(H,b,t):
 E=lcm(*H);R={}
 for d in divisors(E):
  R[d]=[sum(mobius(d//e)*prod(gcd(e,x) for x in H) for e in divisors(d)
   if all((j*y-z)%gcd(e,x)==0 for x,y,z in zip(H,b,t))) for j in range(d)]
 return R

def coeffdiff(h,ts,ram):
 a,b,c=(rawcoef(h,T,ram) for T in ts)
 return (a-c,b-c)

def power3(x):
 if x<3:return False
 while x%3==0:x//=3
 return x==1

def test(m,s,three,H):
 E=lcm(*H);M=6*three*E;rs=powers_orbit(M);bad=[];nprof=0;nres=0;roots=0
 for c in [1,2]:
  if 2*(3*s+c)>=3*m:continue
  for ell in range(3):
   for z in range(three):
    ts=[terms(m,s,three,E,c,ell,z,ce) for ce in [1,3,5]]
    for b in [(0,)*len(H)]+list(representatives(H)):
     for t in product(*(range(x) for x in H)):
      ram=Ram(H,b,t);nprof+=1
      for r in rs:
       nres+=1;h0=r or M
       p=coeffdiff(h0,ts,ram);q=coeffdiff(h0+M,ts,ram);slope=tuple(y-x for x,y in zip(p,q))
       if not any(slope):
        if not any(p):bad.append((c,ell,z,b,t,r,'identical'))
        continue
       j=next(i for i,v in enumerate(slope) if v)
       if (-p[j])%slope[j]:continue
       l=-p[j]//slope[j]
       if any(x+l*y for x,y in zip(p,slope)):continue
       h=h0+M*l
       if power3(h):
        roots+=1;bad.append((c,ell,z,b,t,r,h))
 return nprof,nres,roots,bad

if __name__=='__main__':
 tot=[0,0,0];allbad=[]
 for m,s in genlift():
  three=1;h=m
  while h%3==0:three*=3;h//=3
  for H in structures(h):
   if C(m-2,s)+C(m-2,s-1)>27*cb2(m,s,H,three):continue
   P,R,B,bad=test(m,s,three,H);tot=[x+y for x,y in zip(tot,[P,R,B])]
   print(m,s,three,H,P,R,'power roots',B,'bad',len(bad),'first',bad[:5],flush=True)
   allbad.extend((m,s,three,H,x) for x in bad)
 assert tot==[1506,7368,0] and not allbad
 print('PASS',tot)
