# Finite nonmixed odd-order BGGH gates. Python 3 standard library.
# Exact integer and Fraction arithmetic; run with assertions enabled.
# The analytic reductions and scope are in finite-nonmixed-closure-agent6.md.
from math import isqrt, comb
from functools import lru_cache
from fractions import Fraction
from collections import defaultdict, Counter
F=lambda m:1+(m+1)**2//4
T=lambda s:s*(s+1)//2
@lru_cache(None)
def ds(n):return tuple(i for i in range(1,n+1) if n%i==0)
@lru_cache(None)
def prime(n):return n>1 and len(ds(n))==2
@lru_cache(None)
def ps(n):return tuple(p for p in ds(n) if prime(p))
@lru_cache(None)
def Q(c,b):
 c=max(c,0); assert b>=1
 t,r=divmod(c,b);return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1)
def cap(M,h,m):
 B=min(h-1,(F(m)-1)//(M//h));return isqrt(4*B-1)-1 if B>0 else -1

def mrange(M):
 return range(next(m for m in range(1,M) if 2*F(m)>M+1),isqrt(4*M-5)+1)

def payment(M,h,m,a,z):
 q=M//h;return z>=q or q*F(a)+(h-F(a))*z>=F(m)

def Lcap(h,a,adaptive=True):
 b=min(h//p+1 if p==3 else h//p*isqrt(4*p-5) for p in ps(h))
 if adaptive and h==5 and a==2:b=2
 return b

def credit(h,m,c,a,threshold=8,signed=False,adaptive=True,dedup=True):
 c=max(0,c); sc=lambda b:(b+1)//2 if signed else b
 z=Q(c,sc(Lcap(h,a,adaptive)))
 if dedup:
  for p in ps(h):
   if p!=3 and m<threshold*(p-1):continue
   e=min(c,0 if p==3 and h==3 and a else p-2)
   z=max(z,Q(c-e,sc(h//p))+e)
   if not signed:z=max(z,Q(c,h//p+e))
 return z

def structural(M,m):
 failed=[]
 for h in ds(M):
  if h==1 or h==M:continue
  q=M//h
  for a in range(cap(M,h,m)+1):
   if h%3==0:
    if a>=1 and m-a>=2 and not payment(M,h,m,a,max(1,Q(m-a,h)-2)):failed.append(('E3occupied',h,a))
    if (h>3 or not a) and m-a>=3 and not payment(M,h,m,a,Q(m-a-2,h)):failed.append(('E3triple',h,a))
    if (h>3 or not a) and m-a>=4 and not payment(M,h,m,a,Q(m-a-4,2*h//3)):failed.append(('E3double',h,a))
   for l in ps(h):
    if l<5:continue
    aj=a if h==l else 0
    for L in range(isqrt(4*l-5)+1,min(l,m-aj)+1):
     ts=[t for t in range(1,L//2+1) if t*(L-t)+F(aj)>=l]
     if not ts:failed.append(('depth',h,a,l,L));continue
     t=ts[0];b=min(h//l*L,h//3+1 if h%3==0 else h)
     if not payment(M,h,m,a,Q(m-a-2*t,b)):failed.append(('prime',h,a,l,L,t))
   if h%5==0 and a>=2 and (h!=5 or a==2) and (M//5)*F(2)<F(m):
    b=min(3*h//5,h//3+1 if h%3==0 else h)
    if not payment(M,h,m,a,Q(m-a-2,b)):failed.append(('adapt5',h,a))
   for d0 in (5,4):
    z=credit(h,m,m-a-m//d0,a,threshold=10 if d0==4 else 10000)
    if not payment(M,h,m,a,z):failed.append(('budget',d0,h,a,z))
 return failed


def E9(M,m):
 if M%9:return False
 for a in range(cap(M,9,m)+1):
  g=max(9-F(a),3);t=a+2*g
  if t<=m//4:continue
  for h in ds(M):
   if h==M or h%9:continue
   for ap in range(a,(a if h==9 else cap(M,h,m))+1):
    if not payment(M,h,m,ap,credit(h,m,m-ap-t,ap)):return False
 return True

def rank3bound(M,m):
 R=1
 while M%(3*R)==0 and (m*m-M)*3*R<=M*(m-1):R*=3
 return R

def acap(M,h,m):
 a=cap(M,h,m)
 if prime(h):a=min(a,(isqrt(8*h-15)-1)//2)
 if h==9 and rank3bound(M,m)<9:a=min(a,3)
 return a

def tri(M,m,h,s,a):
 q=M//h;c=s-a;z=credit(h,m,c,a,signed=True)
 if z>=q or a==0:return True
 BB=[]
 for d in ds(h):
  if d==1 or 2**a<=d//2:continue
  r=(d//2).bit_length()
  B=max((d+1)//2,T(r)+1 if prime(d) else 0,r+4 if r>=3 else 0)
  BB.append(h//d*B)
 if not BB:return True
 C=max(F(a),T(a)+1 if prime(h) else 0,a+4 if a>=3 else 0,min(BB))
 if z*C>=T(s)+1:return True
 if not prime(h):return False
 C=max((h+1)//2,T(a)+1,a+4 if a>=3 else 0)
 L=Lcap(h,a)
 for b in range(1,min((L+1)//2,c)+1):
  z=Q(c,b)
  if z>=q:continue
  val=C*z+(min(h-C,b-1)*Q(c-2,b) if b>1 else 0)
  if val<T(s)+1:return False
 return True

def targets(M,m,w,smin=None,endpointI=False):
 k=isqrt(M)
 if smin is None:smin=min(w,m//2-1) if m>=2*k-1 else w
 t=defaultdict(int)
 if M%3==0:t[3]=2+w-smin
 # Full generation for every used descendant, avoid relying on m/2-1 > a.
 for p in ps(M):
  if acap(M,M//p,m)>=smin:t[p]=max(t[p],w-smin+1)
 def require(q,out):
  p=ps(q)[-1];t[p]=max(t[p],out)
 for s in range(max(1,smin),min(k-1,w)+1):
  for h in ds(M):
   if h<5 or h==M or M//h==3:continue
   for a in range(min(s,acap(M,h,m))+1):
    if not tri(M,m,h,s,a):require(M//h,min(s-a+1,M//h-1)+w-s)
 if m>=2*k-1:
  # Envelope for s=k-1 is also necessary at endpoint I.
  for s in range(k-1 if endpointI else k,min(k+1,w)+1):
   if s<smin:continue
   for h in ds(M):
    if h<3 or h==M:continue
    for a in range(min(s,acap(M,h,m))+1):
     L=Lcap(h,a)
     e=max(2,2*((s-a+L-1)//L))
     if e*h<=2*s+2:require(M//h,s-a+1+w-s)
 return dict(t)

def z(M,h,m,s,a):return min(M//h,credit(h,m,s-a,a,signed=True))

def minpair(M,m,H,S,R):
 q=M//H;best=2*q;wit=None
 for h in ds(M):
  if h%H or h==M or M//h==3:continue
  for g in ds(M):
   if g%H or g==M or M//g==3:continue
   for a in range(min(S,acap(M,h,m))+1):
    for b in range(min(R,acap(M,g,m))+1):
     if (h==H and g==H or h==9 and g==9 and rank3bound(M,m)<9) and a+b>cap(M,h,m):continue
     if h==H and a+b>cap(M,g,m):continue
     if g==H and a+b>cap(M,h,m):continue
     zz=h//H*z(M,h,m,S,a)+g//H*z(M,g,m,R,b)
     if zz<best:best=zz;wit=(h,g,a,b)
 return best,wit

def vosperball(M,s,y,lo):
 b=min(y,M-y);alpha=y-lo;rem=M-1;v=0;j=1
 while rem>0:
  n=min(rem,2*s if j==1 else 2*s+2);rem-=n;v+=n*min(j*alpha,b);j+=1
 return v

def Rbound(M,m,p):
 if p==3:return rank3bound(M,m)
 R=1
 while M%(p*R)==0:R*=p
 return R
@lru_cache(None)
def hyp(N,b,k,t):
 if t<0:return Fraction(0)
 if N==0:return Fraction(1)
 lo=max(0,k-(N-b));hi=min(b,k,t)
 if hi<lo:return Fraction(0)
 return Fraction(sum(comb(b,x)*comb(N-b,k-x) for x in range(lo,hi+1)),comb(N,k))
@lru_cache(None)
def worst(m,P,S,O,T):
 N=m-2*P;k=S-P;ans=Fraction(0)
 for j in range(min(P,T-1)+1):
  b=max(0,O-2*j)
  if b>N:continue
  ans=max(ans,hyp(N,b,k,T-j-1))
 return ans

def single(m,P,S,O,T,V):
 N=m-2*P;k=S-P
 for j in range(P+1):
  b=max(0,O-2*j)
  if b>N:continue
  lo=max(0,k-(N-b),T-j);hi=min(k,b,b+j-V)
  if lo>hi:return False
 return True

def split(M,m,S,tar1,tar2):
 R=m-S
 active=[(p,tar1.get(p,0),tar2.get(p,0),(Rbound(M,m,p)-1)//(p-1),m-cap(M,M//p,m)) for p in sorted(tar1.keys()|tar2.keys())]
 for P in range(S+1):
  if len(active)==1 and active[0][3]==1:
   p,T,V,c,O=active[0]
   if single(m,P,S,O,T,V):continue
  prob=sum(c*(worst(m,P,S,O,T)+worst(m,P,R,O,V)) for p,T,V,c,O in active)
  if prob>=1:return P,prob
 return None

def checks():
 fw=[];fp=[];fs=[];cnt=Counter();tar=Counter();mw=0
 for M in range(57,1126,2):
  if prime(M) or (M%3==0 and len(ps(M))>1):continue
  k=isqrt(M);epI=M==k*k+1
  for off in (0,1):
   s=k+off;lo=T(s-1)+1-off;hi=T(s)-1-off
   for y in range(lo,min(hi,M-1)+1):
    cnt['weak']+=1
    if vosperball(M,s,y,lo)>=y*(M-y):fw.append((M,s,y,lo))
  for m in mrange(M):
   if m%2==0 and m==2*k:skews=[0,1]
   elif epI and m==2*k-1:skews=[0,1]
   else:skews=[0]
   for skew in skews:
    S=m//2-skew;R=m-S;ti=targets(M,m,S,endpointI=epI and m==2*k-1);tj=targets(M,m,R,smin=k-1 if epI and m==2*k-1 and skew==1 else None,endpointI=epI and m==2*k-1)
    cnt['split']+=1
    tar.update((p,t) for p,t in ti.items());tar.update((p,t) for p,t in tj.items())
    f=split(M,m,S,ti,tj)
    if f:fs.append((M,m,S,R,ti,tj,f))
    if m in (2*k-1,2*k) and not(epI and m==2*k-1 and skew==1):
     for H in ds(M):
      if H in (1,M):continue
      cnt['pair']+=1;z,wit=minpair(M,m,H,S,R)
      if z<M//H+2:fp.append((M,m,H,S,R,z,wit))
 print('counts',cnt,'targets',tar)
 print('weak bad',len(fw),fw[:200]);print('pair bad',len(fp),fp[:200]);print('split bad',len(fs),fs[:200])
 assert cnt=={'weak':8545,'split':2948,'pair':1320}
 assert fw==[(65,9,43,36),(81,10,53,45)] and not fp and not fs
 assert max(mrange(81))==17 # size 10 weak case is never required
 return fw,fp,fs

def ball(U,c,y,extra=0):
 b=min(y,U-y);alpha=y-F(c-1)-extra
 if alpha<0:return -1
 rem=U-1;v=0;j=1
 while rem>0:
  n=min(2*c,rem);rem-=n;v+=n*min(j*alpha,b);j+=1
 return v

def bcap(M,n,m):
 a=min((n-1)//2,cap(M,3*n,m)-1,isqrt(4*n-5)-1)
 if prime(n):a=min(a,(isqrt(8*n-15)-1)//2)
 return a

def bcred(n,a):return max(F(a),T(a)+1 if prime(n) else 0,a+4 if a>=3 else 0)

def nonfaith(M,m,c,target):
 U=M//3
 for n in ds(U):
  if n==1 or n>=c:continue
  h=3*n;j=(c-1)//n;a=bcap(M,n,m);v=a+j*n
  if n%3==0 and E9(M,m):v=min(v,a+j*n//3+7)
  for l in ps(n):
   if l<5:continue
   v=min(v,a+j*(h//l)*isqrt(4*l-5))
   if m>=8*(l-1):v=min(v,a+j*(h//l)+l-2)
   b=j*(h//l);tt=min(m//4,c-a)
   if b<=0 or tt<0:continue
   u,r=divmod(tt,b);weight=(b-r)*(u*u//4)+r*((u+1)*(u+1)//4)
   if weight>=l-1:v=c-1
  if v<c:continue
  for N in ds(U):
   if N==U or N%n:continue
   q=U//N;ap=min(bcap(M,N,m),c-1)
   if N==n:ap=min(ap,a)
   for aa in range(ap+1):
    z=max(1,Q(c-aa,N)-2)
    if N==n==3:
     if aa!=1 or c!=3*j+1:continue
     b=F(j)
     if j==2:b=4
     if j>=3:b=max(b,j+4)
     z=max(z,3*b-4)
    if z>=q:continue
    Y=N*z+max(1,bcred(N,aa)*max(0,min(ps(q)[0],c-aa+1)-z))
    if Y<target:return (n,N,aa,z,Y,target)
 return None

def ternary():
 bad=[];repairs=[];nbs=[];e9bad=[];n=0
 for M in (81,243,729):
  U=M//3;k=isqrt(M)
  for m in mrange(M):
   if not E9(M,m):e9bad.append((M,m))
   for s in range(max(1,m//2-1),min(k-1,(m+1)//2)+1):
    n+=1;c=s-1;target=(T(s)+2)//2
    for y in range(F(c),target):
     if ball(U,c,y)>=y*(U-y):
      d=c-1;eq=F(d);strong=(eq>U//ps(U)[0] and ball(U,d,eq)<eq*(U-eq) and not nonfaith(M,m,d,eq+1))
      if not strong or ball(U,c,y,1)>=y*(U-y):bad.append((M,m,s,c,y,target,strong))
      else:repairs.append((M,m,s,c,y,target))
    nb=nonfaith(M,m,c,target)
    if nb:nbs.append((M,m,s,c,target,nb))
 print('ternary profiles',n,'E9 unavailable',e9bad,'faithful repaired',len(repairs),repairs[:50],'faithful bad',len(bad),bad[:100],'nonfaith bad',len(nbs),nbs[:100])
 assert n==74 and len(repairs)==3 and not bad and not nbs

from math import gcd
from functools import reduce

def rot(x,a,M):
 return ((x<<a)|(x>>(M-a)))&((1<<M)-1)
def sums(A,M):
 y=1
 for a in range(1,(M+1)//2):
  if a in A:y|=rot(y,a,M)
 return y

def run_shapes(M,s,h):
 # A symmetric proper set containing zero, no full direction coset, <=3 runs.
 q=M//h
 for r in range(s+1):
  if 2*r+1>=h:continue
  C={i*q%M for i in range(-r,r+1)}
  b=s-r
  if not b:
   yield C
   continue
  # Other invariant run is antipodal in H (even length 2b).
  if 2*b<h:
   x=h//2-b+1
   D={i*q%M for i in range(x,x+2*b)}
   if len(C|D)==2*s+1:yield C|D
  if b>=h:continue
  # A single reflected pair of runs, each b consecutive along q.
  for p in range(M):
   D={(p+i*q)%M for i in range(b)}
   A=C|D|{(-a)%M for a in D}
   if len(A)==2*s+1:yield A

def run_test(M,s,lim):
 cnt=Counter();bad=[]
 for h in ds(M):
  if h==1:continue
  q=M//h
  # Cases with full origin direction coset are excluded by proof.
  for A in run_shapes(M,s,h):
   cnt['shapes']+=1
   if reduce(gcd,A,M)!=1:continue
   if len({(a+q)%M for a in A}-A)>3:continue
   cnt['gen_runs']+=1
   D={ (a+b)%M for a in A for b in A }
   if len(D)>4*s+3:continue
   cnt['doubling']+=1
   y=sums(A,M)
   z=y.bit_count()
   if z>lim:continue
   if any(rot(y,M//p,M)==y for p in ps(M)):
    cnt['periodic']+=1;continue
   bad.append((h,z,tuple(sorted(A))))
 print('run',M,s,lim,cnt,'bad',len(bad),bad[:10])
 assert not bad
 return cnt

def endpointI(M):
 k=isqrt(M);s=k-1;N=(M-1)//2
 cnt=0;bad=[];minz=M
 for a in range(2,N-s+1):
  b=a+s-1
  if b>N-1:continue
  A={0}|set(range(a,b+1))|set(range(M-b,M-a+1))
  z=len({(a+b)%M for a in A for b in A});cnt+=1;minz=min(minz,z)
  if z<=4*s+3:bad.append((a,b,z))
 print('I',M,k,s,cnt,'min',minz,'threshold',4*s+3,'bad',bad)
 assert not bad and minz>=4*s+5


if __name__=='__main__':
 failures=[];cnt=0;ordset=set()
 for M in range(57,1126,2):
  if prime(M) or (M%3==0 and len(ps(M))>1):continue
  ordset.add(M)
  for m in mrange(M):
   cnt+=1;f=structural(M,m)
   if f:failures.append((M,m,f))
 print('orders',len(ordset),'rows',cnt,'failed',len(failures))
 assert len(ordset)==187 and cnt==2771 and not failures
 checks();ternary()
 assert vosperball(65,9,43,36)==958 and 958-14<43*(65-43)
 assert run_test(65,9,43)['doubling']==31
 for k,n in ((23,59),(29,71)):assert run_test(k*k+k+1,k,T(k))['doubling']==n
 eps={i:[] for i in (1,2,3)}
 for k in range(7,34):
  for i,M,m in [(1,k*k+1,2*k-1),(2,k*k+k+1,2*k),(3,k*(k+2),2*k+1)]:
   if M in ordset and m in mrange(M):eps[i].append(k)
 assert eps=={1:[8,12,18,22,28,30,32],2:[9,11,18,23,26,29,30,32],3:[11,17,23,29]}
 for k in eps[1]:endpointI(k*k+1)
 print('PASS: all nonmixed composite scalar and endpoint gates, 57<=M<=1125')
