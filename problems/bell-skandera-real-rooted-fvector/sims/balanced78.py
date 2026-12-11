"""Exact all-length coefficient exclusion for Bell--Skandera Q5.1, d=8..10.
No floating decisions. See accompanying proof for every necessary inequality.
The strict-root test and critical-value brackets adapt A48's check20.py.
"""
from math import comb,isqrt
from fractions import Fraction as F
from functools import lru_cache
import sys,time

@lru_cache(maxsize=300000)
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
 # Relaxed digit ranges (A48). We only need lower bounds, so no nesting proof needed.
 a=tur(n,i,d);b=tur(n,i+1,d)
 yield a,b
 inc={}
 k=d-i
 for j in range(i-1,0,-1):
  n=n-n//(k+j+1)-1;r=k+j
  # include increment from j-1 (empty digit) to j
  for v in range(j-1,n):
   m=v-v//r
   da=tur(m,j-1,r-1);db=tur(m,j,r-1)
   z=F(db,da)
   aa,bb=inc.get(z,(0,0));inc[z]=(aa+da,bb+db)
 for _,(da,db) in sorted(inc.items()):
  a+=da;b+=db;yield a,b

SCALE=1<<40
@lru_cache(maxsize=100000)
def cap(d,i,S):
 # exact upper bound e_i at trace S. Minimum root in (0,1), and variance norm bounds.
 # alpha_min<1: max other roots equal, safe even without irreducibility.
 w=F(S-1,d-1)
 C=min(F(tur(S,i,d)-1),comb(d-1,i)*w**i+comb(d-1,i-1)*w**(i-1))
 # arithmetic shifted square norms. d=8 -> AMGM d, d>=9 -> Smyth
 q=(2*S+d)//(2*d)
 T=17719*d//10000+1 if d>=9 else d
 p2=max(T+2*q*S-d*q*q, F(d-1+(S-1)**2,d-1))
 for m in set([max(1,q-1),max(1,q),q+1]):
  # min root u <1, |u-m|<m. Remaining norm product >= 1/m^2
  z=d-1;lo=0;hi=z
  while lo<hi:
   mid=(lo+hi)//2
   if mid**z*m*m>=z**z:hi=mid
   else:lo=mid+1
  p2=max(p2,2*m*S-d*m*m+(m-1)**2+lo)
 V=F(p2)-F(S*S,d)
 if V>0:
  ds=V/F(d*(d-1));x=isqrt(ds.numerator*SCALE*SCALE//ds.denominator)
  u=F(S,d)-F(x,SCALE)
  # variance bound uses smallest permissible sqrt (upper bound cap)
  if u<0:return -1
  C=min(C,comb(d,i)*u**(i-1)*(F(S,d)+(i-1)*F(x,SCALE)))
 return C.numerator//C.denominator

def newton_ok(d,i,a,b):
 return comb(d,i+1)**i*a**(i+1)>=comb(d,i)**(i+1)*b**i

def minroot_ok(d,i,a,b):
 # b <= E w^(i+1)+A w^i, where A w^i+F w^(i-1)=a.
 # a,b rational; exact necessary via rational bisection (upper bound).
 A,E,Z=comb(d-1,i),comb(d-1,i+1),comb(d-1,i-1)
 lo=SCALE;hi=max(lo+1,2*SCALE)
 an,ad=a.numerator,a.denominator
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
 # Sharp upper envelope b with fixed a_i and trace S via derivative degree i+1.
 B,D=comb(d,i),comb(d,i+1)
 AA=a/F(B);bb=b/F(D);mu=F(S,d)
 if AA>mu**i:return False
 # u in [0,mu], AA=u^(i-1)*(i*mu-(i-1)*u)
 # work with grid u=(S/d)*(x/SCALE); exact. 
 target=AA/mu**i
 lo=0;hi=SCALE
 tn,td=target.numerator,target.denominator
 targeti=tn*SCALE**i
 while hi-lo>1:
  x=(hi+lo)//2
  if x**(i-1)*(i*SCALE-(i-1)*x)*td>=targeti:hi=x
  else:lo=x
 # P <= ((i+1)*mu-i*u)*u^i, increasing for 0<=u<=mu.
 # evaluate at upper grid endpoint.
 t=bb/mu**(i+1)
 return t.numerator*SCALE**(i+1)<=t.denominator*((i+1)*SCALE-i*hi)*hi**i

@lru_cache(maxsize=10000)
def lower(d,i):
 B=comb(d,i);r=min(i,d-i)
 x=B*B*5**r;y=4**r;v=isqrt(x//y)
 if v*v*y<x:v+=1
 T=17719*d//10000+1 if d>=5 else d
 return max(v,(B*T+d-1)//d) if d>=5 else v

def scan(d,rank):
 i=rank;B=comb(d,i);D=comb(d,i+1);k=d-i;T=17719*d//10000+1 if d>=5 else d
 st=[0,0,0,0,0,0,0,0];bad=[]
 for n in range(d,3*d*d):
  L=tur(n,i,d);U=tur(n+1,i,d)-1;amin=max(L,lower(d,i));bmin=lower(d,i+1)
  if amin>U:continue
  # cheap endpoint bounds on b>= leading K+1, then ratio to compute trace cap
  K=tur(n,i+1,d)+1
  if not newton_ok(d,i,U,K) or not minroot_ok(d,i,F(U),F(K)):continue
  st[0]+=1
  hv=list(hull(i,d,n));assert hv[-1][0]==U
  # Each adjacent pair gives a convex affine lower bound on K(a).
  for (x,y),(xx,yy) in zip(hv,hv[1:]):
   l=max(amin,x);r=xx
   if l>r:continue
   slope=F(yy-y,xx-x)
   # max with bmin convex; split if crossing, simpler use affine (or const) below both.
   def blin(a):return F(y+1)+slope*(a-x)
   if blin(r)<bmin:
    def blin(a):return F(bmin)
   bl,br=blin(l),blin(r)
   if not newton_ok(d,i,l,bl) and not newton_ok(d,i,r,br):continue
   if not minroot_ok(d,i,F(l),bl) and not minroot_ok(d,i,F(r),br):continue
   st[1]+=1
   # r=a_(i+1)/a_i (normalized) lower across the affine line (fractional monotone).
   rmin=min(bl/l,br/r)*B/D
   # Newton A_i >= A_1*r^(i-1) -> S <= d A_i/r^(i-1)
   smax=int(F(d*r,B)/rmin**(i-1))
   smin=max(n+1,T)
   if smax<smin:continue
   for S in range(smin,smax+1):
    cr=min(r,cap(d,i,S))
    if cr<l:continue
    st[2]+=1
    cl=l
    # sharpen by trace relation: a >= B*(S/d)*rmin^(i-1)
    t=F(B*S,d)*rmin**(i-1);cl=max(cl,-(-t.numerator//t.denominator))
    if cr<cl:continue
    if not trace_bound_ok(d,i,F(cl),blin(cl),S) and not trace_bound_ok(d,i,F(cr),blin(cr),S):continue
    # Adaptive exact interval. Upper functions convex; strict inequality at endpoints sufficient.
    todo=[(cl,cr)]
    while todo:
     p,q=todo.pop();st[3]+=1
     bp,bq=blin(p),blin(q)
     if not trace_bound_ok(d,i,F(p),bp,S) and not trace_bound_ok(d,i,F(q),bq,S):continue
     if not minroot_ok(d,i,F(p),bp) and not minroot_ok(d,i,F(q),bq):continue
     if p==q:
      actual=max(ffk(p,i,d)+1,bmin)
      if not trace_bound_ok(d,i,F(p),F(actual),S) or not minroot_ok(d,i,F(p),F(actual)):continue
      st[4]+=1;bad.append((n,p,actual,S))
     else:
      mid=(p+q)//2;todo.append((mid+1,q));todo.append((p,mid))
 return bad,st


from math import lcm

@lru_cache(maxsize=200000)
def scales(d,j,k):
 den=lcm(*(comb(d,j+l) for l in range(k+1)))
 return [comb(k,l)*(den//comb(d,j+l)) for l in range(k+1)]

def strictly_real(coeff):
 n=len(coeff)-1
 if n<=1:return True
 if n==2:return coeff[1]*coeff[1]>4*coeff[0]*coeff[2]
 if n==3:
  a,b,c,d=coeff
  return b*b*c*c-4*a*c**3-4*b**3*d-27*a*a*d*d+18*a*b*c*d>0
 l=coeff[0]; a=[1]+[coeff[j]*l**(j-1) for j in range(1,n+1)]
 s=[n]
 for k in range(1,2*n-1):
  s.append(-sum(a[j]*s[k-j] for j in range(1,min(k,n+1))) -(k*a[k] if k<=n else 0))
 M=[[s[i+j] for j in range(n)] for i in range(n)]
 old=1
 for k in range(n-1):
  p=M[k][k]
  if p<=0:return False
  for i in range(k+1,n):
   for j in range(k+1,n):
    z=p*M[i][j]-M[i][k]*M[k][j]; assert z%old==0
    M[i][j]=z//old
  old=p
 return M[-1][-1]>0

def window(d,j,seq):return tuple(x*y for x,y in zip(seq,scales(d,j,len(seq)-1)))

def upper_prev(d,j,x,y):return x*x*j*(d-j)//(y*(j+1)*(d-j+1))
def upper_next(d,j,x,y):return y*y*j*(d-j)//(x*(j+1)*(d-j+1))

def sign_eval_scaled(coeff,x,S):
 h=coeff[0];den=1
 for c in coeff[1:]:den*=S;h=h*x+c*den
 return (h>0)-(h<0)

def interval_eval_scaled(coeff,l,u,S):
 a=b=coeff[0];den=1
 for c in coeff[1:]:
  terms=(a*l,a*u,b*l,b*u);den*=S
  a,b=min(terms)+c*den,max(terms)+c*den
 return a,b,den

def root_brackets(G,S):
 n=len(G)-1
 if n==1:
  x=(-G[1]*S)//G[0];return [(x-1,x+1)]
 D=[(n-k)*c for k,c in enumerate(G[:-1])];bs=root_brackets(D,S)
 if bs is None:return None
 M=2+max(G[1:])//G[0]
 points=[-M*S]+[(l+u)//2 for l,u in bs]+[0];signs=[sign_eval_scaled(G,x,S) for x in points]
 if any(signs[i]*signs[i+1]!=-1 for i in range(n)):return None
 out=[]
 for l,u,sg in zip(points,points[1:],signs):
  while u-l>2:
   m=(l+u)//2;s=sign_eval_scaled(G,m,S)
   if s==0:l,u=m-1,m+1;break
   if s==sg:l=m
   else:u=m
  if out and out[-1][1]>=l:return None
  if sign_eval_scaled(G,l,S)*sign_eval_scaled(G,u,S)!=-1:return None
  out.append((l,u))
 return out

def prefix_bounds(d,seq,lo,hi):
 # append a_(j+1) to full prefix seq, exact critical values
 if hi<lo:return lo,hi
 j=len(seq);ss=scales(d,0,j)
 Q=[x*y for x,y in zip(seq,ss)]+[0];scale=ss[-1]
 G=[(j-k)*c for k,c in enumerate(Q[:-1])];S=1<<32
 intervals=root_brackets(G,S)
 if intervals is None:return lo,hi
 for k,(l,u) in enumerate(intervals,1):
  a,b,den=interval_eval_scaled(Q,l,u,S)
  if (j-k)%2:hi=min(hi,(-a-1)//(den*scale))
  else:lo=max(lo,(-b)//(den*scale)+1)
 return lo,hi

@lru_cache(maxsize=200000)
def lower_prev(d,j,a,S):
 # Necessary e_(j-1) lower bound via trace-conditioned upper envelope on e_j.
 assert j>=3
 lo=lower(d,j-1)-1;hi=cap(d,j-1,S)
 # If cap insufficient, return cap+1.
 if hi<=lo or not trace_bound_ok(d,j-1,F(hi),F(a),S):return hi+1
 while hi-lo>1:
  mid=(lo+hi)//2
  if trace_bound_ok(d,j-1,F(mid),F(a),S):hi=mid
  else:lo=mid
 return hi

def nthceil(n,d,k):
 # ceil (n/d)^(1/k)
 lo=0;hi=1
 while hi**k*d<n:hi*=2
 while hi-lo>1:
  m=(hi+lo)//2
  if m**k*d>=n:hi=m
  else:lo=m
 return hi

def power_sums(seq):
 d=seq[0];ps=[d]
 for k in range(1,len(seq)):
  ps.append(sum((-1)**(j-1)*seq[j]*ps[k-j] for j in range(1,k)) + (-1)**(k-1)*k*seq[k])
 return ps

# Norm of all monic integer polys with small coefficients and degree<=3, also nonmonic.
# q(alpha) nonzero by irreducibility. AMGM: sum q(alpha)^2 >= d.
@lru_cache(maxsize=100)
def norm_tests(d,k,S):
 import itertools
 if k<2:return []
 m=k//2
 if k%2:return []
 q0=S//d
 # shift to near mean; x -> x-q0. Enumerate low degree integer coefficients.
 # No claim of exhaustion required: each tested polynomial gives necessary condition.
 from math import comb
 out=[]
 if m>3:return []
 for co in itertools.product(range(-3,4),repeat=m):
  for ld in (1,2):
   p=list(co)+[ld];q=[sum(p[j]*comb(j,r)*(-q0)**(j-r) for j in range(r,m+1)) for r in range(m+1)]
   a=[sum(q[j]*q[r-j] for j in range(max(0,r-m),min(m,r)+1)) for r in range(2*m+1)]
   out.append(tuple(a))
 return out

def moment_ok(d,seq):
 k=len(seq)-1
 if k<2:return True
 ps=power_sums((d,)+seq[1:]);m=k//2
 # leading principal Gram matrix of degree m, and localizing x for odd k.
 mat=[[ps[i+j+k%2] for j in range(m+1)] for i in range(m+1)]
 old=1
 for j in range(m):
  p=mat[j][j]
  if p<=0:return False
  for a in range(j+1,m+1):
   for b in range(j+1,m+1):
    z=p*mat[a][b]-mat[a][j]*mat[j][b];assert z%old==0;mat[a][b]=z//old
  old=p
 if mat[m][m]<=0:return False
 if k%2==0:
  for w in norm_tests(d,k,seq[1]):
   if sum(x*y for x,y in zip(w,ps))<d:return False
 return True

def test(d,i,limit=1):
 t=time.time();bad,st=scan(d,i);bad=set(bad);groups={}
 for n,a,b,S in bad:groups.setdefault(S,{})[a]=b
 print('SCAN',d,i,len(bad),[(s,len(a)) for s,a in sorted(groups.items())],flush=True)
 stats=[0,0,0,0,0];survivors=[]
 for S,pairs in sorted(groups.items()):
  m=min(pairs);M=max(pairs);Bi=comb(d,i);rmin=min(F(b*Bi,a*comb(d,i+1)) for a,b in pairs.items())
  los={};his={}
  for j in range(2,i):
   Bj=comb(d,j)
   los[j]=max(lower(d,j),nthceil(m**j*Bj**i,Bi**j,i))
   his[j]=min(cap(d,j,S),int(F(M*Bj,Bi)/rmin**(i-j)))
   # Sharp trace condition for minimal possible a_i (via backward recursion lower_prev).
  a=m
  for j in range(i,2,-1):
   a=lower_prev(d,j,a,S);los[j-1]=max(los[j-1],a)
  def recur(seq):
   j=len(seq);stats[0]+=1
   if j==i:
    lo,hi=prefix_bounds(d,seq,m,min(M,upper_next(d,j-1,*seq[-2:])))
    for a in sorted(pairs):
     if a<lo or a>hi:continue
     new=seq+(a,);stats[1]+=1
     if not moment_ok(d,new) or not strictly_real(window(d,0,new)):continue
     L,H=prefix_bounds(d,new,pairs[a],upper_next(d,i,*new[-2:]))
     if L>H:continue
     stats[2]+=1
     for b in range(L,H+1):
      if not moment_ok(d,new+(b,)) or not strictly_real(window(d,0,new+(b,))):continue
      stats[3]+=1;survivors.append(new+(b,));print('PREFIX SURVIVOR',d,i,S,new+(b,),flush=True)
      if len(survivors)>=limit:return True
    return False
   lo,hi=prefix_bounds(d,seq,los[j],min(his[j],upper_next(d,j-1,*seq[-2:])))
   # Necessary a_i max from last pair: A_i<=A_j*(A_j/A_(j-1))^(i-j).
   Bj,Bj1=comb(d,j),comb(d,j-1);prev=seq[-1]
   req=nthceil(m*Bj**(i-j+1)*prev**(i-j),Bi*Bj1**(i-j),i-j+1)
   lo=max(lo,req)
   for v in range(lo,hi+1):
    stats[4]+=1
    new=seq+(v,)
    if not moment_ok(d,new) or not strictly_real(window(d,0,new)):continue
    if recur(new):return True
   return False
  if recur((1,S)):break
 print('FINAL',d,i,st,'pairs',len(bad),'forward',stats,'survivors',len(survivors),'sec',round(time.time()-t,3),flush=True)
 return survivors
if __name__=='__main__':
 for d in range(int(sys.argv[1]),int(sys.argv[2])+1):
  for i in range(3,d-1):
   if len(sys.argv)>3 and i!=int(sys.argv[3]):continue
   if test(d,i):sys.exit(1)
