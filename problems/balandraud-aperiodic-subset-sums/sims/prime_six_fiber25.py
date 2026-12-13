"""Exact scalar and center-matrix certificates for the order-6p theorem."""
from itertools import product, combinations, permutations
from math import prod
Q=6
INF=10000
F=lambda m:1+(m+1)**2//4

def energy(x):
 E=[0]+[INF]*(Q-1)
 for j,n in enumerate(x[1:],1):
  E=[min(E[(r-j*k)%Q]+n*n//4-k*(n-k) for k in range(n+1)) for r in range(Q)]
 return E

def det(A):
 n=len(A)
 return sum((-1)**sum(s[i]>s[j] for i in range(n) for j in range(i+1,n))*prod(A[i][s[i]] for i in range(n)) for s in permutations(range(n)))

def main():
 checked=neg=expanded=0
 for x in product(range(7),repeat=Q):
  if x[0]==0 or 0 not in x:continue
  E=energy(x)
  if max(E)>=INF:continue
  H=1+sum(v*v//4 for v in x);m=sum(x)-1;L=sum(max(e,max(E)-1) for e in E);margin=Q*H-L-F(m);checked+=1
  if margin>=0:continue
  neg+=1;z=x.count(0);p0=max(5,H-max(E)+1,F(x[0]-1)+1,max(x[1:]));pmax=(F(m)-1)//3
  assert p0>pmax,(x,E,margin,p0,pmax)
  if max(x)>=5:
   expanded+=1;assert margin+Q*z>=0
 assert neg==12
 print('zero clipped full profiles',checked,'negative',neg,'expandable',expanded)
 # Positive all-bin central coverage (number of odd outside labels).
 for o in range(6):
  best=6
  for L in combinations(range(1,6),o):
   Z={0}
   for j in L:Z|={(a+j)%Q for a in Z}
   best=min(best,len(Z))
  assert best==[1,2,3,5,6,6][o]
 # t=3 and n_even=2 or 4 suffice by centered loss monotonicity.
 for j in range(6):
  for sign in (-1,0,1):
   if sign==0 and j:continue
   x=[3]*6;x[j]+=sign;opts=[]
   for A in range(1,31):
    n=[x[0]]+[x[i] if A>>(i-1)&1 else 0 for i in range(1,6)]
    b=[0]+[x[i] if not A>>(i-1)&1 else 0 for i in range(1,6)]
    E1,E2=energy(n),energy(b)
    if max(E1+E2)<INF:opts.append((sum(E1)+sum(E2),A))
   best,A=min(opts)
   assert best==(6 if j==3 else 4),(j,sign,best)
   if sign==0 or j==3:
    # The explicit split {1,2}|{3,4,5} gives the stated gains and >=4 exact central candidates per part.
    E1=energy([x[0],x[1],x[2],0,0,0]);E2=energy([0,0,0,x[3],x[4],x[5]])
    assert sum(E1+E2)==best and E1.count(0)>=4 and E2.count(0)>=4
 print('positive parity and 13 split profiles PASS')
 # Integral minors: all selected rows are differences of two binary subsets in the same fiber.
 for L in [tuple(range(1,6)),(1,2,4,5)]:
  n=len(L);fib=[[x for x in product((0,1),repeat=n) if sum(a*b for a,b in zip(L,x))%Q==r] for r in range(Q)]
  assert all(fib)
  D=[[[a-b for a,b in zip(x,f[0])] for x in f[1:]] for f in fib];cnt=0
  for R in combinations(range(Q),3 if n==5 else 6):
   rows=[d for r in R for d in D[r]]
   assert any(abs(det(A))==6 for A in combinations(rows,n)),(L,R)
   cnt+=1
  assert cnt==(20 if n==5 else 1)
  print('center minors det6',L,cnt)
if __name__=='__main__':main()
