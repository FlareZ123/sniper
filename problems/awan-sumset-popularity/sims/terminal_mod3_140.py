"""Exact endpoint-residue certificate: both-nonstraddling terminal masks.
No restriction on actual path length. Exhaust SL2(F3) and terminal masks.
"""
from itertools import product
from collections import Counter

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def row(a=(0,0),b=(0,0),c=(0,0)): return a+b+c
def rank(M,p=3):
 M=[list(x%p for x in r) for r in M];k=0
 for j in range(len(M[0])):
  x=next((x for x in range(k,len(M)) if M[x][j]),None)
  if x is None:continue
  M[x],M[k]=M[k],M[x];M[k]=[x*pow(M[k][j],-1,p)%p for x in M[k]]
  for i in range(len(M)):
   if i!=k:
    v=M[i][j];M[i]=[(a-v*b)%p for a,b in zip(M[i],M[k])]
  k+=1
 return k

def matrix(P,Q,root,kind,far):
 p,q=(1,0),(0,1);delta,alpha,beta=root;e,i,j=far
 X,Y=row(a=p),row(b=q);A=row(a=sub(p,q));qc=row(c=q)
 f=[(1,A),(1,X),(1,Y),(-(1-alpha),add(add(A,Y),qc)),(-(1-beta),sub(X,qc)),(-delta,add(X,Y))]
 R=add(P,Q);d=add(row(a=P),row(b=Q));a=row(a=R);b=row(b=R);pc=row(c=P);qc=row(c=Q)
 if kind=='a': f.extend(((1,a),(e,d),(-i,add(d,qc)),(-j,sub(a,qc))))
 else:f.extend(((1,b),(e,d),(-i,sub(d,pc)),(-j,add(b,pc))))
 M=[[sum(s*L[x]*L[y] for s,L in f)%3 for y in range(6)] for x in range(6)]
 H=[[(P[x]*Q[y]+Q[x]*P[y]-p[x]*q[y]-q[x]*p[y])*2%3 for y in range(2)] for x in range(2)]
 # 2 c^T H(a-b-c)
 for x,y in product(range(2),repeat=2):
  M[x][4+y]+=H[x][y];M[4+y][x]+=H[x][y]
  M[2+x][4+y]-=H[x][y];M[4+y][2+x]-=H[x][y]
  M[4+x][4+y]-=2*H[x][y]
 return [[x%3 for x in r] for r in M]

if __name__=='__main__':
 root=[(0,0,0)]+[(1,a,b) for a,b in product(range(2),repeat=2)]
 far=[(1,1,1)]+[(0,i,j) for i,j in product(range(2),repeat=2)]
 cnt=Counter();bad=set()
 for m,n,r,s in product(range(3),repeat=4):
  if (m*s-n*r)%3!=1:continue
  P,Q=(m,n),(r,s)
  for rm,fm,kind in product(root,far,['a','b']):
   R=rank(matrix(P,Q,rm,kind,fm));cnt[R]+=1
   if R<=2:bad.add((rm,kind,fm,P,Q,R))
 reps=[
  ((0,0,0),'a',(1,1,1),(1,1),(0,1)),
  ((0,0,0),'b',(1,1,1),(1,2),(2,2)),
  ((1,0,0),'a',(0,0,0),(1,2),(0,1)),
  ((1,0,0),'a',(0,1,1),(1,2),(0,1)),
  ((1,0,1),'a',(0,0,1),(1,2),(0,1)),
  ((1,1,0),'a',(0,1,0),(1,2),(0,1)),
  ((1,1,1),'a',(0,1,1),(1,2),(0,1))]
 expected={(rm,k,fm,tuple(sign*x%3 for x in P),tuple(sign*x%3 for x in Q),2)
           for rm,k,fm,P,Q in reps for sign in (-1,1)}
 assert cnt==Counter({6:568,5:352,4:178,3:88,2:14}),cnt
 assert bad==expected,(bad-expected,expected-bad)
 print('PASS 1200 endpoint-residue masks:',dict(sorted(cnt.items())))
 print('14 rank-two cases match the seven characteristic-zero proofs and simultaneous negations.')
