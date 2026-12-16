from lift69exact import *
import random

def direct(h,m,s,three,H,c,ell,z,b,t,ce):
 q=3*h;k=(3*s+c)*h-1;T=((2*ell+1+6*z)*h-1)//2;e=(ce*h+1)//2
 E=lcm(*H);ram=Ram(H,b,t);f=1;ans=0
 while f<=three:
  for d in divisors(E):
   Q=q*f*d;M=m//(f*d)
   for u in range(1,q):
    if u%3==0:continue
    i=f*d*u;D=k-i
    if D<0:continue
    l,D0=divmod(D,Q);W=(-1)**l*f*(1 if M==1 and l==0 else C(M-2,l))
    if not W:continue
    a=(T-i*e)%(f*q)
    for j in range(a,D0+1,f*q):ans+=W*ram[d][j%d]
  f*=3
 return ans
if __name__=='__main__':
 rng=random.Random(69)
 for _ in range(3000):
  H=rng.choice([(5,),(7,),(11,),(5,5),(5,7),(25,)])
  three=rng.choice([1,3,9]);m=prod(H)*three;h=rng.choice([3,9,27,81]);s=rng.randrange((m-1)//2+1)
  c=rng.choice([1,2]);ell=rng.randrange(3);z=rng.randrange(three);ce=rng.choice([1,3,5])
  if 2*(3*s+c)>=3*m:continue
  b=tuple(rng.randrange(x) for x in H);t=tuple(rng.randrange(x) for x in H)
  d=direct(h,m,s,three,H,c,ell,z,b,t,ce);a=rawcoef(h,terms(m,s,three,lcm(*H),c,ell,z,ce),Ram(H,b,t))
  assert a==d,(h,m,s,three,H,c,ell,z,b,t,ce,a,d)
 print('PASS floor formula direct loop')
