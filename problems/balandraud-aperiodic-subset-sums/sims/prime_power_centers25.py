from itertools import product,combinations
from fractions import Fraction
from math import prod
from collections import Counter
import prime_thirteen_two25 as c
def setup(ds):
 Q=prod(ds); coords=list(product(*(range(d) for d in ds))); ix={x:i for i,x in enumerate(coords)}
 add=[[ix[tuple((a+b)%d for a,b,d in zip(x,y,ds))] for y in coords] for x in coords];return Q,add
def row_rref(rows,n):
 R=[list(map(Fraction,r)) for r in rows];rank=0;piv=[];ds=[]
 for j in range(n):
  k=next((k for k in range(rank,len(R)) if R[k][j]),None)
  if k is None:continue
  R[k],R[rank]=R[rank],R[k];v=R[rank][j];ds.append(v);R[rank]=[x/v for x in R[rank]]
  for k in range(len(R)):
   if k==rank:continue
   v=R[k][j]
   if v:R[k]=[x-v*y for x,y in zip(R[k],R[rank])]
  piv.append(j);rank+=1
 return R[:rank],piv,ds
def data(ds,L):
 Q,add=setup(ds);o=len(L);end=(1<<o)-1;R=[[] for _ in range(Q)];lab=[0]*(end+1);Z=[{0} for _ in range(end+1)];good=[False]*(end+1)
 for m in range(end+1):
  if m:
   j=(m&-m).bit_length()-1;s=m^(1<<j);lab[m]=add[lab[s]][L[j]];Z[m]=Z[s]|{add[x][L[j]] for x in Z[s]}
   good[m]=any(good[m^(1<<j)] for j in range(o) if m>>j&1) or all(add[x][L[j]] in Z[m] for j in range(o) if m>>j&1 for x in Z[m])
  R[lab[m]].append(tuple((m>>j)&1 for j in range(o)))
 return R,good,lab
def constant(ds,L,k):
 Q=prod(ds);R,good,_=data(ds,L);o=len(L);dif=[[[x-y for x,y in zip(r,R[a][0])] for r in R[a][1:]] for a in range(Q)];bad=[]
 for labs in combinations(range(Q),k):
  rows=[r for a in labs for r in dif[a]];rr,piv,ds0=row_rref(rows,o)
  assert all(abs(v.numerator)<17 and v.denominator<17 for v in ds0),(ds,L,labs,ds0)
  if Q==4:assert all(abs(v.numerator)&(abs(v.numerator)-1)==0 and v.denominator&(v.denominator-1)==0 for v in ds0)
  z=sum(1<<j for i,j in enumerate(piv) if sum(bool(x) for x in rr[i])==1)
  if not good[z]:bad.append((labs,len(piv),z,rr))
 print('const',ds,L,k,'bad',len(bad),'/',len(list(combinations(range(Q),k))));return bad
def two(ds,L):
 Q=prod(ds);R,good,lab=data(ds,L);o=len(L);stats=Counter();bad=[];norm=0;limit=0
 for y,rows in enumerate(R):
  rows=[(1,)+r for r in rows];rr,piv,ds0=row_rref(rows,o+1)
  assert len(piv)==o+1
  B=[]
  for r in rows:
   if len(row_rref(B+[r],o+1)[1])>len(B):B.append(r)
   if len(B)==o+1:break
  d,M=c.invdet(B);d=abs(d);assert d==8,(ds,y,d);M=[[int(d*x) for x in v] for v in M]
  A=[[c.dot(row,col) for col in zip(*M)] for row in rows]
  assert all(x%d==0 for a in A for x in a);assert all(sum(max(0,x) for x in a)<16*d and sum(max(0,-x) for x in a)<16*d for a in A)
  for a in A:limit=max(limit,sum(max(0,x) for x in a),sum(max(0,-x) for x in a))
  for b in product((0,1),repeat=o+1):
   stats['assign']+=1
   if not all(c.dot(a,b) in (0,d) for a in A):continue
   stats['valid']+=1;v=[c.dot(row,b) for row in M[1:]];z=sum(1<<i for i,x in enumerate(v) if not x)
   if good[z]:stats['period']+=1;continue
   stats['nonperiod']+=1;norm=max(norm,sum(abs(x) for x in v));S=[set() for _ in range(Q)]
   for m in range(1<<o):S[lab[m]].add(sum(v[j] for j in range(o) if m>>j&1))
   for s in S:assert all((a-b)%d==0 and abs(a-b)<17*d for a,b in combinations(s,2))
   count=[len(s) for s in S];gain=sum(min(2,k-1) for k in count)
   if min(count)<2 or gain<9:bad.append((ds,y,v,count,gain))
 print('two',ds,'stats',stats,'bad',len(bad),'norm',norm,'limit',limit);return bad
if __name__=='__main__':
 for ds in ((4,),(2,2)):assert not constant(ds,list(range(1,4)),4)
 for ds,masks in [((8,),[(93,7),(119,4)]),((4,2),[(103,7),(118,7)]),((2,2,2),[])]:
  for m,k in masks:assert not constant(ds,[j for j in range(1,8) if m>>(j-1)&1],k)
 for ds in ((8,),(4,2),(2,2,2)):assert not two(ds,list(range(1,8)))
