"""Exact arithmetic certificate for the nucleus-linear isotopy counterexample."""
from itertools import product
P=3;N=6;Q=P**N
pw=[P**i for i in range(N)]
D=[tuple(a//t%P for t in pw) for a in range(Q)]
def enc(v):return sum((int(x)%P)*t for x,t in zip(v,pw))
def add(a,b):return enc(x+y for x,y in zip(D[a],D[b]))
def neg(a):return enc(-x for x in D[a])
def mul(a,b):
 c=[0]*11
 for i,j in product(range(6),repeat=2):c[i+j]+=D[a][i]*D[b][j]
 for k in range(10,5,-1):c[k-6]-=2*c[k];c[k-5]-=c[k]
 return enc(c[:6])
def power(a,e):
 r=1
 while e:
  if e&1:r=mul(r,a)
  a=mul(a,a);e//=2
 return r
assert all(power(x,Q-1)==1 for x in range(1,Q))
g=next(x for x in range(2,Q) if all(power(x,(Q-1)//l)!=1 for l in (2,7,13)))
r=power(g,2);rs=[power(r,e) for e in (1,9,81)]
assert power(r,364)==1 and all(power(r,364//l)!=1 for l in (2,7,13))
b=neg(add(add(rs[0],rs[1]),rs[2]));norm=power(r,91)
a=next(x for x in range(1,Q) if power(x,9)==x and mul(x,x)==neg(norm))
c=mul(add(add(mul(rs[0],rs[1]),mul(rs[0],rs[2])),mul(rs[1],rs[2])),power(a,Q-2))
assert all(power(x,9)==x for x in (a,b,c))
for x in rs:assert add(add(power(x,3),mul(b,power(x,2))),add(mul(mul(a,c),x),mul(a,a)))==0
roots=[x for x in range(Q) if add(add(power(x,91),mul(c,power(x,90))),add(mul(b,power(x,81)),a))==0]
assert not roots
ap,bp,cp=[power(x,3) for x in (a,b,c)]
roots2=[x for x in range(Q) if add(add(power(x,91),mul(cp,power(x,90))),add(mul(bp,power(x,81)),ap))==0]
assert not roots2
A=[3,27,243];B=[1,9,81]
def diffs(S):return {(x-y)%364 for x in S for y in S if x!=y}
assert not (diffs(A)&diffs(B))
print('g,r',g,r,'r conjugates',rs,'a,b,c',a,b,c,'conjugate',ap,bp,cp,'norm',norm)
print('zero roots in each of two degree-91 skew-norm equations; disjoint exponent difference sets',sorted(diffs(A)),sorted(diffs(B)))
S=[x for x in range(Q) if power(x,9)==x];assert len(S)==9
from functools import lru_cache
mul=lru_cache(None)(mul); add=lru_cache(None)(add); power=lru_cache(None)(power)
coords={add(add(u,mul(v,g)),mul(w,power(g,2))):(u,v,w) for u,v,w in product(S,repeat=3)}
assert len(coords)==Q
B=[]
for i in range(3):
 for x in (1,g,power(g,2)):
  B.append(tuple(x if j==i else 0 for j in range(3)))
def va(u,v):return tuple(add(x,y) for x,y in zip(u,v))
def vn(u):return tuple(neg(x) for x in u)
def sub(x,y):return add(x,neg(y))
def sq(x):return power(x,9)
def T(u,v,a,b,c):
 X,Y,Z=u;x,y,z=v
 return (add(mul(X,add(add(x,mul(b,y)),mul(c,z))),mul(mul(a,Y),z)),
         add(add(mul(mul(a,Y),y),mul(Z,add(x,mul(b,y)))),mul(mul(c,X),y)),
         sub(mul(Z,z),mul(X,y)))
def polar(u,v,a,b,c):return va(T(tuple(map(sq,u)),v,a,b,c),T(tuple(map(sq,v)),u,a,b,c))
def invL(v,a,b,c):
 r,s,t=v;y=neg(t);z=power(sub(s,mul(c,y)),81);w=sub(sub(r,mul(b,y)),mul(c,z));x=mul(2,add(sub(w,power(w,9)),power(w,81)));return x,y,z
def rank9(rows):
 rows=[list(r) for r in rows];rank=0
 for j in range(9):
  k=next((k for k in range(rank,len(rows)) if rows[k][j]),None)
  if k is None:continue
  rows[rank],rows[k]=rows[k],rows[rank]
  sc=power(rows[rank][j],7);rows[rank]=[mul(sc,v) for v in rows[rank]]
  for i in range(rank+1,len(rows)):
   if rows[i][j]:
    z=rows[i][j];rows[i]=[sub(u,mul(z,v)) for u,v in zip(rows[i],rows[rank])]
  rank+=1
 return rank
def flatten(v):return sum((coords[x] for x in v),())
for abc in [(a,b,c),(ap,bp,cp)]:
 @lru_cache(None)
 def star(u,v):return invL(polar(u,v,*abc),*abc)
 e=(1,0,0)
 assert all(star(e,x)==x and star(x,e)==x for x in B)
 for mid in (False,True):
  rows=[]
  for u,v in product(B,repeat=2):
   cols=[]
   for z in B:
    if mid: val=va(star(star(u,z),v),vn(star(u,star(z,v))))
    else:val=va(star(star(z,u),v),vn(star(z,star(u,v))))
    cols.append(flatten(val))
   rows.extend(zip(*cols))
  rnk=rank9(rows);assert rnk==8
  print('nucleus',abc,'middle' if mid else 'left','rank',rnk,'dimension',9-rnk)
