"""Literal extrema-profile counterexample at n=2k-3; no numerical search."""
from itertools import combinations

def verify(k):
 r=k-1;n=2*r-1;P=tuple(range(n));S=tuple(range(r));a,b=r-2,r-1
 T=(a,b,*range(r,2*r-2))
 assert len(T)==r and T!=S and min(T)==a
 pairs=list(combinations(P,2));checks=0
 for I in pairs:
  U=[x for x in P if x not in I]
  O=U[:]
  if set(I).isdisjoint(S):
   i,j=O.index(a),O.index(b);assert j==i+1;O[i],O[j]=O[j],O[i]
  for Q in combinations(U,r):
   qset=set(Q);read=[x for x in O if x in qset]
   expected=(Q[0],a if Q==S else Q[-1])
   assert (read[0],read[-1])==expected,(k,I,Q,O,read,expected)
   checks+=1
 print('k=%d n=%d cards=%d subset checks=%d PASS'%(k,n,len(pairs),checks))
 return checks
if __name__=='__main__':
 print('total',sum(verify(k) for k in range(4,11)))
