"""Exact construction of balanced even-count outer blocks and carry diagnostics."""
from collections import Counter
from math import gcd
H1=((-1,-1,1,-1),(1,-1,1,1),(-1,-1,-1,1),(1,-1,-1,-1))
H2=((-1,1,-1,1),(-1,-1,-1,-1),(1,1,-1,-1),(-1,1,1,-1))
def frames(u):
 return (tuple(2*x for x in u),)+tuple(tuple(sum(a*b for a,b in zip(row,u)) for row in H) for H in (H1,H2))
q=31; U=(2,4,1,8); V=(1,3,4,5)
F=frames(U)+frames(V)
scaled=frames(tuple(q*x for x in U))+frames(V)
def shape(t):
 f=F[t];D=max(map(abs,f));return tuple(((D+s*a)//2,i//2) for i,a in enumerate(f) for s in(-1,1))

def block(m=1,d=(0,)*6):
 assert m>=max(1,3*max(map(abs,d))) and sum(d)==0
 L=384*m;E=[[11*m,10*m,10*m],[3*m,4*m,3*m],[3*m,3*m,4*m]]
 E[0][0]+=d[0]+d[4]+d[5];E[1][0]+=d[1];E[2][0]+=d[2];E[0][1]-=d[4];E[0][2]-=d[5]
 assert all(e>=0 for row in E for e in row)
 assert all(17*sum(E[i][j] for i in range(3))<=L for j in range(3))
 # Scalar placement (type, row anchor, column anchor). Pair both track orientations later.
 places=[];groups=[]
 for j,c in enumerate((0,19,7)):
  group={c+x for x,_ in shape(3+j)};assert len(group)==8 and max(group)<q
  assert not any(group&g for g in groups);groups.append(group)
  occupied=set();r=0
  for i in range(3):
   for _ in range(E[i][j]):
    for col in group:places.append((i,r,col))
    occupied.update(r+x for x,_ in shape(i));r+=17
  assert r<=L
  for row in range(L):
   if row not in occupied:places.append((3+j,row,c))
 for c in set(range(q))-set.union(*groups):
  for r in range(0,L,16):
   # Odd-frame union is exactly the binary cube of 16 consecutive rows.
   for t in (1,2):places.append((t,r+(15-max(map(abs,F[t])))//2,c))
 # Verify in actual signed label coordinates, not only rectangle coordinates.
 N=2*q*L;cnt=Counter();types=Counter();centers=[]
 for t,r,c in places:
  D=max(map(abs,scaled[t]));C=2*(r*q+c)+D+1
  assert C>D and C%2!=scaled[t][0]%2
  for C0 in (C,-C):
   labels=[(C0 if i<2 else -C0)+s*a for i,a in enumerate(scaled[t]) for s in(-1,1)]
   assert len(set(labels))==8 and all(abs(x)<N and x%2 for x in labels)
   cnt.update(labels);types[t]+=1;centers.append((t,C0))
 assert len(cnt)==N and all(cnt[x]==1 for x in range(-N+1,N,2))
 assert tuple(types[t] for t in range(6))==tuple(496*m+16*x for x in d)
 return centers,tuple(types[t] for t in range(6)),N

def order2(t):
 # Coefficients in expansion at 1 mod 2, using binomial coefficients.
 from math import comb
 return tuple(sum(comb(x,k) for x,_ in shape(t) if x>=k)%2 for k in range(3))

if __name__=='__main__':
 assert gcd(*(q*x for x in U),*V)==1
 assert all(len(set(map(abs,f)))==4 and min(map(abs,f))>0 for f in scaled)
 assert max(abs(x) for f in scaled for x in f)==496
 assert [order2(t) for t in range(6)]==[(0,0,1),(0,0,0),(0,0,0),(0,0,1),(0,0,0),(0,0,0)]
 for m,d in [(1,(0,)*6),(3,(1,-1,0,0,1,-1)),(6,(2,1,-2,-1,2,-2))]:
  C,counts,N=block(m,d);print('m',m,'counts',counts,'labels',N,'tiles',len(C))
 print('PASS')
