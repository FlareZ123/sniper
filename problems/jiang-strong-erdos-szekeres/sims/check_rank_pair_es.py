"""Exact rank-pair refinement of the strong ES counterexample at k=58."""
from math import comb, isqrt
from fractions import Fraction
k, N = 58, 4952
G = sum((N-(t-1)**2)*comb(t-2,k-2) for t in range(k,isqrt(N-1)+2))
q = 2*sum((i-1).bit_length() for i in range(1,N+1))
assert G == 3942702009992200 and q == 112370
A = comb(N,k)
B = comb((k-1)**2+1,k)
m = (7*q*A+10*G-1)//(10*G)
assert 100*m < 97*B
assert 1+Fraction(7,10)+Fraction(7,10)**2/2+Fraction(7,10)**3/6 > 2
print('k',k,'N',N,'G',G,'q',q,'m/B',float(Fraction(m,B)))
