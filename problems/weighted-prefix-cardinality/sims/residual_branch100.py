"""Exact residual/UD checks for Agent 100's digit-branching paper."""
from itertools import combinations
from fractions import Fraction as F

A=[0,0,1,2,2,1] # count for A mod 6
B=[0,1,2,2,1,0]
def W(k):return A[(k-1)%6]*2**(k-1)+2*B[(k-1)%6]
lead=[F(4,7),F(6,7),F(9,7),F(10,7),F(8,7),F(5,7)]
small=[F(3,7),F(9,7),F(13,7),F(11,7),F(5,7),F(1,7)]
r=1;R=[r]
for k in range(1,1201):
    r=3*r-W(k);R.append(r)
    assert r==lead[k%6]*2**k+small[k%6]
    if k%6==0:
        t=k//6
        assert 7*r==4*64**t+3 and r.bit_count()==2*t+1
for m in range(1,67):
    K=18*m
    assert R[K]*3**(K//3)<3**K
    assert sum(R[6*t].bit_count() for t in range(m))==m*m
print('scalar formula 1200 depths, 66 quadratic lower bounds PASS')
def ud(C):
    C=set(C)
    q={y[len(x):] for x in C for y in C if x!=y and y.startswith(x)}
    seen=set(q)
    while q:
        r=q.pop()
        if not r:return False
        for w in C:
            for a,b in ((r,w),(w,r)):
                if b.startswith(a):
                    t=b[len(a):]
                    if t not in seen:
                        seen.add(t);q.add(t)
    return True
n=ok=0
for short in ('ab','ba'):
 for x in ('aab','aba','baa'):
  for y in combinations(('abb','bab','bba'),2):
   for xx in combinations(('aaab','aaba','abaa','baaa'),2):
    for yy in combinations(('abbb','babb','bbab','bbba'),2):
     n+=1;ok+=ud((short,x,*y,*xx,*yy))
assert n==648 and ok==0
print('literal SP:',n,'candidates;',ok,'UD')
# Periodic tail, compare exact finite sum plus exact geometric remainder.
for M in range(1,9):
 for e in range(M+1):
  d=[(h*h+e+1)%7 for h in range(1,M+1)]
  u=sum(F(d[h-1],3**h) for h in range(1,M+1))
  r=u/(1-F(2**e,3**M))
  assert r==F(sum(d[h-1]*3**(M-h) for h in range(1,M+1)),3**M-2**e)
  q=F(2**e,3**M)
  assert r==sum(u*q**t for t in range(17))+r*q**17
print('periodic tail: 44 exact checks PASS')
