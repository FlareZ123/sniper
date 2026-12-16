from itertools import combinations,product
from fractions import Fraction
from math import gcd
from collections import Counter
import time
Q=13

def representatives(o):
 allL=set(range(1,Q));seen=set();out=[]
 for L in combinations(range(1,Q),o):
  if L in seen:continue
  orbit={tuple(sorted(j*u%Q for j in L)) for u in range(1,Q)}
  seen|=orbit;out.append(L)
 return out

def row(mask,o):return (1,)+tuple((mask>>j)&1 for j in range(o))
def res(mask,L):return sum(j for i,j in enumerate(L) if mask>>i&1)%Q

def invdet(B):
 n=len(B);A=[[Fraction(x) for x in v]+[Fraction(i==j) for j in range(n)] for i,v in enumerate(B)];d=Fraction(1)
 for i in range(n):
  j=next((j for j in range(i,n) if A[j][i]),None)
  if j is None:return 0,None
  if j!=i:A[i],A[j]=A[j],A[i];d=-d
  c=A[i][i];d*=c;A[i]=[x/c for x in A[i]]
  for j in range(n):
   if j!=i and A[j][i]:
    c=A[j][i];A[j]=[x-c*y for x,y in zip(A[j],A[i])]
 return int(d),[v[n:] for v in A]

def dot(a,b):return sum(x*y for x,y in zip(a,b))
def basis(rows,n):
 # Greedy row rank over a large auxiliary prime.
 mod=1000003;E={};B=[]
 for r in rows:
  v=list(r)
  for j,e in sorted(E.items()):
   c=v[j];v=[(x-c*y)%mod for x,y in zip(v,e)]
  j=next((j for j,x in enumerate(v) if x),None)
  if j is None:continue
  c=pow(v[j],-1,mod);E[j]=[(x*c)%mod for x in v];B.append(r)
  if len(B)==n:break
 assert len(B)==n
 d,M=invdet(B);d=abs(d)
 while d!=Q:
  best=None
  for r in rows:
   v=[dot(r,col) for col in zip(*M)]
   for j,x in enumerate(v):
    t=abs(x*d)
    if 0<t<d and (best is None or t<best[0]):best=(int(t),j,r)
   if best and best[0]==Q:break
  if best is None:return B,d,M
  _,j,r=best;B[j]=r;d,M=invdet(B);d=abs(d)
 return B,d,M

def vals(c,L):
 P={(0,0)}
 for j,v in zip(L,c):P|={((r+j)%Q,s+v) for r,s in P}
 out=[set() for _ in range(Q)]
 for r,s in P:out[r].add(s)
 return out

def main():
 stats=Counter();bad=[];maxnorm=0;maxval=0;t=time.time();bases=[]
 for o in range(9,13):
  reps=representatives(o);print('o',o,'reps',len(reps),flush=True)
  for L in reps:
   fibers=[[row(m,o) for m in range(1<<o) if res(m,L)==r] for r in range(Q)]
   for r in range(Q):
    B,d,Minv=basis(fibers[r],o+1);stats['bases']+=1
    if d!=Q: print('DET',L,r,d,flush=True)
    assert d==Q
    M=[[int(Q*x) for x in v] for v in Minv]
    A=[[dot(v,col)//Q for col in zip(*M)] for v in fibers[r]]
    assert all(dot(v,col)%Q==0 for v in fibers[r] for col in zip(*M))
    lim=max(max(sum(max(0,x) for x in v),-sum(min(0,x) for x in v)) for v in A)
    maxval=max(maxval,lim);assert lim<28
    # check evaluations by subset masks; first invalid row cheap
    for b in product((0,1),repeat=o+1):
     stats['assignments']+=1
     if any(dot(v,b) not in (0,1) for v in A):continue
     stats['valid']+=1;c=tuple(dot(v,b) for v in M)[1:];norm=sum(abs(x) for x in c);maxnorm=max(maxnorm,norm)
     if sum(x!=0 for x in c)<=o-6:continue
     stats['dense']+=1
     assert all((c[i]*L[0]-c[0]*j)%Q==0 for i,j in enumerate(L))
     C=vals(c,L);N=[len(s) for s in C];g2=sum(min(2,n-1) for n in N);g3=sum(min(3,n-1) for n in N)
     stats[(o,min(N),g2,g3)]+=1
     if min(N)<2 or g2<{9:13,10:18,11:24,12:24}[o] or (o==12 and g3<30):bad.append((L,r,c,N,g2,g3))
     if norm>=Q*29:bad.append(('norm',norm))
   print('L',L,'bad',len(bad),'elapsed',round(time.time()-t,1),flush=True)
 print('stats',stats,'maxnorm',maxnorm,'maxval',maxval,'bad',len(bad),bad[:10])
 assert not bad
if __name__=='__main__':main()
