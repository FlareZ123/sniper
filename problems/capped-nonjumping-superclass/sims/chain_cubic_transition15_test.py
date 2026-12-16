"""Exact rational diagnostics for the two-scale cubic prefix construction.

No numerical optimization or tolerance is used in the cell checks. The analytic
proof of the limiting constants is separate from this finite diagnostic.
"""
from fractions import Fraction as F
from random import Random
from math import ceil


def kernel(c, rho):
    mass = 1-rho
    s = 1
    while mass > c*s*(s+1)/2:
        s += 1
    mu = mass/(c*s)+F(s+1, 2)
    xs = [c*(mu-i) for i in range(1, s+1)]
    assert sum(xs) == mass and min(xs)>0
    k = ceil(1/c)
    assert s < k and c+max(xs)<=1
    ys = sorted(xs)
    def inv(target):
        if target <= 0:
            return F(0)
        if target >= mass:
            return ys[-1]
        paid = F(0)
        for h, val in enumerate(ys):
            t = (target-paid)/(len(ys)-h)
            if t <= val:
                return t
            paid += val
        raise AssertionError('height inverse')
    bs=[]
    paid=F(0)
    for g in range(k+1):
        if 1 <= g <= s:
            paid += xs[g-1]
        p=max(F(0), 1-c*g-paid)
        q=ys[-1] if g<=s else inv(1-c*g)
        bs.append(max(p,q))
    assert bs[-1] == 0
    assert sum(bs) <= sum(i*x for i,x in enumerate(xs,1)) + sum(max(F(0), rho-c*g) for g in range(k+1)) + sum(xs)*max(xs)/c + (s+2)*max(xs)
    return xs,bs,k


def check(cs, rs, n):
    p=len(cs)
    assert p+ceil(1/min(cs))<=n
    profiles=[kernel(c,r) for c,r in zip(cs,rs)]
    # b_{t,j} is the monotone baseline plus the maximum necessary near profile.
    b=[ [F(0)]*n for _ in range(n)]
    for t in range(n):
        c=cs[min(t,p-1)]
        for j in range(t,n):
            b[t][j]=c
        b[t][t]=F(1)
    for i, (xs,bs,k) in enumerate(profiles):
        for t in range(i,i+len(xs)+1):
            c=cs[min(t,p-1)]
            for g,B in enumerate(bs):
                j=t+g
                if j>=n:
                    break
                b[t][j]=max(b[t][j],min(F(1),c+B))
    cells=0
    for i,(xs,bs,k) in enumerate(profiles):
        c=cs[i]
        weights=[F(1)] + [min(c,1-c*(s-1))+(xs[s-1] if s<=len(xs) else 0) for s in range(1,k+1)]
        assert min(weights)>0 and max(weights)<=1 and sum(weights)==3-rs[i]
        for j in range(i,n):
            assert sum(min(w,b[i+s][j]) for s,w in enumerate(weights[:j-i+1]))>=1,(i,j,cs,rs)
            cells += 1
    return cells


def main():
    rng=Random(15)
    cells=0
    cases=0
    for _ in range(50):
        p=rng.randrange(2,27)
        cs=sorted(F(rng.randrange(2,7),rng.randrange(80,141)) for i in range(p))
        rs=[F(rng.randrange(0,6),18) for i in range(p)]
        n=p+ceil(1/min(cs))+rng.randrange(0,5)
        cells+=check(cs,rs,n)
        cases+=1
    print(f'{cases} exact heterogeneous prefixes; {cells} positive cells; all row caps and demands PASS')

if __name__=='__main__':
    main()
