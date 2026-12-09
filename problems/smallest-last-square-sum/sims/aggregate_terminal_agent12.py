"""Exact rational certificate for the unrestricted smallest-last ratio 180/131.
No external libraries. Finite checks are paired with the analytic tail proof.
"""
from fractions import Fraction as Q
from functools import lru_cache
from bisect import bisect_right
from math import ceil, floor

C = Q(131,180)
BETA = 5*C-3
D = 80
X = [Q(1), Q(3,2), Q(19,10), Q(2)] + [Q(i,4) for i in range(9, 2*D+2)]
# Reserve slopes on [start, end); unspecified intervals have slope zero.
RANGES = [
 (Q(1),Q(3,2),Q(137,600)),
 (Q(19,10),Q(9,4),Q(8,45)),
 (Q(9,4),Q(5,2),Q(4,15)),
 (Q(5,2),Q(11,4),Q(2,9)),
 (Q(11,4),Q(13,4),Q(4,15)),
 (Q(13,4),Q(15,4),Q(14,45)),
 (Q(15,4),Q(4),Q(329,720)),
 (Q(19,4),Q(5),Q(487,720)),
 (Q(23,4),Q(25,4),Q(2129,47520)),
 (Q(25,4),Q(13,2),Q(4,5)),
 (Q(27,4),Q(7),Q(1031,2970)),
 (Q(29,4),Q(15,2),Q(107,1485)),
 (Q(31,4),Q(8),Q(4,5)),
]
TAIL=Q(8,495)
@lru_cache(None)
def fs(x):
 if x<1:return Q(1)
 if x<Q(3,2):return Q(1667,600)
 if x<Q(19,10):return Q(1453,480)
 if x<2:return Q(4)
 return Q(floor(2*x+Q(1,2)))
@lru_cache(None)
def rs(x):
 for a,b,r in RANGES:
  if a<=x<b:return r
 if x>=10 and floor(4*x)%2==1:return TAIL
 return Q(0)
def gs(x):return fs(x)-rs(x)
@lru_cache(None)
def f(x):
 x=Q(x)
 if x<=1:return x
 if x<Q(3,2):return 1+fs(Q(1))*(x-1)
 if x<Q(19,10):return 1+fs(Q(1))*Q(1,2)+fs(Q(3,2))*(x-Q(3,2))
 p=fs(x);return p*x-p*p/4
@lru_cache(None)
def R(x):
 x=Q(x)
 v=sum(r*max(0,min(b,x)-a) for a,b,r in RANGES)
 if x>10:
  v+=TAIL*sum(max(0,min(Q(1,4),x-Q(j,2)+Q(1,4))) for j in range(21,int(2*x)+2))
 return v
@lru_cache(None)
def g(x):return f(x)-R(x)
# Convexity, f agrees at all joins; beyond ten the same half-cell pattern repeats.
assert f(Q(3,2))+Q(2,5)*fs(Q(3,2))==Q(18,5)
for i,x in enumerate(X):
 assert 0<=rs(x)<=Q(4,5)
 if i:
  y=X[i-1]
  assert fs(x)>=fs(y) and gs(x)>=gs(y)
  assert f(x)-f(y)==(x-y)*fs(y) and R(x)-R(y)==(x-y)*rs(y)
assert gs(Q(1))>=9*C-4
assert f(Q(3,2))>=Q(23,10)
assert 5*f(Q(8,5))>=18*C
assert 5+gs(Q(1))>=10*C and 6+gs(Q(1))>=11*C
assert 3+BETA==5*C
assert gs(Q(1))-1>=BETA

# Connected regular terminal bounds. All actual transitions are covered;
# rejecting a histogram by these necessary inequalities cannot reject a graph.
@lru_cache(None)
def graphical(h):
 ds=[d for d in range(len(h)-1,-1,-1) for _ in range(h[d])];n=len(ds)
 if sum(ds)%2 or (ds and ds[0]>=n):return False
 s=0
 for k,x in enumerate(ds,1):
  s+=x
  if s>k*(k-1)+sum(min(k,y)for y in ds[k:]):return False
 return True
NEG=-10**9
@lru_cache(None)
def dp(h,cap):
 if not sum(h):return 0
 d=next(i for i,x in enumerate(h)if x);x=list(h);x[d]-=1
 if d>cap:return NEG
 if d==0:return dp(tuple(x),cap)
 best=NEG
 def gen(i,left,v):
  nonlocal best
  if i==len(h):
   if left==0:
    y=x.copy()
    for j,k in enumerate(v,d):
     y[j]-=k;y[j-1]+=k
    y=tuple(y)
    if graphical(y):best=max(best,dp(y,cap))
   return
  for k in range(min(left,x[i])+1):gen(i+1,left-k,v+[k])
 gen(d,d,[])
 return d*d+best if best>=0 else NEG

def regular(d,n):
 h=[0]*(d+1);h[d-1]=d;h[d]=n-d-1
 return d*d+dp(tuple(h),d-1)

def W(d):return d*(d+1)*(2*d+1)//6
stops=set()
print('regular terminal table (d, n:D_bound):',flush=True)
for d in range(3,9):
 rec=[]
 for n in range(d+1,2*d+9):
  if n*d%2:continue
  DD=regular(d,n)
  assert DD>=0 and C*(DD-W(d))<=(n-d-1)*f(Q(d,2)), (d,n,DD)
  stops.add((d,n));rec.append((n,DD))
 print(d,rec,flush=True)
assert (3,6) in stops and (3,8) in stops and (4,6) in stops and (6,8) in stops
# Gap charges at stopped regular components and arbitrary terminal cliques.
min_terminal=None;num_terminal=0
for d in range(3,17):
 x=Q(d,2);debt=max(Q(0),C*W(d)-(d+1)*f(x))
 def J(p):return R(max(x,Q(p,2)-Q(1,4)))-R(x)
 costs=[(d+1)*min(1,J(2*d))]
 if d==3:costs.append(Q(1))
 for q in range(max(d,5)if d==3 else d,2*d):
  own=(d-Q(q,2))**2+J(q)
  earlier=min(1,J(q)+Q(q%2,4),J(q+1) if q%2 else J(q))
  costs.append(own+d*earlier)
 slack=min(costs)-debt
 assert slack>=0,(d,slack,debt,costs)
 min_terminal=slack if min_terminal is None else min(min_terminal,slack)
 num_terminal+=len(costs)
# J5/J7 exceptional combined batches.
J5drop=5*f(Q(3,2))+3*(g(Q(3,2))-g(Q(4,3)))
J7drop=7*f(Q(5,2))+3*(g(Q(5,2))-g(Q(7,3)))
J5debt=max(0,18*C-J5drop)
J7debt=max(0,64*C-J7drop)
charges5=[]
for x in X:
 if Q(3,2)<=x<=Q(11,4):
  for b in range(5):charges5.append(b*b-f(x)-fs(x)*(b-x)+R(x)-R(Q(3,2)))
charges5.append(R(Q(11,4))-R(Q(3,2)))
assert 5*min(charges5)>=J5debt,(J5debt,min(charges5))
assert min(1,5*min(1,R(Q(13,4))-R(Q(5,2))))>=J7debt,(J7debt, R(Q(13,4))-R(Q(5,2)))
print('charge cases:',num_terminal,'minimum slack',min_terminal,'J5 debit',J5debt,'J7 debit',J7debt,flush=True)

# Sharp aggregate bound on hinge defect. Integers used for parity and incidence.
@lru_cache(None)
def qmax(d,k,a,t,tm):
 m=Q(k*a,2);h=k-1
 if t>=tm:return Q(0)
 if t==0:return m
 best=Q(0)
 zmax=max(a+1,ceil(m/tm),max((n-k for dd,n in stops if dd==d),default=0))+3
 for z in range(1,zmax+1):
  w=min(k*a,h*z)-max(0,a*z-z*(z-1))
  w=min(w,floor(2*tm*z))
  if (d,z+k) in stops:w=min(w,k*a-1)
  w-=(w-d*z)%2
  best=max(best,Q(w,2)-z*t)
 return min(best,m*(1-t/tm))

def low(d,k,a):return max(Q(1),Q(a,2),min(Q(a+1,2),Q(d,2)-Q(k*a,2*(a+1))))

jumps=[]
for i in range(1,len(X)):
 x=X[i];jump=gs(x)-gs(X[i-1]);assert jump>=0
 if jump:jumps.append((x,jump))
num=0;worst=None
for d in range(3,D+1):
 x=Q(d,2);sx=gs(x);left=gs(X[bisect_right(X,x)-2]);minslack=None
 for k in range(1,d+1):
  a=d-k+1;m=Q(k*a,2);S=sum(j*j for j in range(a,d+1))
  v=k*f(x)+m*sx
  if k>=2:
   y=low(d,k,a)
   if (d,k)==(3,2):y=max(y,Q(6,5))
   if (d,k)==(6,4):y=max(y,Q(7,4))
   if (d,k)==(5,3):y=max(y,Q(8,5))
   tm=x-y
   if tm>0:
    v-=m*(sx-left)
    for z,jump in jumps:
     if y<z<x:v-=qmax(d,k,a,x-z,tm)*jump
  slack=v-C*S
  assert slack>=0,(d,k,slack,v,C*S)
  num+=1
  if minslack is None or slack<minslack:minslack=slack
  if worst is None or slack<worst:worst=slack
 print('run degree',d,'min slack',minslack,flush=True) if d<=16 or d%10==0 else None
print('PASS',num,'run cases; exact minimum slack',worst,flush=True)
