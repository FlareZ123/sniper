from math import isqrt
from collections import defaultdict
F=lambda a: 1+(a+1)**2//4
def Q(c,b):
 c=max(c,0); t,r=divmod(c,b)
 return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1)
def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def ceildiv(x,y):return -(-x//y)
def primes(h):return [p for p in range(3,h+1,2) if h%p==0 and prime(p)]
def basecap(h,a,adaptive=True):
 if adaptive and h==5 and a==2:return 2
 return min(h//3+1 if p==3 else h//p*isqrt(4*p-5) for p in primes(h))
def budget_z(h,a,m,den,adaptive=True):
 c=max(0,m-a-m//den); z=Q(c,basecap(h,a,adaptive))
 for l in primes(h):
  if l!=3 and (den==5 or m<10*(l-1)):continue
  e=min(c,0 if h==3 and a else 1) if l==3 else min(c,l-2)
  z=max(z,Q(c-e,h//l)+e,Q(c,h//l+e))
 return z
# m - a - floor(m/den), or m - d for E3/adaptive.
# Generic lower z >= 1 + (num*m/den - d)^2/(4*b) + (num*m/den-d)/2 + e.
def tail_start(h,a,num,den,b,d,e,mstart):
 A=h*num*num-b*den*den
 B=2*b*h*num*den-2*h*num*d*den-2*b*den*den
 C=h*d*d*den*den-2*b*h*d*den*den+4*b*den*den*(h*(1+e)+F(a))-5*b*den*den
 if A<0 or (A==0 and (B<0 or (B==0 and C<0))):return None
 m0=max(mstart,1,ceildiv(d*den,num))
 while 2*A*m0+B<0 or A*m0*m0+B*m0+C<0:m0+=1
 return m0
stats=defaultdict(lambda:[0,0,0,0,10**18,0]); badrows=[]; nonfull=[]
def check(tag,h,a,mstart,m0,zfun,extra=lambda m:10**99):
 assert m0 is not None and m0<=60
 s=stats[tag];s[0]+=1;s[5]=max(s[5],m0)
 for m in range(max(mstart,1),m0):
  s[1]+=1;z=zfun(m)
  lo=max(3,ceildiv(57,h),F(m-1)//h+1,z+1)
  q=lo+(lo%2==0) if h%3==0 else 6*((lo+2)//6)+3
  hi=min((2*F(m)-2)//h,(F(m)-1)//F(a),extra(m))
  if q>hi:continue
  s[2]+=1; margin=q*F(a)+(h-F(a))*z-F(m);s[4]=min(s[4],margin)
  nonfull.append((tag,h,a,m,q,z,hi,margin))
  if margin<0:s[3]+=1;badrows.append((tag,h,a,m,q,z,hi,margin))
for h in range(3,81,2):
 for a in range(isqrt(4*h-5)):
  assert F(a)<h
  if h%3==0:
   for tag,off,b,e,condition,mstart in [('E3-occupied',0,h,-2,a>=1,a+2),('E3-triple',2,h,0,h!=3 or a==0,a+3),('E3-doubles',4,2*h//3,0,h!=3 or a==0,a+4)]:
    if condition:
     d=a+off; m0=tail_start(h,a,1,1,b,d,e,mstart)
     check(tag,h,a,mstart,m0,lambda m:max(1,Q(m-d,b)+e))
  if h%5==0 and a>=2 and (h!=5 or a==2):
   b=3*h//5
   if h%3==0:b=min(b,h//3+1)
   d=a+2;m0=tail_start(h,a,1,1,b,d,0,1)
   check('adaptive-five',h,a,1,m0,lambda m:Q(m-d,b),lambda m:5*(F(m)-1)//(3*h))
  for den in (5,4):
   modes=[(basecap(h,a),a,0,1)]
   for l in primes(h):
    if den==5 and l!=3:continue
    e=(0 if h==3 and a else 1) if l==3 else l-2
    modes.append((h//l,a+e,e,1 if l==3 else 10*(l-1)))
   m0=min(v for b,d,e,ms in modes if (v:=tail_start(h,a,den-1,den,b,d,e,ms)) is not None)
   check('budget-'+str(den),h,a,1,m0,lambda m:budget_z(h,a,m,den))
print(dict(stats));print('bad',len(badrows),badrows[:20]);print('nonfull',len(nonfull));print('maxM',max((h*q for _,h,a,m,q,z,hi,margin in nonfull),default=0))
assert not badrows
assert sum(s[0] for s in stats.values())==1376
assert sum(s[1] for s in stats.values())==8691
assert len(nonfull)==251
