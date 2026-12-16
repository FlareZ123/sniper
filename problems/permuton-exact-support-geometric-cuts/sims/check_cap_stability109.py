"""Independent exact regression for finite integer transport and the sharp cycle family."""
from fractions import Fraction as F
from itertools import product
import random


def matrices(n, r):
    rows = [v for v in product(range(r+1), repeat=n) if sum(v)==r]
    for rs in product(rows, repeat=n):
        if all(sum(row[j] for row in rs)==r for j in range(n)):
            yield sum(rs, ())


def finite_regression():
    rng=random.Random(109)
    cases=checks=0
    for n,r,trials in [(2,3,200),(3,2,1000),(3,3,500),(4,1,500)]:
        allm=list(matrices(n,r))
        for _ in range(trials):
            witness=rng.choice(allm)
            cap=tuple(rng.randint(v,r) for v in witness)
            reward=tuple(rng.randrange(-2,3) for _ in witness)
            feasible=[m for m in allm if all(a<=b for a,b in zip(m,cap))]
            vals=[sum(a*b for a,b in zip(m,reward)) for m in feasible]
            opt=max(vals)
            winners=[m for m,v in zip(feasible,vals) if v==opt]
            # Matrix mass normalized to 1, uniform grid of n*n cells.
            # M=n*max(cap)/r. Squared upper bound avoids floating point.
            scale=n*r
            M=F(n*max(cap),r)
            for m,v in zip(feasible,vals):
                delta=F(opt-v,scale)
                d=F(min(sum(abs(a-b) for a,b in zip(m,w)) for w in winners),scale)
                assert d<=delta or (d-delta)**2<=8*M*delta
                checks+=1
            cases+=1
    return cases,checks


def sharp_family():
    # A has length 1/3 and N even cells; B has length (1-rho)/3,
    # and D has the remaining length. On A use a cycle of saturated cells.
    checked=0
    for n in range(4,202,2):
        a=F(1,3); w=a/n; M=6; rho=M*w; b=a*(1-rho); d=1-a-b
        assert b>0 and M*d>=1
        # B split into two halves, each served by one half of A.
        assert M*a/2==1 and M*b/2+rho==1
        t=M*w*w
        assert n*t==a*rho
        # Each A_i has total residual t; all shift flows are equal.
        gap=t; distance=2*n*t
        assert distance**2==4*a*a*M*gap
        # D remaining mass is independently feasible under the cap.
        assert 1/d<=M
        checked+=1
    return checked

if __name__=='__main__':
    print('finite exact cases / feasible plans:', *finite_regression())
    print('sharp cycle family:', sharp_family())
