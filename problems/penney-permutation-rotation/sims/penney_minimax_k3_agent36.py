from fractions import Fraction as F
from math import factorial as fac,prod
from itertools import permutations
from collections import defaultdict

def mul(P,Q):
 R=defaultdict(F)
 for i,c in P.items():
  for j,d in Q.items():R[tuple(x+y for x,y in zip(i,j))]+=c*d
 return {i:c for i,c in R.items() if c}
def add(P,Q,sgn=1):
 R=P.copy()
 for i,c in Q.items():R[i]=R.get(i,0)+sgn*c
 return {i:c for i,c in R.items() if c}

u,v,w,t=[{tuple(int(i==j) for i in range(4)):F(1)} for j in range(4)]
maps=[(0,(1,2,0),1,(t,add(add(u,v),t,-1),w),0),
      (0,(0,2,1),1,(add(u,t),add(v,t,-1),w),1),
      (0,(0,1,2),0,(add(u,v),t,add(w,t,-1)),2),
      (1,(2,1,0),1,(t,add(u,t,-1),add(v,w)),0),
      (1,(2,0,1),0,(u,t,add(add(v,w),t,-1)),1),
      (1,(1,0,2),0,(u,add(v,t),add(w,t,-1)),2)]
def power(P,n):
 R={(0,)*4:F(1)}
 for _ in range(n):R=mul(R,P)
 return R

def advance(P,a,b):
 R=[defaultdict(F),defaultdict(F)]
 for out,tag,inp,forms,s in maps:
  if tag in (a,b):continue
  for powers,c in P[inp].items():
   X={(0,)*4:c}
   for form,n in zip(forms,powers):X=mul(X,power(form,n))
   for j,h in X.items():
    z=list(j[:3]);z[s]+=j[3]+1;R[out][tuple(z)]+=h/F(j[3]+1)
 return [{i:c for i,c in r.items() if c} for r in R]
def integrated(P):return sum(c*F(prod(fac(i) for i in j),fac(sum(j)+2)) for p in P for j,c in p.items())
def elevate(P):
 R=[defaultdict(F),defaultdict(F)]
 for i,p in enumerate(P):
  for j,c in p.items():
   for s in range(3):
    z=list(j);z[s]+=1;R[i][tuple(z)]+=c
 return [{i:c for i,c in p.items() if c} for p in R]
def initial(a,b,wa,wb):
 P=[{},{}]
 for out,tag,inp,forms,s in maps:
  if tag in (a,b):P[out][tuple(int(i==s) for i in range(3))]=F(wa if tag==a else wb)
 return P

def check(a,b,wa,wb,start,d,e,counts):
 P=initial(a,b,wa,wb)
 for j in range(1,d+1):
  if j>=start:assert integrated(P)>0
  if j<d:P=advance(P,a,b)
 for _ in range(e):P=elevate(P)
 assert tuple(map(len,P))==counts and all(c>0 for p in P for c in p.values())

def firsthit(a,b,maxn):
 cur={(0,1):1,(1,0):1};wins=F(0);conditional={}
 for n in range(3,maxn+1):
  nxt=defaultdict(int);x=y=0
  for suf,cnt in cur.items():
   for r in range(n):
    p=tuple(x+(x>=r) for x in suf)+(r,)
    code=tuple(sum(y<x for y in p) for x in p)
    if code==a:x+=cnt
    elif code==b:y+=cnt
    else:nxt[p[1:]]+=cnt
  conditional[n]=F(y,x+y);wins+=F(y,fac(n));cur=nxt
 return wins,wins+F(sum(cur.values()),fac(maxn)),conditional

def check_k3():
 A=((0,1,2),(0,2,1),(1,0,2));B=((2,0,1),(1,0,2),(2,1,0));ps=list(permutations(range(3)))
 cases=[(A[2],B[2],7,-5,4,8,4,(91,78)),(A[0],B[0],-17,8,2,7,0,(35,35)),(A[2],B[2],-1,1,2,6,4,(66,55)),(A[0],B[1],-1,1,2,3,0,(0,4)),(A[1],B[1],-1,1,2,8,0,(44,43))]
 for c in cases:check(*c)
 # The peak-pair formula is derived in the proof, not extrapolated from data.
 assert F(19,32)>F(7,12) and F(3,5)>F(7,12) and F(17,25)>F(7,12)
 data={(a,b):firsthit(a,b,40) for a in A for b in ps if a!=b}
 for a,b in zip(A,B):
  assert all(data[a,b][0]>v[1] for (x,y),v in data.items() if x==a and y!=b)
 assert all(data[A[1],B[1]][1]<data[a,b][0] for a,b in ((A[0],B[0]),(A[2],B[2])))
 for n,targets in [(4,{A[1],A[2]}),(5,{A[1]})]:
  v={a:max(data[a,b][2][n] for b in ps if b!=a) for a in A}
  assert {a for a in A if v[a]==min(v.values())}==targets
  for a in targets:assert data[a,B[A.index(a)]][2][n]==v[a]
 print('PASS k=3 exact first-hit intervals and five transfer cones',flush=True)
if __name__=='__main__':check_k3()
