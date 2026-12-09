"""Exact starter construction for n=p^e*q, p<q odd primes, e>=2.
The large cases use a balanced lift and column slot allocation; a=9,q<19
uses a tiny exact DP for the five finite certificates, and a=27,q=5 is
checked by the same uniform grouping.
"""
from collections import Counter,defaultdict
from itertools import combinations,product
from math import gcd
import sys

def ceildiv(x,y):return (x+y-1)//y

def zigzag(k):return [i//2 if i%2==0 else k-1-i//2 for i in range(k)]

def pat(m,c):
 h=(m-1)//2;v=zigzag(h+1)+[2*h-x for x in reversed(zigzag(h))]
 assert len(set(v))==m
 return [c*(v[(j+1)%m]-v[j])%m for j in range(m)]

def check(n,blocks):
 S=set()
 for B in blocks:
  assert len(B)==len(set(B)) and n%len(B)==0 and gcd(sum(B),n)==len(B), (n,B)
  s=0;seen=set()
  for d in B:
   assert 1<=d<=(n-1)//2 and d not in S
   S.add(d);seen.add(s%len(B));s+=d
  assert len(seen)==len(B)
 assert all(gcd(d,n)==1 for d in range(1,(n+1)//2) if d not in S)
 return len(blocks),len(S)

def index(a,q):
 rows=defaultdict(list);cols=defaultdict(list)
 for d in range(1,(a*q+1)//2):rows[d%a].append(d);cols[d%q].append(d)
 return rows,cols

def fillpat(P,values,m):
 V=defaultdict(list)
 for d in values:V[d%m].append(d)
 out=[V[r].pop() for r in P]
 assert not any(V.values())
 return out

def balanced_A(a,q,rows):
 h=(a-1)//2;D=(a*q-1)//2;P=pat(a,q)
 vals=[q*j for j in range(1,h+1)]
 # The omitted opposite residue is -q*h; all other opposite rows are once.
 ordinary=[(1+(2*(q-1)*j)//a)*a-q*j for j in range(1,h)]
 assert all(1<=x<=D for x in ordinary)
 extras=[]
 for j in (1,h):
  choices=[d for d in rows[q*j%a] if d!=q*j and (q<7 or not extras or d%q!=extras[0]%q)]
  assert choices
  extras.append(choices[0])
 # Any one ordinary row has >=(q-1)/2 choices, all distinct mod q.
 if (sum(vals)+sum(ordinary)+sum(extras))%q==0:
  old=ordinary[0]
  choices=[d for d in rows[old%a] if d!=old and (q<11 or d%q not in {x%q for x in extras})]
  assert choices
  ordinary[0]=choices[0]
 A=fillpat(P,vals+ordinary+extras,a)
 assert gcd(sum(A),a*q)==a
 L0=ceildiv(a,2*(q-1));extra=3 if q==5 else 2 if q==7 else 1
 counts=Counter(x%q for x in A if x%q)
 assert max(counts.values(),default=0)<=L0+extra
 return A,L0,extra

def uniform5(a,A,cols):
 B=[];used=set(A);s=(a//3+1)//2
 for y in range(1,5):
  M=[d for d in cols[y] if d not in used and d%3==0]
  U={r:[d for d in cols[y] if d not in used and d%3==r] for r in (1,2)}
  assert len(M)<=s and min(map(len,U.values()))>=s-4-ceildiv(s,4)
  while len(M)>=4:
   B.append([M.pop() for _ in range(4)]+[U[1].pop()])
  if M:
   z=5-len(M)
   if z==3:V=[U[2].pop(),U[2].pop(),U[1].pop()]
   else:V=[U[2].pop() for _ in range(z)]
   B.append(M+V)
 return B

def patterns(q,R,c0):
 U=list(range(1,(q+1)//2));sc=[]
 for i in range(R//2):
  c=U[i%len(U)];sc.extend([c,(-c)%q])
 if R%2:sc.append(c0%q)
 return [pat(q,c) for c in sc],sc

def large_B(p,a,q,A,L0,extra,cols):
 s=(a//p+1)//2;h=(a-1)//2
 if (a,q)==(27,7):R=6;t=1
 else:t=ceildiv(s,q-3);R=s+t
 P,sc=patterns(q,R,p);Q=[Counter(x) for x in P];quota=Counter(x for B in P for x in B)
 M=R+ceildiv(R-R%2,q-1)+R%2
 assert max(quota.values())<=M
 assert h>=M+t+L0+extra,(a,q,h,M,t,L0,extra)
 used=set(A);available={y:[d for d in cols[y] if d not in used] for y in range(1,q)}
 D=Counter()
 if (a,q)==(27,7):
  des=sc[:];D.update(des);assert len(set(des))==6
 else:
  des=[]
  for C in Q:
   y=next(y for y in C if D[y]<t);D[y]+=1;des.append(y)
 # Reserve two distinct unit residues for each designated slot, selecting
 # classes with enough entries for all designations in that column.
 reserved=[None]*R
 for y in range(1,q):
  V=defaultdict(list)
  for d in available[y]:
   if d%p:V[d%p].append(d)
  ids=[i for i,z in enumerate(des) if y==z]
  if ids:
   two=[r for r,l in V.items() if len(l)>=len(ids)][:2];assert len(two)==2,(a,q,y,len(ids),dict((r,len(l)) for r,l in V.items()))
   for i in ids:
    reserved[i]=[V[r].pop() for r in two]
    for d in reserved[i]:available[y].remove(d)
 # Each designated slot removed from demand; all mandatory p multiples go
 # into other slots. Then arbitrary fillers. Final adjustment per block.
 vals=[[] for _ in range(R)]
 for y in range(1,q):
  slots=[i for i,C in enumerate(Q) for _ in range(C[y]-(des[i]==y))]
  mand=[d for d in available[y] if d%p==0];other=[d for d in available[y] if d%p]
  assert len(mand)<=len(slots)<=len(available[y]),(a,q,y,len(mand),len(slots),len(available[y]))
  for i,d in zip(slots,mand+other):vals[i].append(d)
 for i in range(R):
  opts=reserved[i];v=next(d for d in opts if (sum(vals[i])+d)%p);vals[i].append(v)
 return [fillpat(P[i],vals[i],q) for i in range(R)]

def a9_large(q,rows,cols):
 a=9;P=[pat(q,3),pat(q,-3)];C=[Counter(B) for B in P];Q=C[0]+C[1];h=(q-1)//2
 S={3*j%q for j in range(1,h+1)}
 bad={3%q,-3%q};des=[]
 for c in C:
  des.append(next(y for y in c if y not in S|bad|set(des)))
 T=bad|set(des);PA=pat(a,q);vals=[q*j for j in range(1,5)];demand=Counter(PA)-Counter(d%a for d in vals)
 loads=Counter()
 for x,c in demand.items():
  assert c==1
  opts=[d for d in rows[x] if d%q and d%q not in T and loads[d%q]<2]
  if len(vals)==8:d=next(d for d in opts if (sum(vals)+d)%q)
  else:d=opts[0]
  vals.append(d);loads[d%q]+=1
 A=fillpat(PA,vals,a);used=set(A);vals=[[],[]]
 for y in range(1,q):
  V=[d for d in cols[y] if d not in used]
  if y in des:
   i=des.index(y);opts=[next(d for d in V if d%3==r) for r in (1,2)];reserved=opts
   # record for later
   if i==0:res0=opts
   else:res1=opts
   V=[d for d in V if d not in opts]
  slots=[i for i,c in enumerate(C) for _ in range(c[y]-(des[i]==y))]
  mand=[d for d in V if d%3==0];other=[d for d in V if d%3]
  assert len(mand)<=len(slots)<=len(V)
  for i,d in zip(slots,mand+other):vals[i].append(d)
 for i,opts in enumerate((res0,res1)):
  vals[i].append(next(d for d in opts if (sum(vals[i])+d)%3))
 return [A]+[fillpat(P[i],vals[i],q) for i in range(2)]

def a9_small(q,rows,cols):
 a=9;PA=pat(a,q);fixed=[q*j for j in range(1,5)];demand=Counter(PA)-Counter(d%a for d in fixed)
 P=[pat(q,3),pat(q,-3)];C=[Counter(B) for B in P]
 for opt in product(*[[d for d in rows[x] if d%q] for x in demand]):
  A=fixed+list(opt)
  if sum(A)%q==0:continue
  used=set(A);DP={(0,0):([],[])}
  for y in range(1,q):
   V=[d for d in cols[y] if d not in used];M={d for d in V if d%3==0};nd={}
   for B0 in combinations(V,C[0][y]):
    for B1 in combinations([d for d in V if d not in B0],C[1][y]):
     if not M.issubset(B0+B1):continue
     for (r,s),(L,K) in DP.items():nd[((r+sum(B0))%3,(s+sum(B1))%3)]=(L+list(B0),K+list(B1))
   DP=nd
   if not DP:break
  for (r,s),(L,K) in DP.items():
   if r and s:return [fillpat(PA,A,a),fillpat(P[0],L,q),fillpat(P[1],K,q)]
 return None

def construct(p,e,q):
 a=p**e;rows,cols=index(a,q)
 if a==9:
  B=a9_large(q,rows,cols) if q>=19 else a9_small(q,rows,cols)
  return B
 A,L0,extra=balanced_A(a,q,rows)
 if p==3 and q==5:
  return [A]+uniform5(a,A,cols)
 return [A]+large_B(p,a,q,A,L0,extra,cols)

def prime(n):return n>=2 and all(n%d for d in range(2,int(n**.5)+1))
if __name__=='__main__':
 for q in (5,7,11,13,17):
  B=construct(3,2,q);print('SMALL',9*q,B if B is not None else 'FAIL',flush=True)
  if B:check(9*q,B)
 cnt=0;mx=0
 for p in (3,5,7,11,13,17,19,23,29,31):
  for e in range(2,8):
   a=p**e
   for q in range(p+2,200,2):
    if not prime(q) or a*q>500000:continue
    B=construct(p,e,q)
    if B is None:print('SKIP',p,e,q,flush=True);continue
    check(a*q,B);cnt+=1;mx=max(mx,a*q)
 print('PASS',cnt,'max',mx,flush=True)
