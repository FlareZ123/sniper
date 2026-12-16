"""Finite diagnostics for the squared-multiplicity and sqrt-pair potentials.
Not a substitute for the analytic proofs. All inequalities are exact rational.
"""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, factorial
import random

rng = random.Random(4802)
checks = 0
for q in range(2, 8):
    vals = set(range(q))
    subsets = [set(c) for r in range(1, q+1) for c in combinations(vals,r)]
    for _ in range(350):
        n = rng.randint(1, 8)
        lists = [rng.choice(subsets) for _ in range(n)]
        b = max(map(len, lists))
        forbidden = set(rng.sample(sorted(vals), rng.randrange(q)))
        allowed = vals - forbidden
        counts = [sum(v in s for s in lists) for v in allowed]
        expected = F(sum(x*x for x in counts), len(allowed))
        pairs = F(sum(len(a & b & allowed) for a,b in product(lists,repeat=2)),len(allowed))
        assert expected == pairs <= F(b*n*n,len(allowed))
        for r in range(1,6):
            eta = F(len(forbidden),q)
            if eta <= F(1,2*r):
                rho = F(b,q)
                old = r*rho**r*n*n
                new = (r-1)*rho**(r-1)*expected
                assert old-new >= rho**r*n*n/2
                checks += 1
print('squared survivor/half-drift cases:',checks)

cauchy=0
for length in range(1,7):
    for xs in product(range(5), repeat=length):
        assert sum(xs)**2 <= len(xs)*sum(x*x for x in xs)
        cauchy += 1
print('exclusion Cauchy cases:',cauchy)

def compositions(n,k):
    if k==1:
        yield (n,);return
    for a in range(n+1):
        for tail in compositions(n-a,k-1): yield (a,)+tail

groupchecks=0
for q in range(2,7):
    for groups in range(1,min(4,q)+1):
        for gp0 in compositions(q-groups,groups):
            gp=tuple(a+1 for a in gp0)
            for s in range(1,6):
                for rr in compositions(s,groups):
                    num=1
                    for a,r in zip(gp,rr):
                        num*=factorial(a+r-1)//factorial(a-1)
                    den=factorial(q+s-1)//factorial(q-1)
                    val=F(num,den)
                    expanded=1
                    for a,r in zip(gp,rr):
                        subtotal=0
                        for exps in compositions(r,a):
                            # multinomial coefficient times prod e!
                            coef=factorial(r)
                            subtotal+=coef
                        expanded*=subtotal
                    assert val==F(expanded,den)
                    assert val<=F(max(gp)+s,q)**s
                    groupchecks+=1
print('Dirichlet grouping cases:',groupchecks)
