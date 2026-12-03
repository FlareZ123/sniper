"""Exact construction of step-eight count trades in the Cartesian outer block."""
from collections import Counter
H1=((-1,-1,1,-1),(1,-1,1,1),(-1,-1,-1,1),(1,-1,-1,-1))
H2=((-1,1,-1,1),(-1,-1,-1,-1),(1,1,-1,-1),(-1,1,1,-1))
def frames(u):
 return (tuple(2*x for x in u),)+tuple(tuple(sum(a*b for a,b in zip(row,u)) for row in H) for H in (H1,H2))
F=frames((2,4,1,8))+frames((1,3,4,5));D=[max(map(abs,f)) for f in F]
S=[tuple(((D[t]+s*a)//2,i//2) for i,a in enumerate(f) for s in (-1,1)) for t,f in enumerate(F)]
Q=31;C=(0,19,7)
G=[{C[j]+x for x,_ in S[3+j]} for j in range(3)]
assert len(set.union(*G))==24 and all(0<=x<Q for g in G for x in g)
def build(m,d):
 assert len(d)==6 and sum(d)==0 and m>=max(1,3*max(map(abs,d)))
 L=384*m;tiles=set();E=[[11*m,10*m,10*m],[3*m,4*m,3*m],[3*m,3*m,4*m]]
 slots={};tail={}
 def add(t,b,o):
  k=(t,b,o);assert k not in tiles;tiles.add(k)
 def both(t,b):
  add(t,b,0);add(t,b,1)
 for j in range(3):
  r=0;occupied=set()
  for i in range(3):
   slots[i,j]=[]
   for _ in range(E[i][j]):
    slots[i,j].append(r)
    for c in G[j]:both(i,Q*r+c)
    occupied.update(r+x for x,_ in S[i]);r+=17
  assert r==289*m
  for i in range(3):
   tail[i,j]=[]
   for _ in range(m):tail[i,j].append(r);r+=17
  assert r<=L
  for y in range(L):
   if y not in occupied:both(3+j,Q*y+C[j])
 unused=set(range(Q))-set.union(*G)
 for c in unused:
  for r in range(0,L,16):
   for i in (1,2):both(i,Q*(r+(15-D[i])//2)+c)
 assert Counter(t for t,b,o in tiles)==Counter({t:496*m for t in range(6)})
 flow=[[d[0]+d[4]+d[5],-d[4],-d[5]],[d[1],0,0],[d[2],0,0]]
 assert [sum(row) for row in flow]==list(d[:3]) and [sum(row[j] for row in flow) for j in range(3)]==[-z for z in d[3:]]
 for i in range(3):
  for j in range(3):
   v=flow[i][j];assert abs(v)<=m
   for r in (tail[i,j] if v>0 else slots[i,j])[:abs(v)]:
    V=[(i,Q*r+C[j]+x,o) for x,o in S[3+j]]
    H=[(3+j,Q*(r+y)+C[j],o) for y,o in S[i]]
    a,b=(H,V) if v>0 else (V,H)
    for k in a:tiles.remove(k)
    for k in b:add(*k)
 n=Q*L;seen=bytearray(2*n);counts=Counter()
 for t,b,o in tiles:
  counts[t]+=1
  for x,k in S[t]:
   i=b+(Q*x if t<3 else x);assert 0<=i<n;z=2*i+(k^o);assert not seen[z];seen[z]=1
 assert all(seen) and counts==Counter({t:496*m+8*d[t] for t in range(6)})
 print('m',m,'d',tuple(d),'counts',tuple(counts[t] for t in range(6)),'labels',2*n,flush=True)
 return tiles
if __name__=='__main__':
 for m,d in [(1,(0,0,0,0,0,0)),(3,(1,-1,0,0,1,-1)),(3,(-1,1,1,-1,1,-1)),(6,(2,-2,1,-1,-2,2)),(9,(3,-2,-1,2,-3,1))]:build(m,d)
 print('PASS')
