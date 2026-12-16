#!/usr/bin/env python3
from itertools import combinations
N=13;K=7
I={tuple(sorted((x,y))) for P in ([0,1,2,3,4,5,6,0],[0,7,8,9,10,11,12,0]) for x,y in zip(P,P[1:])}
def e(a,b):return tuple(sorted((a,b)))
A=set(combinations(range(N),2))-I
def path(a,b,L,used,allowed=None):
 # a=13 denotes virtual new anchor with edges to allowed vertices.
 def dfs(v,d,seen,P):
  if d==1:
   return P+[b] if e(v,b) in A and e(v,b) not in used else None
  for w in range(N):
   if w in seen or (v==13 and w not in allowed) or (v!=13 and e(v,w) not in A) or e(v,w) in used:continue
   R=dfs(w,d-1,seen|{w},P+[w])
   if R:return R
  return None
 return dfs(a,L,{a,b},[a])
def pack(a,b,L,count,allowed=None):
 used=set();paths=[]
 for _ in range(count):
  P=path(a,b,L,used,allowed)
  if P is None:return None
  assert len(P)==L+1 and len(set(P))==len(P) and P[0]==a and P[-1]==b
  E={e(x,y) for x,y in zip(P,P[1:])}
  assert not E&used
  assert all(edge in A or (edge[1]==13 and edge[0] in allowed) for edge in E)
  paths.append(P);used.update(E)
 return paths
def main():
 count=0
 for a in range(1,N):
  for b in range(1,N):
   if a==b:continue
   for p in range(1,6):
    assert pack(a,b,K-p,p+1) is not None,(a,b,p)
    count+=1
 print('old endpoint packs',count);assert count==660
 for a in range(N):
  for b in range(N):
   if a!=b:assert pack(a,b,K-1,1) is not None
 print('old antipodal tails',N*(N-1))
 count=0
 for r in (1,2):
  for ends in combinations(range(1,N),r):
   T=set(range(1,N))-set(ends)
   for b in sorted(T):
    for p in range(1,6):
     assert pack(13,b,K-p,p+1,T) is not None,(ends,b,p)
     count+=1
 print('new anchor packs',count);assert count==3960
 for s in range(1,13):
  ham=[1,2,3,4,5,6,0,7,8,9,10,11,12]
  P=next(ham[i:i+s+1] for i in range(13-s) if ham[i]!=0 and ham[i+s]!=0)
  assert all(e(a,b) in I for a,b in zip(P,P[1:])); print('ear old path length',s,'endpoints',P[0],P[-1])
if __name__=='__main__':main()
