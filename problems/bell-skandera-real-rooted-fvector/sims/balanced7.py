"""Exact all-coefficient scan for Bell-Skandera Q5.1, Agent 7.
Base hull/envelopes adapted from Agent 78 balanced78.py; auxiliary certificate new.
Run: python balanced7.py 11 14 [optional_rank]. No floating point decisions.
PASS excludes all violations at the specified normalized degree and rank.
FAIL means surviving necessary conditions only, not a counterexample.
"""
from math import comb,isqrt
from fractions import Fraction as F
from functools import lru_cache
import sys,time

@lru_cache(maxsize=400000)
def tur(n,j,r):
 if j<0 or j>r or j>n:return 0
 if j==0:return 1
 q,s=divmod(n,r)
 return sum(comb(s,k)*comb(r-s,j-k)*(q+1)**k*q**(j-k) for k in range(max(0,j-r+s),min(j,s)+1))
def ffk(a,i,d):
 b=0
 while a and i:
  lo=i;hi=max(i+1,2*i)
  while tur(hi,i,d)<=a:hi*=2
  while hi-lo>1:
   m=(hi+lo)//2
   if tur(m,i,d)<=a:lo=m
   else:hi=m
  a-=tur(lo,i,d);b+=tur(lo,i+1,d);i-=1;d-=1
 return b
def hull(i,d,n):
 a=tur(n,i,d);b=tur(n,i+1,d);yield a,b
 inc={};k=d-i
 for j in range(i-1,0,-1):
  n=n-n//(k+j+1)-1;r=k+j
  for v in range(j-1,n):
   m=v-v//r;da=tur(m,j-1,r-1);db=tur(m,j,r-1);z=F(db,da)
   aa,bb=inc.get(z,(0,0));inc[z]=(aa+da,bb+db)
 for _,(da,db) in sorted(inc.items()):a+=da;b+=db;yield a,b
SCALE=1<<40
@lru_cache(maxsize=200000)
def cap(d,i,S):
 w=F(S-1,d-1);C=min(F(tur(S,i,d)-1),comb(d-1,i)*w**i+comb(d-1,i-1)*w**(i-1))
 q=(2*S+d)//(2*d);T=17719*d//10000+1 if d>=9 else d
 p2=max(T+2*q*S-d*q*q,F(d-1+(S-1)**2,d-1))
 for m in set([max(1,q-1),max(1,q),q+1]):
  z=d-1;lo=0;hi=z
  while lo<hi:
   mid=(lo+hi)//2
   if mid**z*m*m>=z**z:hi=mid
   else:lo=mid+1
  p2=max(p2,2*m*S-d*m*m+(m-1)**2+lo)
 V=F(p2)-F(S*S,d)
 if V>0:
  ds=V/F(d*(d-1));x=isqrt(ds.numerator*SCALE*SCALE//ds.denominator);u=F(S,d)-F(x,SCALE)
  if u<0:return -1
  C=min(C,comb(d,i)*u**(i-1)*(F(S,d)+(i-1)*F(x,SCALE)))
 return C.numerator//C.denominator
def newton_ok(d,i,a,b):return comb(d,i+1)**i*a**(i+1)>=comb(d,i)**(i+1)*b**i
def minroot_ok(d,i,a,b):
 A,E,Z=comb(d-1,i),comb(d-1,i+1),comb(d-1,i-1);lo=SCALE;hi=max(lo+1,2*SCALE);an,ad=a.numerator,a.denominator
 def f(x):return ad*(A*x**i+Z*SCALE*x**(i-1))>=an*SCALE**i
 while not f(hi):hi*=2
 if f(lo):hi=lo
 else:
  while hi-lo>1:
   m=(hi+lo)//2
   if f(m):hi=m
   else:lo=m
 return b.numerator*SCALE**(i+1)<=b.denominator*(E*hi**(i+1)+A*SCALE*hi**i)
def trace_bound_ok(d,i,a,b,S):
 B,D=comb(d,i),comb(d,i+1);AA=a/F(B);bb=b/F(D);mu=F(S,d)
 if AA>mu**i:return False
 target=AA/mu**i;lo=0;hi=SCALE;tn,td=target.numerator,target.denominator;targeti=tn*SCALE**i
 while hi-lo>1:
  x=(hi+lo)//2
  if x**(i-1)*(i*SCALE-(i-1)*x)*td>=targeti:hi=x
  else:lo=x
 t=bb/mu**(i+1)
 return t.numerator*SCALE**(i+1)<=t.denominator*((i+1)*SCALE-i*hi)*hi**i
@lru_cache(maxsize=10000)
def lower(d,i):
 B=comb(d,i);r=min(i,d-i);x=B*B*5**r;y=4**r;v=isqrt(x//y)
 if v*v*y<x:v+=1
 T=17719*d//10000+1 if d>=5 else d
 return max(v,(B*T+d-1)//d) if d>=5 else v

M,H,K=100,1835,39
Q=((1,-1),(1,-2),(1,-3,1),(1,-4,2),(1,-5,6,-1))
E=(34,14,10,4,6)
D=M+sum(e*(len(p)-1) for p,e in zip(Q,E))
def abs_upper(p,L,U,N):
 a=b=p[0];den=1
 for c in p[1:]:
  den*=N;xs=(a*L,a*U,b*L,b*U);a=min(xs)+c*den;b=max(xs)+c*den
 return max(abs(a),abs(b))
def check_interval(L,U,N):
 x=(N+4*U)**M
 for p,e in zip(Q,E):x*=abs_upper(p,L,U,N)**e
 return x*(20*N)**H <= (1<<K)*(20*N+L)**H*N**D
def cert():
 # Tail: each Q has |Q(x)|<=x^degree for x>=24 by direct coefficient bounds.
 # 1+4x<=5x; x^D/(1+x/20)^H is decreasing for x>=24.
 assert D*20 <= (H-D)*24
 assert 5**M*24**D*20**H <= (1<<K)*(20+24)**H
 # verify the direct polynomial bounds by translation x=24+y, all y>=0
 for p in Q:
  m=len(p)-1
  c=[sum(p[m-j]*comb(j,r)*24**(j-r) for j in range(r,m+1)) for r in range(m+1)]
  q=[comb(m,r)*24**(m-r) for r in range(m+1)]
  assert all(0<=a<=b for a,b in zip(c,q))
 todo=[(0,24,1)];n=0;depth=0
 while todo:
  L,U,N=todo.pop()
  if check_interval(L,U,N):n+=1;depth=max(depth,N);continue
  assert N<2**24,(L,U,N)
  mid=L+U;todo.extend(((2*L,mid,2*N),(mid,2*U,2*N)))
 print('AUX CERT',n,depth,flush=True)

def nthceil(num,den,k):
 lo=0;hi=1
 while hi**k*den<num:hi*=2
 while hi-lo>1:
  mid=(lo+hi)//2
  if mid**k*den>=num:hi=mid
  else:lo=mid
 return hi
@lru_cache(maxsize=30000)
def lower_eval(d,i,a,b,S):
 B=comb(d,i);C=comb(d,i+1);ans=1
 for j in range(1,d+1):
  if j<=i:v=nthceil(comb(d,j)**i*a**j,B**j,i)
  elif j==i+1:v=b
  else:
   k=d-i-1;l=d-j;v=nthceil(comb(d,j)**k*b**l,C**l,k)
  if j==1:v=max(v,S)
  ans+=v*4**j
 return ans


@lru_cache(maxsize=10000)
def eval_cap(d,S):
 return nthceil((1<<(K*d))*(20*d+S)**(H*d),(20*d)**(H*d),M)
# ceil is a harmless relaxation of the exact floor upper bound.
def aux_exclude(d,i,a,bb,S):
 return lower_eval(d,i,a,-(-bb.numerator//bb.denominator),S)>eval_cap(d,S)
def scan(d,i):
 B=comb(d,i);D=comb(d,i+1);T=17719*d//10000+1;st=[0]*7;bad=[];t=time.time()
 for n in range(d,3*d*d):
  L=tur(n,i,d);U=tur(n+1,i,d)-1;amin=max(L,lower(d,i));bmin=lower(d,i+1)
  if amin>U:continue
  K=tur(n,i+1,d)+1
  if not newton_ok(d,i,U,K) or not minroot_ok(d,i,F(U),F(K)):continue
  st[0]+=1;hv=list(hull(i,d,n));assert hv[-1][0]==U
  for (x,y),(xx,yy) in zip(hv,hv[1:]):
   l=max(amin,x);r=xx
   if l>r:continue
   slope=F(yy-y,xx-x)
   def blin(a):return F(y+1)+slope*(a-x)
   if blin(r)<bmin:
    def blin(a):return F(bmin)
   bl,br=blin(l),blin(r)
   if not newton_ok(d,i,l,bl) and not newton_ok(d,i,r,br):continue
   if not minroot_ok(d,i,F(l),bl) and not minroot_ok(d,i,F(r),br):continue
   st[1]+=1;rmin=min(bl/l,br/r)*B/D
   smax=int(F(d*r,B)/rmin**(i-1));smin=max(n+1,T)
   for S in range(smin,smax+1):
    cr=min(r,cap(d,i,S))
    if cr<l:continue
    st[2]+=1;z=F(B*S,d)*rmin**(i-1);cl=max(l,-(-z.numerator//z.denominator))
    if cr<cl:continue
    todo=[(cl,cr)]
    while todo:
     p,q=todo.pop();st[3]+=1;bp,bq=blin(p),blin(q)
     if not trace_bound_ok(d,i,F(p),bp,S) and not trace_bound_ok(d,i,F(q),bq,S):continue
     if not minroot_ok(d,i,F(p),bp) and not minroot_ok(d,i,F(q),bq):continue
     if aux_exclude(d,i,p,max(bp,F(bmin)),S):st[4]+=1;continue
     if p==q:
      actual=max(ffk(p,i,d)+1,bmin)
      if not trace_bound_ok(d,i,F(p),F(actual),S) or not minroot_ok(d,i,F(p),F(actual)):continue
      if aux_exclude(d,i,p,F(actual),S):st[5]+=1;continue
      st[6]+=1;bad.append((n,p,actual,S))
      if len(bad)>=10:print('EARLY FAIL',d,i,st,bad,time.time()-t,flush=True);return bad,st
     else:
      mid=(p+q)//2;todo.extend([(mid+1,q),(p,mid)])
 print('PASS' if not bad else 'FAIL',d,i,st,bad[:10],round(time.time()-t,2),flush=True);return bad,st
if __name__=='__main__':
 cert()
 for d in range(int(sys.argv[1]),int(sys.argv[2])+1):
  for i in range(4,d-1):
   if len(sys.argv)>3 and i!=int(sys.argv[3]):continue
   bad,_=scan(d,i)
   if bad:sys.exit(1)
