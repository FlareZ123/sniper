"""Exact rational diagnostics for the partial two-neighbor and uniform-core bounds."""
from fractions import Fraction as Q
from functools import lru_cache
from math import factorial
from random import Random

p_hi=Q(632121,10**6)
assert sum(Q(1,factorial(k)) for k in range(11))+Q(12,11*factorial(11)) < 1/(1-p_hi)
P11=Q(131,243); P12=Q(383,729); P22=Q(1121,2187); g=Q(46,45)
q1=Q(5,9); q2=Q(14,27); x=Q(1,3)
assert [P11,P12,P22]==[x+(1-x)*a*b for a,b in [(q1,q1),(q1,q2),(q2,q2)]]
assert P11*P22>=P12**2
assert P22**2 >= Q(4,9)*P12
assert Q(9,16)*P22**2 >= P12**3
assert P12/P22>g and P11/P12>g
assert Q(19,18)>g and Q(7,6)>g*g
assert Q(4,9)<P12 and g*g*Q(4,9)<P12
assert Q(4,9)**2>P12**3
assert g**8*Q(4,9)>=P12
r=P12**3*Q(4,9)
assert r>p_hi**6 and r**271>p_hi**(6*270)
assert Q(13,27)**3>=r
rs=r*Q(4997,5000)**12
assert rs>p_hi**6 and rs**919>p_hi**(6*918)
Pr12=Q(43,81); Pr22=Q(353,675)
assert Pr12==x+(1-x)*q1*Q(8,15)
assert Pr22==x+(1-x)*Q(8,15)**2
assert P11*Pr22>=Pr12**2
assert Pr22**2>=Q(4,9)*Pr12
assert Q(9,16)*Pr22**2>=Pr12**3
assert Q(4,9)**2>Pr12**3
r_reg=Pr12**3*Q(4,9)
assert r_reg>r
# General sharp partial C4 example and prescribed-mutual-edge witnesses.
for j in range(61):
 a=Q(j,60)
 old=Q(3,4)
 loss=Q(1,4)+2*Q(1,2)*(Q(1,2)-a/2)*(1-a/2)
 assert (old-loss)/old==a-a*a/3
 for k in (1,2,5,10):
  # Independent old stars with k leaves, a=b=1-x.
  hit=1-(1-a/k)**k
  assert 0<=1-a+a*hit**2<=1

# Direct star-partition recurrence; p_i includes all private colors.
def weight(n,edges,private):
 adj=[{} for _ in range(n)]
 for (i,j),v in edges.items(): adj[i][j]=v;adj[j][i]=v
 @lru_cache(None)
 def f(M):
  if not M:return Q(1)
  b=M&-M;i=b.bit_length()-1;R=M^b
  ans=private[i]*f(R)
  for j,v in adj[i].items():
   if not(R>>j&1):continue
   d=1<<j; ans+=v*f(R^d)
   S=sum(1<<l for l in adj[j] if (R^d)>>l&1)
   sub=S
   while sub:
    z=v
    for l,w in adj[j].items():
     if sub>>l&1:z*=w
    ans+=z*f(R^d^sub);sub=(sub-1)&S
  S=sum(1<<j for j in adj[i] if R>>j&1);sub=S
  while sub:
   if sub.bit_count()>=2:
    z=Q(1)
    for j,w in adj[i].items():
     if sub>>j&1:z*=w
    ans+=z*f(R^sub)
   sub=(sub-1)&S
  return ans
 return f((1<<n)-1)

def sample_graph(n,rng):
 es=[(i,j) for i in range(n) for j in range(i+1,n)];rng.shuffle(es)
 degree=[0]*n;E={}
 for i,j in es:
  if degree[i]<3 and degree[j]<3 and rng.randrange(3):
   degree[i]+=1;degree[j]+=1;E[i,j]=Q(1,3)
 return E,[1-Q(d,3) for d in degree]

rng=Random(33012026)
checks=0
for n in range(1,10):
 for _ in range(50):
  E,priv=sample_graph(n,rng);w=weight(n,E,priv)
  assert w**12>=r**n
  # Delete last vertex; incident colors become private at old endpoints.
  j=n-1;old={e:v for e,v in E.items() if j not in e};p=priv[:-1]
  for (i,l),v in E.items():
   if l==j:p[i]+=v
  oldw=weight(n-1,old,p);h=sum(j in e for e in E)
  assert w>=oldw*[Q(1),Q(7,9),Q(19,27),Q(2,3)][h]
  if h<=2:
   priv2=priv.copy();priv2[j]=Q(2-h,3)
   assert weight(n,E,priv2)>=oldw*[Q(2,3),Q(5,9),Q(8,15)][h]
  checks+=1
print('PASS: exact constants, 61 partial-C4 identities, 244 pair witnesses,',checks,'uniform subcubic graph diagnostics')
