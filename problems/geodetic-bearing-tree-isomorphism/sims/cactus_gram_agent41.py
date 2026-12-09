from math import comb,isqrt
from fractions import Fraction
from itertools import combinations
from functools import lru_cache

SEEDS=('((((()()))())(()()))','((((()()))())((())()))','((((((()()))()))())(((()()))()))','(((((())(())))())(((()()))()))')
DAG=(('s',0),('s',1),('p',0,1),('s',2),('p',0,3),('p',2,4),('p',1,3),('p',2,6),('p',5,7),('p',4,6),('p',5,9),('p',8,10),('p',7,9),('p',8,12),('p',11,13),('p',10,12),('p',11,15),('p',14,16),('p',13,15),('p',14,18),('p',17,19),('s',3),('p',1,21),('p',2,22),('p',7,23),('p',8,24),('p',11,25),('p',14,26),('p',17,27),('p',20,28),('p',5,23),('p',8,30),('p',11,31),('p',14,32),('p',17,33),('p',20,34),('p',29,35),('p',13,25),('p',14,37),('p',17,38),('p',20,39),('p',29,40),('p',36,41),('p',19,27),('p',20,43),('p',29,44),('p',36,45),('p',42,46),('p',41,45),('p',42,48),('p',35,40),('p',36,50),('p',42,51))
ROOTS=(47,49,52)
def parse(s):
 stack=[]
 for i,ch in enumerate(s):
  if ch=='(':stack.append([])
  elif ch==')':
   t=tuple(sorted(stack.pop())); assert len(t)<=2
   if stack:stack[-1].append(t)
   else:assert i+1==len(s);return t
  else:raise ValueError(ch)
 raise ValueError(s)
def dot(x,y):return sum(u*v for u,v in zip(x,y))
def pair(x,y,same=False):
 m,a,b=x;n,c,e=y
 z=max(len(b),len(e));b=b+(0,)*(z-len(b));e=e+(0,)*(z-len(e))
 if same:
  assert x==y
  return m+n,comb(a+1,2)+sum(comb(w+1,2) for w in b),(0,)+tuple(a*w for w in b)
 return m+n,a*c+dot(b,e),(0,)+tuple(c*u+a*v for u,v in zip(b,e))
@lru_cache(None)
def profile(t):
 if not t:return 2,1,(1,)
 if len(t)==1:
  m,a,b=profile(t[0]);return m+1,a,(a,)+b
 x,y=t;return pair(profile(x),profile(y),x==y)
# Tree identity is interned by exact unordered child-ID tuples, not by shape hashes or profiles.
ids={};values={}
def intern(children):
 key=tuple(sorted(children))
 if key not in ids:ids[key]=len(ids)
 return ids[key]
def seed(t):return intern(tuple(seed(c) for c in t))
def build():
 ns=[]
 for row in DAG:
  if row[0]=='s':
   t=parse(SEEDS[row[1]]);i=seed(t);v=profile(t)
  else:
   i,j=(ns[q] for q in row[1:]);assert i!=j
   v=pair(values[i],values[j]);i=intern((i,j))
  if i in values:assert v==values[i]
  values[i]=v;ns.append(i)
 return [ns[i] for i in ROOTS]
def gram_lower(vs):
 b=[q[2] for q in vs];n=[dot(x,x) for x in b]
 assert all(n)
 c=min(Fraction(dot(b[i],b[j])**2,n[i]*n[j]) for i,j in combinations(range(3),2))
 t=[isqrt(c.numerator*x//c.denominator) for x in n]
 for i in range(3):
  for j in range(3):assert t[i]*t[j]<=dot(b[i],b[j])
 p=1
 for (m,a,b),z in zip(vs,t):p*=a+z
 return sum(q[0] for q in vs),p,c
if __name__=='__main__':
 r=build();assert len(set(r))==3
 vs=[values[i] for i in r]
 m,p,c=gram_lower(vs)
 assert tuple(v[0] for v in vs)==(27152,27154,27151)
 assert m==81457 and len(DAG)==53
 assert p*10**(11*m)>133516106813**m
 q=1
 for _,a,b in vs:q*=a+isqrt(dot(b,b))+1
 assert q*10**(11*m)<133516106815**m
 print('PASS: 53-node exact shape/profile DAG; mass 81457; Gram guards 9')
 print('1.33516106813 < fixed triple amplification limit < 1.33516106815')
