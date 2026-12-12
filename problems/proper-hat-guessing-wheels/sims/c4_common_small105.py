"""Exact certificate: ordinary fractional C4 <25/8. No external optimizer."""
from fractions import Fraction as Q
from itertools import product
import time
T=Q(8,25);N=30
F=[''.join(map(str,f)) for f in product(range(2),repeat=4) if any(f)]
C=list(product(range(2),repeat=2))
X={
'1000':[590,154,81,142,0,-31,-108,-355,-4,-198,-197,-200,-421,-453,-415,-586,-295,-291,-292,-316,-290,-288,-296,-304,-324,-333,-332,-327,-320,-316],
'0001':[370,361,285,71,0,0,0,0,-20,-150,-374,-450,-349,0,0,0,-190,-204,-209,-145,-239,-288,-296,-304,-220,-171,-163,-161,-186,-145],
'0010':[33,48,119,324,516,429,324,431,184,355,510,538,696,383,345,344,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
'0100':[170,205,189,114,0,267,221,179,152,116,67,13,-10,439,246,0,-267,-255,-235,-212,0,0,0,0,0,0,0,0,0,0],
'1100':[-900,-378,-374,-603,-1071,-804,-185,-148,-35,0,0,0,30,-205,-824,-515,0,-9,-50,-91,-110,-82,-57,-40,-29,-22,-18,-12,-4,-1],
'1001':[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-592,-638,-654,-657,-637,-666,-668,-661,-660,-690,-702,-707,-714,-717,-637],
'0011':[0,0,0,0,0,0,0,0,0,0,0,0,78,173,169,851,448,450,448,491,427,398,387,367,366,369,375,380,383,491],
'0110':[613,639,595,672,763,771,406,369,186,32,67,0,140,309,87,517,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
'1010':[0,0,0,0,0,0,-206,-291,-10,-166,-13,0,-323,-636,-626,-121,-52,-44,-42,-85,-25,0,0,0,0,0,0,0,0,-85],
'0101':[267,178,157,160,308,0,0,-16,-43,0,-108,-103,0,314,1460,497,-25,0,0,0,0,0,0,0,0,0,0,0,0,0],
'1110':[0,28,32,0,-308,-300,0,0,0,-84,0,-25,-177,-794,-1442,-456,0,-31,-65,-107,-135,-124,-105,-42,-27,-12,0,0,-4,-19],
'1101':[-398,0,0,-152,-357,-664,0,7,76,109,9,0,0,-548,0,-510,-339,-203,-69,-53,-177,-81,0,0,0,0,0,0,0,0],
'1011':[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
'0111':[303,223,268,477,944,406,87,94,0,0,0,7,0,0,1210,972,72,0,0,0,0,0,0,0,0,0,0,0,0,0],
'1111':[0,0,0,0,0,-567,-159,0,0,0,0,0,-96,-793,-212,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]}
I=[2512,2658,2658,2051,1231,2267,3544,3454,3684,3806,3337,3274,3681,4805,4731,1825,2334,1915,1599,1419,1119,908,765,636,541,433,324,230,145,388]

def simplex(A,b,c):
 """Untrusted exact two-phase simplex. Independently check every dual column."""
 m=len(b);n=len(c);R=[]
 for i in range(m):
  row=[Q(v) for v in A[i]]+[Q(int(i==j)) for j in range(m)]+[Q(b[i])]
  if b[i]<0:row=[-x for x in row];row[n+i]=1
  R.append(row)
 B=list(range(n,n+m));nc=n+m
 def pivot(i,j):
  p=R[i][j];R[i]=[x/p for x in R[i]];v=R[i]
  for k,r in enumerate(R):
   if k==i or not r[j]:continue
   d=r[j];R[k]=[x-d*y for x,y in zip(r,v)]
  B[i]=j
 def run(c,cols):
  while True:
   cb=[c[k] for k in B];bs=set(B);j=None
   for k in range(cols):
    if k in bs:continue
    if c[k]-sum(a*r[k] for a,r in zip(cb,R) if a)<0:j=k;break
   if j is None:return sum(a*r[-1] for a,r in zip(cb,R))
   elig=[(r[-1]/r[j],B[i],i) for i,r in enumerate(R) if r[j]>0]
   if not elig:raise ArithmeticError('unbounded')
   _,_,i=min(elig);pivot(i,j)
 z=run([0]*n+[1]*m,nc)
 if z>0:return None
 assert z==0
 i=0
 while i<len(B):
  if B[i]<n:i+=1;continue
  assert R[i][-1]==0
  j=next((k for k in range(n) if k not in B and R[i][k]),None)
  if j is None:del B[i];del R[i]
  else:pivot(i,j);i+=1
 val=run(list(c)+[0]*m,n)
 u=[sum(Q(c[k])*r[n+j] for k,r in zip(B,R)) for j in range(m)]
 assert all(sum(u[i]*A[i][j] for i in range(m))<=c[j] for j in range(n))
 assert sum(u[i]*b[i] for i in range(m))==val
 return val

def check():
 def flip(f):return f[2]+f[1]+f[0]+f[3]
 def prev(f):return f[-1]+f[:-1]
 def adj(x,y):
  A=[]
  for a,b in C:
   A.append([int(int(f[0])==a and int(f[1])==b) for f in F]+[-Q((x+p if a else N-x-p)*(y+q if b else N-y-q),N*N) for p,q in C])
  for a in range(2):
   A.append([int(int(f[0])==a and f[2]=='1') for f in F]+[-T*Q(x+p if a else N-x-p,N) for p,q in C])
  for a in range(2):
   A.append([int(int(f[1])==a and f[3]=='1') for f in F]+[-T*Q(y+q if a else N-y-q,N) for p,q in C])
  A.append([0]*len(F)+[1]*4)
  return simplex(A,[0]*8+[1],[-4*(X[f][x]+X[flip(prev(f))][y]) for f in F]+[0]*4)
 def common(x,y,z):
  G=[f for f in F if int(f[1])==z]
  A=[[1]*len(G)+[-1]*4,[int(f[0]) for f in G]+[-Q(x+p,N) for p,q in C],[int(f[2]) for f in G]+[-Q(y+q,N) for p,q in C],[int(f[3]) for f in G]+[-T]*4,[0]*len(G)+[1]*4]
  return simplex(A,[0,0,0,0,1],[4*(X[f][x]+X[flip(f)][y]) for f in G]+[I[x]*(Q(y+q,N)-T)+I[y]*(Q(x+p,N)-T) for p,q in C])
 a=[];b=[];start=time.time()
 for x,y in product(range(N),repeat=2):
  p,q=N-x-1,N-y-1
  if p*q<=T*N*(p+q):
   v=adj(x,y);assert v is not None;a.append(v)
  for z in range(2):
   if z or x+y+2>=N*(1-T):
    v=common(x,y,z);assert v is not None;b.append(v)
 assert len(a)==732 and len(b)==1610
 assert min(a)==Q(136,25) and min(b)==Q(-64,25)
 assert min(a)+min(b)==Q(72,25)>0
 print('PASS',len(a),len(b),'gap',min(a)+min(b),'seconds',round(time.time()-start,2))
if __name__=='__main__':check()
