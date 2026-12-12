"""Exact rational checks of parameter inversion and horosphere transport."""
from fractions import Fraction as Q
import random

rng = random.Random(8512)
count = 0
for d in range(2, 9):
    for _ in range(100):
        x = [Q(rng.randint(-10,10), rng.randint(1,9)) for j in range(d)]
        b = [Q(rng.randint(-10,10), rng.randint(1,9)) for j in range(d)]
        w = Q(rng.randint(1,20), rng.randint(1,10))
        X = sum(u*u for u in x)
        A = w*w + sum(u*u for u in b)
        if X == 0:
            continue
        xi = [u/X for u in x]
        bi = [u/A for u in b]
        wi = w/A
        assert wi*wi + sum((u-v)**2 for u,v in zip(xi,bi)) == (w*w + sum((u-v)**2 for u,v in zip(x,b)))/(X*A)
        assert sum(u*u for u in bi)+wi*wi == 1/A
        assert wi/(sum(u*u for u in bi)+wi*wi) == w
        count += 1
print("exact rational inversion checks:", count)
