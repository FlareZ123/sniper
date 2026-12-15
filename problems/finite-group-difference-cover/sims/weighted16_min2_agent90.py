"""Exact order16 weighted (20,26), excess8 flat-support terminal.
All nonzero weights must be >=2. See im-results/sixteen-point-40-52-agent90.md.
"""
from itertools import product
from functools import lru_cache

def wht(a):
    a=list(a)
    s=1
    while s<len(a):
        for i in range(0,len(a),2*s):
            for j in range(i,i+s):
                a[j],a[j+s]=a[j]+a[j+s],a[j]-a[j+s]
        s*=2
    return a

def low():
    # Order8 quotient of order16 along any fixed nonzero direction
    # (the support difference in the two-point case).
    for z in product((-4,-2,2,4),repeat=7):
        X=wht((20,)+z)
        Y=wht((26,)+tuple(8//j for j in z))
        if any(k%8 or k<0 for k in X+Y):
            continue
        X=tuple(j//8 for j in X)
        Y=tuple(j//8 for j in Y)
        # Each total is a sum of two weights, each 0 or >=2.
        if 1 in X or 1 in Y:
            continue
        yield X,Y

def ds(n):
    # All signed differences of admissible splits of mass n.
    return tuple(2*a-n for a in range(n+1) if a!=1 and n-a!=1)

@lru_cache(None)
def masks(X):
    out=set()
    for a in product(*(ds(n) for n in X)):
        z=wht(a)
        out.add(sum(1<<i for i,v in enumerate(z) if v))
    return out

def main():
    lo=list(low())
    print("Admissible order8 mass pairs:",len(lo))
    assert len(lo)==120
    periodic=delta=0
    for x,y in lo:
        # F=4 at two points along the collapsed direction: high c=0.
        ax=masks(x)
        by=masks(y)
        periodic+=any(not i&j for i in ax for j in by)
        # F=8 at the origin: high c=8 for all 8 characters.
        for a in product(*(ds(n) for n in x)):
            z=wht(a)
            if any(v not in (-4,-2,2,4) for v in z):
                continue
            B=wht([8//v for v in z])
            if any(v%8 for v in B):
                continue
            b=[v//8 for v in B]
            if all(k in ds(n) for k,n in zip(b,y)):
                delta+=1
                break
    print("Feasible low pairs, two-point excess:",periodic)
    print("Feasible low pairs, one-point excess:",delta)
    assert periodic==delta==0
    print("PASS: both flat-support order16 weighted terminals")

if __name__=="__main__":
    main()
