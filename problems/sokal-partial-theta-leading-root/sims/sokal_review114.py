from fractions import Fraction
from math import comb
N=27
def mul(a,b):
 return [sum(a[k]*b[n-k] for k in range(n+1)) for n in range(N+1)]
def power(a,j):
 v=[1]+[0]*N
 for i in range(j):v=mul(v,a)
 return v
a=[1]+[0]*N
for i in range(N):
 b=[1]+[0]*N
 for j in range(2,N+2):
  e=j*(j-1)//2
  if e>N:break
  p=power(a,j)
  for n in range(e,N+1):b[n]+=(-1)**j*p[n-e]
 a=b
# Independent Euler transform by product division, not logarithmic recurrence.
def euler(a):
 b=a[:]; c=[0]*(N+1)
 for n in range(1,N+1):
  c[n]=b[n]
  # Multiply by (1-z^n)^(c[n]); generalized binomial exact.
  poly=[0]*(N+1);poly[0]=1
  for j in range(1,N//n+1):
   poly[j*n]=-poly[(j-1)*n]*(c[n]-j+1)//j
  b=mul(b,poly)
  assert all(t==0 for t in b[1:n+1])
 return c
c=euler(a)
p=euler([2**i for i in range(N+1)])
inv=[1]+[0]*N
for n in range(1,N+1):inv[n]=-sum(a[k]*inv[n-k] for k in range(1,n+1))
t=[1]+[-x for x in inv[1:]]
d=euler(t)
def dif(a,n,r):return sum((-1)**j*comb(r,j)*a[n-j] for j in range(r+1))
assert [dif(c,n,4) for n in range(5,13)]==[3,0,15,15,82,180,590,1591]
assert all(dif(p,n,4)>0 for n in range(13,28))
assert all(sum(Fraction(comb(4,j)*2**((n-j)//k)*((n-j)//k+1),2**n*(n+1)) for k in range(2,n+1) for j in range(5) if (n-j)%k==0)<1 for n in range(5,20))
assert all(dif(d,n,2)>=0 for n in range(3,N+1))
assert [n for n in range(3,N+1) if dif(d,n,2)==0]==[5]
print('Independent exact product-division replay: both conjecture prefixes and fourth-difference correction bounds PASS')
print('c[1:13]=',c[1:13], 'd[1:13]=', d[1:13])
