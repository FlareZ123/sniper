#!/usr/bin/env python3
from math import comb
from functools import lru_cache

@lru_cache(None)
def C(n,k):return comb(n,k) if 0<=k<=n else 0

def via_cut(a,b,c):
 m=a+b+c+1; d=min(m//2, m-max(a,b,c)-1)
 return [C(m,2*j)-sum(sum(C(s+1,i)*C(m-s-1,2*j-i) for i in range(j+1,min(s+1,2*j)+1)) for s in (a,b,c)) for j in range(d+1)]

def via_deficits(a,b,c):
 m=a+b+c+1; d=min(m//2, m-max(a,b,c)-1)
 return [sum(C(a,k)*C(b,j-l)*C(c,j-k-e+l) for e in range(2) for k in range(e,min(a,j-e)+1) for l in range(e,k+1)) for j in range(d+1)]

def direct_ehrhart(a,b,c,t):
 # Polynomial in t, directly from stars and bars; no h* formula.
 return sum(C(i+a-1,a-1)*C(j+b-1,b-1)*C(min(t,2*t-i-j)+c,c) for i in range(t+1) for j in range(t+1))

def from_ehrhart(a,b,c):
 n=a+b+c; d=min((n+1)//2, n-max(a,b,c)); L=[direct_ehrhart(a,b,c,t) for t in range(n+1)]
 return [sum((-1)**i*C(n+1,i)*L[j-i] for i in range(j+1)) for j in range(d+1)]

def scaled_horner(h,p,q):
 # Reverse h*, Horner over p/q. Invariant A_i=q^step*R_i, derivatives scaled one/two powers less.
 a=b=c=0; Q=1
 for u in h:
  a,b,c=p*a+u*Q, p*b+a, p*c+2*b
  Q*=q
 return a,b,c

def direct_cert(h,p,q):
 d=len(h)-1
 return tuple(sum(C(k,r)*(__import__('math').factorial(r))*h[d-k]*p**(k-r)*q**(d-k) for k in range(r,d+1)) for r in range(3))

if __name__=='__main__':
 from itertools import product
 count=0
 for a,b,c in product(range(1,6),repeat=3):
  H=via_cut(a,b,c)
  assert H==via_deficits(a,b,c)==from_ehrhart(a,b,c),(a,b,c,H,via_deficits(a,b,c),from_ehrhart(a,b,c))
  count+=1
 print('small triples',count)
 H=via_cut(3,561,600);assert H==via_deficits(3,561,600)
 print('degree',len(H)-1,'h0',H[0],'h1',H[1],'hd',H[-1])
 p,q=-481,318096
 A=direct_cert(H,p,q);B=scaled_horner(H,p,q);assert A==B
 x,y,z=A;gap=y*y-x*z
 assert min(A)>0 and gap<0
 print('exact signs',tuple(a>0 for a in A),gap<0,'bit lengths',*(abs(a).bit_length() for a in (*A,gap)))
 print('gap mod 10^25',gap%10**25)
