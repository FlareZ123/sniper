import math
from fractions import Fraction as F

assert F(48,49)*F(10,9)**22>9
assert F(48,49)*F(10,9)>F(26,25)**2
u=F(1618034,1000000)
assert u*u>u+1
assert u*u < 3*F(15,16)**2
assert F(15,16)**16 < F(1,2)
N0=2**19;t=1495
assert (3*21+2)*(21+2)==t
assert 16*t<N0
assert 43+t*19-(N0-1)//16 <= -5

def trace_pow(k,e):
 return sum(walk(k,e,i)[i] for i in range(k))
def walk(k,e,i):
 a=[int(j==i) for j in range(k)]
 for _ in range(e):a=[(a[j-1] if j else 0)+(a[j+1] if j<k-1 else 0) for j in range(k)]
 return a
fib=[0,1]
for _ in range(130):fib.append(fib[-1]+fib[-2])
for m in range(2,63):
 n=2*m
 h=8*3**(m-1)
 C4=trace_pow(5,n)-trace_pow(4,n)
 assert trace_pow(5,n)==2*3**m+2
 assert C4*2**(n-1)>=(h-2*fib[n+2])*math.comb(n,m),(m,C4)
print('PASS scalar and all 61 finite cycle cases')
