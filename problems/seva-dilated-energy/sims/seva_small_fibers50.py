from itertools import product,combinations_with_replacement
from collections import Counter
from math import gcd
import sys

def primitive(v):
 g=gcd(*v);assert g>0
 return tuple(x//g for x in v)
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def split(C,h):
 p=[dot(h,v) for v in C]
 P=[i for i,x in enumerate(p) if x>0];N=[i for i,x in enumerate(p) if x<0]
 if not P or not N:
  yield C;return
 i,j=P[0],N[0];w=primitive(tuple(p[i]*b-p[j]*a for a,b in zip(C[i],C[j])))
 A=list(C);A[i]=w;B=list(C);B[j]=w
 yield from split(tuple(A),h);yield from split(tuple(B),h)

def cert(m):
 assert m in (3,4)
 n=m; a=[tuple(int(j>=i) for j in range(n)) for i in range(n)];forms=Counter();planes=set()
 for i,j,k in product(range(n),repeat=3):
  b,c=sorted([j,k])
  for s in [1,-1]:
   f=tuple(2*a[i][t]-m*(a[b][t]+s*a[c][t]) for t in range(n))
   if max(f)<=0:continue
   forms[f]+=s
   if min(f)<0:
    h=primitive(f);sgn=next(x for x in h if x);planes.add(tuple(x if sgn>0 else -x for x in h))
 forms={f:c for f,c in forms.items() if c}
 planes=sorted(planes,key=lambda h:(sum(x!=0 for x in h),h))
 units=tuple(tuple(int(i==j) for j in range(n)) for i in range(n))
 cones=[units]
 for h in planes:
  cones=[D for C in cones for D in split(C,h)]
  print('plane',h,'cones',len(cones),flush=True)
 triples=list(combinations_with_replacement(range(n),3))
 zeros=0;zero_rays=set()
 for C in cones:
  A=[[dot(v,f) for f in a] for v in C]
  S=list(map(sum,A));B=[sum((2*i+1)*v for i,v in enumerate(x)) for x in A]
  Q=[[dot(x,y) for y in A] for x in A];active=[]
  for f,c in forms.items():
   L=[dot(v,f) for v in C]
   if max(L)>0:
    assert min(L)>=0
    active.append((L,c))
  d={}
  for i,j,k in triples:
   v=3*(24*m-8)*S[i]*S[j]*S[k]-24*m*(Q[i][j]*B[k]+Q[i][k]*B[j]+Q[j][k]*B[i])-3*sum(c*L[i]*L[j]*L[k] for L,c in active)
   assert v>=0,(m,C,i,j,k,v)
   zeros+=v==0;d[i,j,k]=v
  inds=[i for i in range(n) if d[i,i,i]==0]
  zero_rays.update(C[i] for i in inds)
  for i,j in combinations_with_replacement(inds,2):
   if i<j:assert d[i,i,j]>0 or d[i,j,j]>0
 assert zero_rays==set(units)
 assert (len(planes),len(forms),len(cones),zeros)=={3:(10,16,60,15),4:(34,38,142560,304)}[m]
 print('PASS',m,len(planes),len(forms),len(cones),zeros,'zero rays',sorted(zero_rays))
if __name__=='__main__':cert(int(sys.argv[1]))
