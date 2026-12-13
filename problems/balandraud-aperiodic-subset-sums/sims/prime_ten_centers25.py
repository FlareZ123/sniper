import prime_thirteen_two25 as c
from itertools import product,combinations
from math import gcd
from collections import Counter
Q=10;c.Q=Q
P=23

def periodic(L,C):
 z=[j for j,v in zip(L,C) if v==0]
 for k in range(1,len(z)+1):
  for J in combinations(z,k):
   Z={0}
   for j in J:Z|={(a+j)%Q for a in Z}
   if len(Z)==Q//gcd(Q,*J):return True
 return False

def main():
 stats=Counter();bad=[];maxlim=0;maxnorm=0;examples={}
 for o in (8,9):
  reps=[];seen=set()
  for L in combinations(range(1,Q),o):
   if L in seen:continue
   reps.append(L);seen|={tuple(sorted(j*u%Q for j in L)) for u in range(1,Q) if gcd(u,Q)==1}
  for L in reps:
   fibers=[[c.row(m,o) for m in range(1<<o) if c.res(m,L)==r] for r in range(Q)]
   assert all(fibers)
   for r in range(Q):
    B,d,Minv=c.basis(fibers[r],o+1);assert d==Q,(L,r,d);M=[[int(Q*x) for x in v] for v in Minv]
    A=[[c.dot(v,col)//Q for col in zip(*M)] for v in fibers[r]]
    assert all(c.dot(v,col)%Q==0 for v in fibers[r] for col in zip(*M))
    lim=max(max(sum(max(0,x) for x in v),-sum(min(0,x) for x in v)) for v in A);maxlim=max(maxlim,lim);assert lim<P-1
    stats['bases']+=1
    for b in product((0,1),repeat=o+1):
     stats['assignments']+=1
     if any(c.dot(v,b) not in (0,1) for v in A):continue
     stats['valid']+=1;C=tuple(c.dot(v,b) for v in M)[1:]
     if periodic(L,C):stats['periodic']+=1;continue
     stats['nonperiodic']+=1;norm=sum(abs(x) for x in C);maxnorm=max(maxnorm,norm)
     i=next(i for i,j in enumerate(L) if gcd(j,Q)==1);assert all((C[k]*L[i]-C[i]*j)%Q==0 for k,j in enumerate(L));assert norm<Q*P
     N=list(map(len,c.vals(C,L)));g2=sum(min(2,n-1) for n in N);stats[(o,min(N),g2)]+=1
     if min(N)<2 or g2<(11 if o==8 else 16):bad.append((L,r,C,N,g2))
   print(L,'bad',len(bad),flush=True)
 print('stats',stats,'maxlim',maxlim,'maxnorm',maxnorm,'bad',len(bad),bad[:10]);assert not bad
if __name__=='__main__':main()
