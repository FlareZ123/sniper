from fractions import Fraction as Q
from math import comb, factorial

# F(x) = 2x/3 + (2x+2) T_11(x) - 2, T_11 lower bounds exp(-x).
a = [Q(0)]*13
for j in range(12):
    a[j] += 2*Q((-1)**j, factorial(j))
    a[j+1] += 2*Q((-1)**j, factorial(j))
a[0] -= 2
a[1] += Q(2,3)
for lo, hi in [(Q(1),Q(3,2)),(Q(3,2),Q(2)),(Q(2),Q(5,2)),(Q(5,2),Q(3))]:
    c = [sum(a[j]*comb(j,k)*lo**(j-k)*(hi-lo)**k for j in range(k,13)) for k in range(13)]
    b = [sum(c[k]*Q(comb(i,k),comb(12,k)) for k in range(i+1)) for i in range(13)]
    print(lo, hi, min(b))
    assert min(b) >= Q(1,10)
# Check the algebraic majority-class inequality for all small integers.
for M in range(2,201):
    for m in range(1,M+1):
        assert (M-1)*max(0,2*m-M) <= m*(m-1)
w = Q(5,14)
assert w+w*w/(2*(1-w/3)) == Q(445,1036) < Q(1,2)
assert Q(26,49)-Q(1250,2401) == Q(24,2401) > 0
assert Q(3,49)+Q(1,50) == Q(199,2450) < Q(1,10)
assert Q(16,15)*Q(11,4) < 3
print('PASS')
