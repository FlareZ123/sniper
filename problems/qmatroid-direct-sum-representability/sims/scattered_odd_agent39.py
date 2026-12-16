"""Literal independent product check for binary scattered subspaces of F_{2^d}^3."""
from itertools import product
CASES=[(5,37,[1,32,1024,16882,28885,535,28339]),(7,131,[1,128,16384,24131,452074,227998,765968,1637610,384272,1591236])]
def deg(a):return a.bit_length()-1
def rem(a,b):
 while a and deg(a)>=deg(b):a^=b<<(deg(a)-deg(b))
 return a
def mul(a,b,p):
 z=0
 while b:
  if b&1:z^=a
  b>>=1;a<<=1
  if a>>(deg(p)):a^=p
 return z
def span(B):
 S=[0]
 for b in B:S += [x^b for x in S]
 assert len(set(S))==2**len(B)
 return S

def check(d,p,B):
 assert deg(p)==d and all(rem(p,x) for x in range(2,1<<(d//2+1)))
 assert len(B)==(3*d)//2
 Q=1<<d;mask=Q-1
 S=span(B);seen=set()
 M=[[mul(a,b,p) for b in range(Q)] for a in range(Q)]
 for x in S[1:]:
  a,b,c=x&mask,(x>>d)&mask,x>>(2*d)
  for l in range(1,Q):
   z=M[l][a]|(M[l][b]<<d)|(M[l][c]<<(2*d))
   assert z and z not in seen,(d,x,l,z)
   seen.add(z)
 assert len(seen)==((1<<len(B))-1)*(Q-1)
 print('PASS',d,len(B),len(seen),'distinct nonzero products')
if __name__=='__main__':
 for d,p,B in CASES:check(d,p,B)
