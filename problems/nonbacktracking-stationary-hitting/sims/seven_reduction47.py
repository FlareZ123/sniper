"""Exact degree-seven local upper bounds. Python 3, standard library only."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import lcm

C=F(7133687,57751344); L=F(1210499,8250192); EPS=F(1,10000)
E=(F(15,52),F(1,8),F(27,452),F(1,44),F(3,548),F(0))
A=lambda s,k:(C+F(1,7))*s+L*(k-2)-1
W=lambda B,Z:tuple(F(2,z)-F(2,B+z%2) for z in range(2,Z+1))
def feasible(s,k):
 return s>=3 and (s-k)%2==0 and 0<=k<=5*s and 7*s-k<=s*(s-1)
def cut(t,j,z):
 return t>=1 and 0<=j<=5*t and (t-j-z)%2==0 and t*(8-t)-j<=z and 7*t-j-z>=2*(t-1)
def cuts(s,k,z):
 return [(t,j) for t in range(1,s) for j in range(max(0,k-5*(s-t)),min(k,5*t)+1) if cut(t,j,z) and cut(s-t,k-j,z)]
def mincut(s,k): return min(z for z in range(2,8) if cuts(s,k,z))
def cap(s,k):
 z=mincut(s,k);m=(7*s-k)//2;h=min(s-1,3*((s+k+2)//8)-1)
 return min(F(h,h+1),F(m-1,m-1+(z-1)**2),F(2,max(2,16-s-k)))
def chord(s,k,U): return (F(1,4)+U)*(s-1)-U*((7*s-k)//2)/4
def base(s,k,B=6): return F(2*(s-1),B)-F(max(0,s-k),B*(B+1))
def paritybase(s,k,z): return F(2*(s-1),z)-(F(max(0,s-k),z*(z+1)) if z%2==0 else 0)
def smallforest(s,k):
 def lb(t):
  vals=[]
  for j in range(max(0,k-5*(s-t)),min(k,5*t)+1):
   b=max(2,t*(8-t)-j,(s-t)*(8-(s-t))-(k-j));vals.append(b+(t-j-b)%2)
  return min(vals)
 b=min([7]+[lb(t) for t in range(2,s//2+1)])
 dp=[F(0)]*(k+1)
 for h in range(1,k+1):
  dp[h]=max(dp[h-1],max((dp[h-j]+max(F(0),F(2,7-j)-F(2,b)) for j in range(1,min(5,h)+1)),default=F(0)))
 return F(2*(s-1),b)+dp[k]
def initial(s,k):
 return min(chord(s,k,F(1))+base(s,k)+max(F(0),F(s,12)+F(k,6)-F(4,5)),chord(s,k,cap(s,k))+min(smallforest(s,k),paritybase(s,k,mincut(s,k))),2*(s-1))
def boundary(t,j,a):
 r=sum(a);u=sum((i+2)*x for i,x in enumerate(a));lo=max(2,t*(8-t)-j,r)
 if not r or (t-j-u)%2:return None
 if r==1:lo=max(lo,u)
 lo+=(u-lo)%2
 if t==1:
  lo=7-j
  if lo<r or u-lo<2*(r-1):return None
 if lo>min(u,7*t-j-2*(t-1)):return None
 return lo
def reserve(t,j,a):
 lo=boundary(t,j,a)
 if lo is None:return None
 left=lo-sum(a);res=F(0)
 for i in reversed(range(len(a))):
  q=min(left,(i+1)*a[i]);res+=E[i]*q/2;left-=q
 assert left==0
 return res
def comp(r,n):
 if n==1:yield (r,);return
 for i in range(r+1):
  for tail in comp(r-i,n-1):yield (i,)+tail

def verify_local():
 # R across contracted cut, using adjugate of grounded 3x3 matrix.
 for z in range(2,8):
  vals=[]
  for x in range(z):
   for y in range(z-x):
    a=6-x;b=y;h=7+z-2-2*x
    det=48*h-7*a*a-7*b*b-2*a*b
    if det>0:vals.append(F(12*h-(a+b)**2,det))
  assert vals and min(vals)>=F(1,4)+E[z-2],(z,min(vals))
  if z<7:assert min(vals)==F(1,4)+E[z-2]
 n=0
 for t,j,r in product(range(1,9),range(5),range(1,11)):
  if j>5*t:continue
  for a in comp(r,4):
   v=reserve(t,j,a)
   if v is None:continue
   n+=1
   assert sum(w*x/2 for w,x in zip(W(6,5),a))-v<=F(t,12)+F(j,6)+F(2,5)*(r-2),(t,j,a)
 for t,j,r in [(9,0,1),(1,5,1),(1,0,11)]:assert F(t,12)+F(j,6)+F(r,15)-F(4,5)>=0
 for s,k in [(48,1),(3,12),(49,0)]:
  assert F(s,12)+F(k,6)>=F(4,5)
  # The affine expression, not floor m, controls the tail.
 aa=3*(C+F(1,7)-EPS)-F(3,8)-F(1,3)+F(1,42)-F(1,12)
 bb=3*L-F(1,8)-F(1,42)-F(1,6)
 assert aa>0 and bb>0
 const=-6*L-3+F(5,4)+F(1,3)+F(4,5)
 for s,k in [(48,1),(3,12),(49,0)]:assert aa*s+bb*k+const>=0
 print('local tuples',n,'tail slopes',aa,bb,'PASS',flush=True)

def tree(s,k,wts,nontrivial=False):
 n=len(wts);den=lcm(*[w.denominator for w in wts],*[(e/2).denominator for e in E[:n]])
 ww=tuple(int(den*w) for w in wts)
 sh=[[x for x in cuts(s,k,p) if not nontrivial or 2<=x[0]<=s-2] for p in range(2,n+2)];sets=[set(x) for x in sh]
 cp=[min((t+2*j for t,j in x),default=1000000) for x in sh];cz=[min((t for t,j in x),default=1000000) for x in sh]
 def counts(R,Q,i=0):
  if i==n:yield ();return
  for x in range(min(R//cz[i],Q//cp[i])+1):
   for tail in counts(R-cz[i]*x,Q-cp[i]*x,i+1):yield (x,)+tail
 typed=[[] for _ in range(n+1)]
 for t in range(1,s):
  for j in range(max(0,k-5*(s-t)),min(k,5*t)+1):
   for a in counts(s-t,s-t+2*(k-j)):
    res=reserve(t,j,a)
    if res is None:continue
    if sum(a)==1 and (t,j) not in sets[next(i for i,x in enumerate(a) if x)]:continue
    for p in range(n+1):
     if p and not a[p-1]:continue
     ch=tuple(x-int(i==p-1) for i,x in enumerate(a));w=0 if not p else ww[p-1]
     typed[p].append((t,j,ch,w-int(den*res),w))
 def best(old,new):return new if old is None else tuple(max(a,b) for a,b in zip(old,new))
 def plus(a,b):return tuple(x+y for x,y in zip(a,b))
 @lru_cache(None)
 def node(S,K,p):
  if p and (S,K) not in sets[p-1]:return None
  ans=None
  for t,j,ch,v,w in typed[p]:
   if t>S or j>K:continue
   rr=forest(S-t,K-j,ch)
   if rr is not None:ans=best(ans,plus(rr,(v,w)))
  return ans
 @lru_cache(None)
 def forest(S,K,ch):
  if S<0 or K<0 or K>5*S or sum(a*b for a,b in zip(ch,cp))>S+2*K or sum(a*b for a,b in zip(ch,cz))>S:return None
  r=sum(ch)
  if not r:return (0,0) if S==K==0 else None
  p=next(i for i,x in enumerate(ch) if x)
  if r==1:return node(S,K,p+1)
  nc=tuple(x-int(i==p) for i,x in enumerate(ch));ans=None
  for t,j in sh[p]:
   if t>S-r+1 or j>K:continue
   x=node(t,j,p+1)
   if x is None:continue
   y=forest(S-t,K-j,nc)
   if y is not None:ans=best(ans,plus(x,y))
  return ans
 x=node(s,k,0)
 return tuple(max(F(0),F(q,den)) for q in x) if x is not None else (F(0),F(0))

def seriesmax(s,k,U):
 def rup(t,j):
  if t==1:return F(0)
  return min(F(t-1,3),F(2,14-t-j)) if 14-t-j>0 else F(t-1,3)
 allowed=[(t,j) for t in range(1,s) for j in range(min(k,5*t)+1) if cut(t,j,2)]
 @lru_cache(None)
 def pieces(S,K,l):
  if l==0:return (F(0),F(0)) if S==K==0 else None
  lo=None;hi=None
  for t,j in allowed:
   if t>S-l+1 or j>K:continue
   x=pieces(S-t,K-j,l-1)
   if x is None:continue
   a=x[0]+(F(0) if t==1 else F(2,7));b=x[1]+rup(t,j)
   lo=a if lo is None else min(a,lo);hi=b if hi is None else max(b,hi)
  return None if lo is None else (lo,hi)
 vals=[]
 for t in range(1,8):
  for j in range(5*t+1):
   if cut(t,j,2):assert t+2*j>=8
 for l in range(2,min(s,(s+2*k)//8)+1):
  r=pieces(s,k,l)
  if r is None:continue
  sl=max(F(l)/(l+r[1]),l*(1-U));su=F(l)/(l+r[0])
  if sl>su:continue
  lam=F(2,3)-min((F(3,4)-x/l)*(1-(1-U)*l/x) for x in (sl,su))/(l-1)
  vals.append(lam)
 return max(vals,default=F(0))
def leafweight(b):
 d=7-b;mu=F(d*(d+5),7*d-1)
 return (1-(mu-1)/(d-1))**(d-1)*(F(2,d)-F(2,8+d%2))
def leafsum(s,k):
 v=tuple(leafweight(b) for b in range(6));dp=[None]*(k+1);dp[0]=F(0)
 for _ in range(s):
  dp=[max((dp[h-b]+v[b] for b in range(min(5,h)+1) if dp[h-b] is not None),default=None) for h in range(k+1)]
 return dp[k]

def run():
 verify_local();N=[];R=[];S=[];T=[]
 for s in range(3,48):
  for k in range(1,12):
   if not feasible(s,k):continue
   target=3*(A(s,k)-EPS*s);ub=initial(s,k)
   if ub<=target:continue
   N.append((s,k));u=cap(s,k);B=base(s,k);w=W(6,5);a,b=tree(s,k,w)
   ub=min(ub,chord(s,k,F(1))+B+a,chord(s,k,u)+B+b)
   if ub<=target:continue
   R.append((s,k))
   for U in [F(1),u]:
    lam=seriesmax(s,k,U);_,b=tree(s,k,(lam,)+w[1:]);ub=min(ub,chord(s,k,U)+B+b)
   if ub<=target:continue
   S.append((s,k));B=base(s,k,8)+leafsum(s,k);w=W(8,7);a,b=tree(s,k,w,True)
   ub=min(ub,chord(s,k,F(1))+B+a,chord(s,k,u)+B+b)
   for U in [F(1),u]:
    lam=seriesmax(s,k,U)+F(1,12);_,b=tree(s,k,(lam,)+w[1:],True);ub=min(ub,chord(s,k,U)+B+b)
   if ub>target:T.append((s,k))
 print('profile counts',len(N),len(R),len(S),len(T));print('residual',T)
 assert T==[(8,2),(9,1),(9,5),(10,2),(11,1),(18,2),(19,1),(20,2),(21,1),(22,2),(22,4),(24,2),(25,1),(26,2)]
if __name__=='__main__':run()
