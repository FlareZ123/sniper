from functools import lru_cache
from itertools import combinations_with_replacement
from collections import Counter

def mul(A,B):
 C=Counter()
 for i,a in A.items():
  for j,b in B.items(): C[i+j]+=a*b
 return {i:a for i,a in C.items() if a}

def section(A,r,L): return {(i-r)//L:a for i,a in A.items() if i%L==r}
def reverse(U): return {max(U)-i:a for i,a in U.items()}
def coeff(U,L,n):
 rows=[list(section(U,r,L).items()) for r in range(L)]
 @lru_cache(None)
 def b(n):
  if n<0:return 0
  if n==0:return 1
  q,r=divmod(n,L);return sum(a*b(q-i) for i,a in rows[r])
 return b(n)
def mask(U,L): return mul(U,dict.fromkeys(range(L),1))
def one(L,r1,r2):
 e=L*L;return {0:1,L:1,e:-1,2*e:1,2*e+L:1,e-L+r2:1,e+r1:1}
def two(L,r1,r2,r3):
 e=L*L;return {0:1,L:1,e:-1,e+L:-1,2*e:1,2*e+L:1,e-L+r3:1,e+r2:1,e+L+r1:1}
def asym(L,r1,r2):
 e=L*L;return {0:1,L+1:1,e+L:-1,2*e:1,2*e+L:1,e+r2:1,e+L+r1:1}

def main():
 counts=[0,0,0,0]
 for L in range(6,31):
  e=L*L
  for r1,r2 in combinations_with_replacement(range(1,L),2):
   assert coeff(asym(L,r1,r2),L,L*(2*L+2))==-1;counts[0]+=1
   if r2<L-1:n=e+2*L
   elif r1<=L-3:n=e+r2
   elif r1==L-2:n=e+L+r1
   else:continue
   assert coeff(one(L,r1,r2),L,L*n)==-1;counts[1]+=1
  for r1,r2,r3 in combinations_with_replacement(range(1,L),3):
   U=two(L,r1,r2,r3)
   if r3>r2:assert coeff(U,L,L*(e+r3+1))==-1
   elif r2>r1:assert coeff(reverse(U),L,L*(e+L-r1+1))==-1
   else:continue
   counts[2]+=1
  U=one(L,L-1,L-1);S=section(U,0,L);Q=mul(U,S)
  assert section(Q,0,L)=={0:1,3:1,L+1:2,L+3:1,2*L:1,2*L+3:1}
  assert section(Q,1,L)==mul(S,{0:1,2:1})
  assert section(Q,L-1,L)=={L-1:1,L+2:1}
  assert all(not section(Q,r,L) for r in range(2,L-1))
  extremizers=[two(L,r,r,r) for r in range(1,L)]+[U,reverse(U)]
  assert len({tuple(sorted(x.items())) for x in extremizers})==L+1
  for V in extremizers:
   p=mask(V,L);assert set(p.values())=={1} and len(p)==5*L and max(p)==2*e+2*L-1
   counts[3]+=1
 print('PASS asymmetric, one-negative, two-negative exclusion witnesses and extremal masks:',counts)
if __name__=='__main__':main()
