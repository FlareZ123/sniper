from itertools import product
from math import prod

def mul(A,B):
 a,b,c,e=A; f,g,h,i=B
 return (a*f+b*h,a*g+b*i,c*f+e*h,c*g+e*i)
def M(d):return (d,-1,d*(d-1),-d)
def tr(ds):
 A=(1,0,0,1)
 for d in ds:A=mul(A,M(d))
 return A[0]+A[3]
def path(ds):
 A=(1,0,0,1)
 for d in ds[:-1]:A=mul(A,M(d))
 return A[0]+A[1]*ds[-1]
def fall(d,k):return prod(d-i for i in range(k))
def direct(ds,cyc):
 n=len(ds); z=0
 for sig in product((0,1), repeat=n if cyc else n-1):
  e=[0]*n
  for i,s in enumerate(sig):e[(i+s)%n]+=1
  z+=(-1)**sum(sig)*prod(fall(d,k) for d,k in zip(ds,e))
 return z
def decrements(ds,k):
 for ds2 in product(*(range(max(0,d-k),d+1) for d in ds)):
  if sum(ds)-sum(ds2)<=k:yield ds2
N=0; Q=0
for n in range(2,7):
 for ds in product(range(1,5),repeat=n):
  assert tr(ds)==direct(ds,True) and path(ds)==direct(ds,False)
  s=sum(ds)-n
  if n%2==0:
   assert tr(ds) or any(tr(ds[:j]+(ds[j]-1,)+ds[j+1:]) for j in range(n))
  if s>=3:assert any(tr(dd) for dd in decrements(ds,3))
  assert path(ds) or path(ds[:-1]+(ds[-1]-1,))
  for p in (3,5,7):
   if max(ds)<p:
    if s>=3:assert any(tr(dd)%p for dd in decrements(ds,3))
    assert path(ds)%p or path(ds[:-1]+(ds[-1]-1,))%p
    Q+=1
  N+=1
print('integer profiles',N,'modular profiles',Q)
A=[(0,1),(0,1,3,4),(3,4,6),(0,1,3,4,6)]
assert {sum(xs)%7 for xs in product(*A) if all(xs[i]!=xs[(i+1)%4] for i in range(4))}=={0,1,3,4,5,6}
print('literal cycle witness exact')
