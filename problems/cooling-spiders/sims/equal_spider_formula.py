"""Exact cooling numbers for equal-leg spiders, logarithmic-size arithmetic.
Only integer arithmetic; input m,L may be binary encoded.
"""
from fractions import Fraction

def ceildiv(a,b):return -(-a//b)
def Kcap(R):return (R-1).bit_length()
def near(lo,hi,breaks):
 if lo>hi:return []
 out={lo,hi}
 for f in breaks:
  q=f.numerator//f.denominator
  for z in range(q-1,q+3):
   if lo<=z<=hi:out.add(z)
 return sorted(out)

def mixed_cost(a,b):return 2*a+2*b+min(a,b)
def special_cost(a,b):return mixed_cost(a,b)-1-int(b<=a)

def pure_deficit(R,i,a=0):return ceildiv(R-a,1<<i)

def ordinary_mode(m,L,c):
 R=L+c;K=Kcap(R);k=min(m//2,K);j=min(m-m//2,K)
 P=2*R-pure_deficit(R,k)-pure_deficit(R,j)
 D=2*R-P-1
 if m<1 or D<2:return P
 # If a mixed first arm is used, only <=K pure steps on each side matter.
 # Nonnegative monotone capacities allow maximal allocations up to the cap.
 for i in range(min(m-1,K)+1):
  j=min(m-1-i,K);A=1<<i;B=1<<j
  lo=max(1,D-R);hi=min(R,D-1)
  for u in near(lo,hi,[Fraction(R-1,A),D-Fraction(R-1,B),Fraction(B*D,A+B)]):
   v=D-u;a=max(1,R-A*u);b=max(1,R-B*v)
   if mixed_cost(a,b)<=R+c:return P+1
 return P

def witness_mode(m,L,c,M):
 R=L+c;K=Kcap(R);D=2*R-c-M
 lo=max(1,D-(R-1-c));hi=min(R,D)
 if lo>hi or m<1:return False
 # A. No ordinary mixed arm; special pure right last.
 for i in range(min(K,m-1)+1):
  j=min(K,m-1-i)
  u=pure_deficit(R,i);v=pure_deficit(R,j)//2
  if u+v<=D and v<=R-1-c:return True
 # A. Ordinary mixed first, special pure right last.
 if m>=2:
  for i in range(min(K,m-2)+1):
   j=min(K,m-2-i);A=1<<i;B=1<<j
   for u in near(lo,hi,[Fraction(R-1,A),D-Fraction(R-1-B,2*B),Fraction(B*(2*D+1),A+2*B)]):
    v=D-u;a=max(1,R-A*u);b=max(1,R-B*(2*v+1))
    if mixed_cost(a,b)<=R+c:return True
 # B. Special mixed first, all remaining arms pure left.
 i=min(K,m-1);A=1<<i
 for u in near(lo,hi,[Fraction(R-1,A),Fraction(D,A+1),Fraction(D-R+1,1)]):
  v=D-u;a=max(1,R-A*u);b=R-v
  if a<=R-1 and b>=1+c and special_cost(a,b)<=R+c:return True
 return False

def solve(m,L):
 assert m>=2 and L>=1
 M=max(ordinary_mode(m,L,1),1+ordinary_mode(m,L,0))
 return M,M+int(any(witness_mode(m,L,c,M) for c in (0,1)))

if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('m',type=int);ap.add_argument('L',type=int);a=ap.parse_args();print(*solve(a.m,a.L))
