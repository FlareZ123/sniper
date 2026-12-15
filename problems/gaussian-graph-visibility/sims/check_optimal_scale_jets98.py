from fractions import Fraction as F
from math import prod

k = F(1, 100)
theta = F(1, 2)
s = [theta / (k**-2 - (1-theta)), k*k, F(1)]
w = [-theta/s[0], k**-2, -(1-theta)]
A = -w[0]*prod(s[0]-x for x in s[1:])
assert A > 0
assert all(w[i]*prod(s[i]-s[j] for j in range(3) if j != i) == -A
           for i in range(3))
checks = 0
for m in range(1, 21):
    c = list(range(1, m))
    for R in [10, 100, 1000]:
        nodes = s + [F(R*R*x) for x in c]
        v = [-A*(-1)**(m-1)*R**(2*(m-1))*prod(c) /
             prod(x-y for j,y in enumerate(nodes) if j != i)
             for i,x in enumerate(nodes)]
        assert all(sum(a*x**r for a,x in zip(v,nodes)) == 0
                   for r in range(m+1))
        assert all((-1)**(i+1)*a > 0 for i,a in enumerate(v))
        assert all(v[i]*prod(1-s[i]/(R*R*x) for x in c) == w[i]
                   for i in range(3))
        for i,x in enumerate(c):
            assert R**4*abs(v[i+3]) <= (8*A*prod(c) /
                (x**3*prod(abs(x-y) for j,y in enumerate(c) if j != i)))
        checks += 1
print(checks, "exact rational moment, sign, low-scale convergence and high-scale bound checks passed")
