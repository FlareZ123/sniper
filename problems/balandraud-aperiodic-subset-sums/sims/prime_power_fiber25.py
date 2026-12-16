from itertools import product,combinations
from functools import lru_cache
from collections import Counter
from math import prod
def F(m): return 1+(m+1)**2//4
def setup(ds):
 Q=prod(ds); coords=list(product(*(range(d) for d in ds))); ix={x:i for i,x in enumerate(coords)}
 add=[[ix[tuple((a+b)%d for a,b,d in zip(x,y,ds))] for y in coords] for x in coords]
 mult=[[0] for j in range(Q)]
 for j in range(Q):
  for k in range(Q+2):mult[j].append(add[mult[j][-1]][j])
 N=sum(add[j][j]==0 for j in range(Q));inf=10**6
 @lru_cache(maxsize=200000)
 def energy(ns):
  E=[0]+[inf]*(Q-1)
  for j,n in enumerate(ns,1):
   if not n:continue
   B=[inf]*Q
   for k in range(n+1):
    loss=n*n//4-k*(n-k);t=mult[j][k]
    for r,e in enumerate(E):B[add[r][t]]=min(B[add[r][t]],e+loss)
   E=B
  return tuple(E)
 def zloss(E):return sum(max(e,max(E)-1) for e in E)
 def mind(l,u):
  l=list(l);s=sum(l);ss=sum(v*v for v in l);D=Q*ss-s*s
  while l!=list(u):
   i=min((i for i in range(Q) if l[i]<u[i]),key=l.__getitem__);ss+=4*l[i]+4;l[i]+=2;s+=2;D=min(D,Q*ss-s*s)
  return D
 counts=Counter();bad=[];badexp=[];pm=3
 def search(l,u,r):
  counts['nodes']+=1;E=energy(l[1:]);mx=max(E)
  if mx>=inf:
   if max(energy(u[1:]))>=inf:counts['proper']+=1;return
  else:
   L=zloss(E)
   if mind(l,u)+4*(Q-1)-Q*r+r%2>=4*L:counts['pruned']+=1;return
  if l==u:
   assert mx<inf
   counts['leaves']+=1;H=1+sum(x*x//4 for x in l);m=sum(l)-1;d=Q*H-L-F(m);assert d<0
   if max(l)>=Q-1 and d+Q*l.count(0)<0:badexp.append((l,d))
   p0=max(pm,H-mx+1,F(l[0]-1)+1,max(l[1:]));pmax=(F(m)-1)//(Q-Q//N)
   if p0>pmax:counts['density']+=1;return
   if sum(min(p0,H-e) for e in E)>=F(m):counts['exact']+=1;return
   bad.append((l,p0,pmax,d,E));return
  i=max(range(Q),key=lambda j:u[j]-l[j]);v=l[i]+2*((u[i]-l[i])//4);lo=list(l);hi=list(u);lo[i]=v+2;hi[i]=v
  search(l,tuple(hi),r);search(tuple(lo),u,r)
 for l in product((1,2),*[(0,1,2)]*(Q-1)):
  if 0 not in l:continue
  u=tuple(0 if x==0 else Q-x%2 for x in l);search(l,u,sum(x%2 for x in l))
 print('ds',ds,'N',N,'zero',counts,'bad',len(bad),'badexp',len(badexp),flush=True)
 ALL=(1<<(Q-1))-1;shapes=[];stats=Counter();minloss={}
 for mask in range(ALL+1):
  n=tuple(1 if mask>>(j-1)&1 else 2 for j in range(1,Q));E=energy(n);L=zloss(E);o=mask.bit_count();b=inf;best=None
  for A in range(1,ALL,2):
   ea=energy(tuple(n[j] if A>>j&1 else 0 for j in range(Q-1)));eb=energy(tuple(n[j] if not A>>j&1 else 0 for j in range(Q-1)))
   if max(ea+eb)>=inf:continue
   if sum(ea+eb)<b:b=sum(ea+eb);best=A
  minloss[o]=max(minloss.get(o,0),b)
  for orig in (1,2):
   r=o+(orig%2);D=r*(Q-r);base=(Q*r-4*(Q-1)-r%2-D)//4+L
   gain=max(0,Q-1-b) if max(E)==0 else 0
   if base<=gain:continue
   stats[(r,o,base,gain)]+=1
   shapes.append((mask,orig,L,b,best,base,gain))
 print(' positive residual masks',stats,'part losses',minloss,flush=True)
 return add,energy,shapes,bad,badexp
def actual(ds,p,x,add):
 Q=prod(ds);m=sum(x)-1;target=F(m);ns=(x[0]-1,)+x[1:];assert all(n<=p-(j==0) for j,n in enumerate(ns))
 opts=[list(combinations(range(1 if j==0 else 0,p),n)) for j,n in enumerate(ns)];assert all(opts)
 rem=[1]*(Q+1)
 for j in range(Q-1,-1,-1):rem[j]=rem[j+1]*len(opts[j])
 mask=(1<<p)-1;rot=[[((v<<k)|(v>>(p-k)))&mask for v in range(1<<p)] for k in range(p)]
 st=Counter()
 def dfs(j,S):
  st['nodes']+=1
  if sum(v.bit_count() for v in S)>=target:st['paid']+=rem[j];return
  if j==Q:
   assert any(all(rot[k][S[y]]==S[add[y][b]] for y in range(Q)) for b in range(Q) for k in range(p) if b or k),(ds,p,x,S,target)
   st['periodic']+=1;return
  for C in opts[j]:
   T=S
   for k in C:
    U=list(T)
    for y,v in enumerate(T):U[add[y][j]]|=rot[k][v]
    T=U
   dfs(j+1,T)
 dfs(0,[1]+[0]*(Q-1));assert st['paid']+st['periodic']==rem[0];return st
def verify(ds):
 Q=prod(ds);add,energy,shapes,bad,badexp=setup(ds);assert not badexp
 expected={(4,):[(7,1,1,0)],(2,2):[(7,1,1,0)],(8,):[(42,1,1,0),(93,1,2,1),(119,1,5,3),(127,1,9,7)],(4,2):[(25,1,1,0),(42,1,1,0),(76,1,1,0),(103,1,2,1),(118,1,2,1),(127,1,9,7)],(2,2,2):[(7,1,1,0),(25,1,1,0),(42,1,1,0),(52,1,1,0),(76,1,1,0),(82,1,1,0),(97,1,1,0),(127,1,9,7)]}
 assert [(x[0],x[1],x[5],x[6]) for x in shapes]==expected[ds]
 N=sum(add[j][j]==0 for j in range(Q));cases=set();st=Counter()
 if ds==(8,):assert len(bad)==56 and all(pmax<=4 for x,p0,pmax,d,E in bad)
 else:assert not bad
 for x,p0,pmax,d,E in bad:
  for p in (3,5):
   if p0<=p<=pmax:cases.add((p,x))
 for mask,orig,L,b,A,base,gain in shapes:
  if Q==4:continue
  o=mask.bit_count();r=o+1
  if r==4:
   H={0}|{j for j in range(1,Q) if mask>>(j-1)&1};assert len(H)==4 and all(add[i][j] in H for i in H for j in H);continue
  x=(1,)+tuple(1 if mask>>(j-1)&1 else 2 for j in range(1,Q));H=1+sum(v*v//4 for v in x);m=sum(x)-1
  for p in (3,5):
   if p>H and (Q-Q//N)*p<=F(m)-1:cases.add((p,x))
 for p,x in sorted(cases):st.update(actual(ds,p,x,add))
 print('actual cases',ds,len(cases),'totals',st,flush=True)
def pure():
 for ds in ((2,),(4,),(2,2),(8,),(4,2),(2,2,2)):
  Q=prod(ds);C=list(product(*(range(d) for d in ds)));ix={x:i for i,x in enumerate(C)};add=[[ix[tuple((a+b)%d for a,b,d in zip(x,y,ds))] for y in C] for x in C]
  for m in range(1<<(Q-1)):
   S={0}
   for j in range(1,Q):
    if m>>(j-1)&1:S|={add[y][j] for y in S}
   assert len(S)>=F(m.bit_count()) or any({add[y][j] for y in S}==S for j in range(1,Q))
 print('pure quotient orders <=8: all nonzero subsets PASS')
if __name__=='__main__':
 pure()
 for ds in ((4,),(2,2),(8,),(4,2),(2,2,2)):verify(ds)
