#!/usr/bin/env python3
"""Rank-four quotient data, from the independently classified 16 Agent44 cores.
Enumerate GL(4,2) automorphisms, codewords, sparse Mobius coefficients, and basis activities.
"""
import itertools, math, sys, re, pathlib, collections
REPS=[(1,2,3,4,5,6,8),(1,2,3,4,5,8),(1,2,3,4,5,8,10),(1,2,3,4,5,8,10,12),
 (1,2,3,4,5,8,10,12,15),(1,2,3,4,5,8,14),(1,2,3,4,8),(1,2,3,4,8,10,11,15),
 (1,2,3,4,8,12),(1,2,3,4,8,13),(1,2,4,6,7,8,9,12,14),(1,2,4,6,7,8,14),
 (1,2,4,7,8),(1,2,4,7,8,13),(1,2,4,8),(1,2,4,8,15)]
def coords(B):
 X={0:0}
 for i,v in enumerate(B):
  if v in X:return None
  X.update({a^v:w|(1<<i) for a,w in list(X.items())})
 return X

def data(S):
 p=len(S);n=1<<p;C=[sum(((a&v).bit_count()%2)<<j for j,v in enumerate(S)) for a in range(16)]
 A=[]
 for Y in itertools.permutations(S,4):
  X=coords(Y)
  if X is None:continue
  # Standard basis (1,2,4,8) is present in every representative.
  inv={w:v for v,w in X.items()};image=[inv[v] for v in S]
  if set(image)==set(S):A.append(tuple(S.index(v) for v in image))
 count=[0]*n
 for x in C:count[x]+=1
 for i in range(p):
  for x in range(n):
   if x>>i&1:count[x]+=count[x^(1<<i)]
 assert all(x>0 and x&(x-1)==0 for x in count)
 mob=[[int(j==x.bit_length()-1) for j in range(5)] for x in count]
 for i in range(p):
  for x in range(n):
   if x>>i&1:mob[x]=[u-v for u,v in zip(mob[x],mob[x^(1<<i)])]
 R=[]
 for x,row in enumerate(mob):
  for k in range(5):
   v=(-1)**k*sum(math.comb(j,k)*row[j] for j in range(k,5))
   if v:R.append((x,k,v))
 B=[]
 for ids in itertools.combinations(range(p),4):
  X=coords([S[i] for i in ids])
  if X is None:continue
  ib=set(ids);I=set(ids);E=set()
  for j in range(p):
   if j in ib:continue
   circ=[i for k,i in enumerate(ids) if X[S[j]]>>k&1]
   if all(j<i for i in circ):E.add(j)
   for i in circ:
    if j<i:I.discard(i)
  B.append((sum(1<<i for i in ib),sum(1<<i for i in I),sum(1<<i for i in E)))
 return A,R,C[1:],B

def burnside(S,A,cap,L):
 p=len(S);total=0
 for a in A:
  seen=set();sizes=[]
  for i in range(p):
   if i in seen:continue
   j=i;k=0
   while j not in seen:seen.add(j);k+=1;j=a[j]
   sizes.append(k)
  d=[1]+[0]*(cap-p)
  for k in sizes:
   nd=[0]*len(d)
   for i,v in enumerate(d):
    if v:
     for t in range(0,min(2*L-1,(len(d)-1-i)//k)+1):nd[i+t*k]+=v
   d=nd
  total+=sum(d)
 assert total%len(A)==0
 return total//len(A)

if __name__=='__main__':
 AA=[data(S) for S in REPS]
 with open(sys.argv[1],'w') as f:
  print(4,len(REPS),file=f)
  for i,(S,(A,R,C,B)) in enumerate(zip(REPS,AA)):
   print(i,len(S),len(A),len(R),len(C),len(B),file=f);print(*S,file=f)
   for a in A:print(*a,file=f)
   for t in R:print(*t,file=f)
   print(*C,file=f)
   for b in B:print(*b,file=f)
 if len(sys.argv)>2:
  L=int(sys.argv[2]);cap=55-L;root=pathlib.Path(sys.argv[3]);ranges=collections.defaultdict(list);counts=collections.defaultdict(collections.Counter)
  for line in (root/'status.log').read_text().splitlines():
   m=re.fullmatch(r'(\d+) (\d+) (\d+) exit=([01])',line);assert m,line
   i,a,b,ec=map(int,m.groups());assert 0<=i<16 and 1<=a<=b<=2*L
   ranges[i].extend(range(a,b+1));path=root/f'c{i}-{a}-{b}.log';s=path.read_text()
   x=re.findall(r'^core (\d+) p (\d+) orbits (\d+) simple (\d+) failed (\d+)$',s,re.M);assert len(x)==1
   j,p,o,t,f=map(int,x[0]);assert i==j and p==len(REPS[i]) and ec==int(f>0)
   z=re.findall(r'^tests (\d+) failed (\d+) nodes (\d+) tangent_pass (\d+) cap_pass (\d+) basis_pass (\d+) range_builds (\d+) maxdepth (\d+)$',s,re.M);assert len(z)==1
   tt,ff,n,ta,ca,ba,rb,dep=map(int,z[0]);assert tt==t and ff==f and len(re.findall(r'^FAIL ',s,re.M))==f
   c=counts[i];c.update(orbits=o,simple=t,failed=f,nodes=n,tangent=ta,capacity=ca,basis=ba,builds=rb);c['depth']=max(c['depth'],dep)
  total=collections.Counter();maxdepth=0
  for i,S in enumerate(REPS):
   assert sorted(ranges[i])==list(range(1,2*L+1)),(i,ranges[i])
   c=counts[i];assert c['orbits']==burnside(S,AA[i][0],cap,L),(i,c)
   print('core',i,dict(c));maxdepth=max(maxdepth,c['depth']);total.update({k:v for k,v in c.items() if k!='depth'})
  print('TOTAL',dict(total),'maxdepth',maxdepth,'all 16 capped Burnside orbit counts agree; all first-coordinate shards disjoint and complete')
