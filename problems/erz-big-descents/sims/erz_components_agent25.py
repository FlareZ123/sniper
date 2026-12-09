from collections import Counter
from math import comb
import sys

def conv(a,b):
 c=Counter()
 for (i,k),x in a.items():
  for (j,l),y in b.items():
   if i+j<=N:c[i+j,k+l]+=x*y
 return c

def stats(p):
 n=len(p); rb=int(n>0 and p[0]>1)+sum(b-a>1 for a,b in zip(p,p[1:])); sizes=[];mx=0;last=0
 for i,x in enumerate(p,1):
  mx=max(mx,x)
  if mx==i:sizes.append(i-last);last=i
 f=sizes.count(1);c=len(sizes)-f;r=0
 for s in sizes:
  if s!=1:break
  r+=1
 return n,rb,f,c,r,max(sizes,default=0)

N=int(sys.argv[1]) if len(sys.argv)>1 else 12
C=Counter();I=Counter()
for n in range(N+1):
 for k in range(n or 1):C[n,k]=comb(n,k)*comb(n,k+1)//n if n else 1
for n in range(2,N+1):
 for k in range(1,n):
  I[n,k]=C[n-1,k-1]+I[n-1,k]-I[n-1,k-1]
  assert I[n,k]>=0
Ip=[Counter({(0,0):1})]
for c in range(N//2):Ip.append(conv(Ip[-1],I))
I={key:v for key,v in I.items() if v}
expected=Counter(); expgiant=Counter()
for n in range(N+1):expected[n,0,n,0,n]+=1
for c in range(1,len(Ip)):
 for (d,k),v in Ip[c].items():
  if not v:continue
  for n in range(d,N+1):
   f=n-d
   for r in range(f+1):
    g=f-r
    if not g:expected[n,k,f,c,r]+=v
    else:
     for j in range(1,min(c,g)+1):expected[n,k+j,f,c,r]+=v*comb(c,j)*comb(g-1,j-1)
# Mark a unique component of size d>n/2 in one of c positions.
for (d,k),v in I.items():
 for c in range(1,len(Ip)):
  for (e,l),w in Ip[c-1].items():
   if not w:continue
   for n in range(d+e,min(N,2*d-1)+1):
    f=n-d-e
    for r in range(f+1):
     g=f-r
     if not g:expgiant[n,k+l,f,c,r,d]+=c*v*w
     else:
      for j in range(1,min(c,g)+1):expgiant[n,k+l+j,f,c,r,d]+=c*v*w*comb(c,j)*comb(g-1,j-1)
actual=Counter(); giant=Counter(); actualI=Counter(); hist=Counter(); total=0
level=[()]
for n in range(N+1):
 for p in level:
  total+=1
  n,k,f,c,r,d=stats(p); actual[n,k,f,c,r]+=1
  if d>n//2 and d>=2:giant[n,k,f,c,r,d]+=1
  if c==1 and f==0:actualI[n,k]+=1
  if n>=2:hist[n,k]+=1
 if n==N:break
 next_level=[]
 for p in level:
  # Insert maximum before any increasing suffix; once a descent is crossed, stop.
  for i in range(n,-1,-1):
   if i<n-1 and p[i]>p[i+1]:break
   next_level.append(p[:i]+(n+1,)+p[i:])
 level=next_level
assert actual==+expected, (actual-expected,expected-actual)
assert actualI==Counter(I)
assert giant==+expgiant, (giant-expgiant,expgiant-giant)
print('321 avoiders',total,'joint cells',len(actual),'indecomposable cells',len(actualI),'marked giant cells',len(giant))
