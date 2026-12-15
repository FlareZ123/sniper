"""Exact integer polynomial regression for the all-order clique <= 3 theorem."""
from collections import Counter
from functools import lru_cache
from math import comb

def add(*ps):
    out = Counter()
    for p in ps:
        out.update(p)
    return {k: v for k, v in out.items() if v}

def scale(p, n):
    return {k: n*v for k, v in p.items() if n*v}

def mul(p, q):
    out = Counter()
    for (a,b), v in p.items():
        for (c,d), w in q.items():
            out[a+c,b+d] += v*w
    return {k:v for k,v in out.items() if v}

@lru_cache(None)
def h(m):
    assert m >= 0
    return {(i,m-1-i): 1 for i in range(m)}

def shift(p, a, b):
    return {(i+a,j+b):v for (i,j),v in p.items()}

C = {(0,0):-1,(1,0):1,(0,1):1,(1,1):-1}
S = h(2)

@lru_cache(None)
def triangle(a,b):
    # Direct flow enumeration, no homogeneous-decomposition identities.
    out = []
    for y in range(b+1):
        p = h(a+y)
        if y:
            p = mul(p,h(y))
        if b-y:
            p = mul(p,h(b-y))
        if 0 < y < b:
            p = mul(p,C)
        out.append(p)
    return add(*out)

def R(u,v):
    if u >= v:
        return shift(h(u-v),v,v)
    return scale(shift(h(v-u),u,u),-1)

def signed_parts(a,b):
    return [R(a,b-1)] + [
        mul(S,R(a+2*j-1,b-j-1)) for j in range(1,b)
    ] + [h(a+2*b-1)]

def schur_positive(p):
    # Symmetry and inward-monotonicity in each degree characterize the
    # nonnegative span of (qt)^r h_{s+1}, including zero coefficients.
    degrees = {i+j for i,j in p}
    for d in degrees:
        coeff = [p.get((i,d-i),0) for i in range(d+1)]
        if coeff != coeff[::-1]:
            return False
        if coeff[0] < 0:
            return False
        if any(coeff[i] > coeff[i+1] for i in range(d//2)):
            return False
    return True

@lru_cache(None)
def smoothing(a,b,m):
    return add(*(scale(triangle(a+k,b+m-k),comb(m,k)) for k in range(m+1)))

@lru_cache(None)
def leaves(a,b,r,s):
    # Independent recursive expansion of leaf choices, not binomial formula.
    if r:
        return add(leaves(a,b,r-1,s),leaves(a+1,b,r-1,s))
    if s:
        return add(leaves(a,b,0,s-1),leaves(a+1,b,0,s-1),leaves(a,b+1,0,s-1))
    return triangle(a,b)

def main():
    tri = 0
    for a in range(1,19):
        for b in range(1,19):
            direct = triangle(a,b)
            parts = signed_parts(a,b)
            assert all(all(i+j==a+b-2+j0 for i,j in part)
                       for j0,part in enumerate(parts))
            assert direct == add(*parts), (a,b)
            assert schur_positive(direct) == (a>=b-1), (a,b)
            assert all(v>=0 for v in direct.values()) == (a>=b-1), (a,b)
            tri += 1
    sm = 0
    for a in range(1,7):
        for b in range(1,a+2):
            for m in range(13):
                assert schur_positive(smoothing(a,b,m)), (a,b,m)
                for k in range(m+1):
                    aa,bb=a+k,b+m-k
                    for j in range(bb):
                        c = 1 if j==0 else 3*j
                        if aa+c < bb:
                            kp=bb-c-a
                            assert k < kp <= m-k
                            assert comb(m,k) <= comb(m,kp)
                            assert signed_parts(aa,bb)[j] == scale(
                                signed_parts(a+kp,b+m-kp)[j],-1)
                sm += 1
    graphs = 0
    for r in range(9):
        for s in range(9):
            for a,b in [(1,1),(2,1),(1,2)]:
                direct=leaves(a,b,r,s)
                by_bins=add(*(scale(smoothing(a+i,b,m),comb(r,i)*comb(s,m))
                              for i in range(r+1) for m in range(s+1)))
                assert direct==by_bins and schur_positive(direct), (a,b,r,s)
            base=leaves(1,1,r,s)
            # Add a new degree-one vertex, then raise its degree.
            assert add(leaves(1,1,r+1,s),scale(base,-1)) == leaves(2,1,r,s)
            assert add(leaves(1,1,r,s+1),scale(leaves(1,1,r+1,s),-1)) == leaves(1,2,r,s)
            graphs += 1
    assert add(triangle(1,1),{(0,0):-1})==S
    print(f"PASS: {tri} exact triangle identities; {sm} binomial-smoothing cases; "
          f"{graphs} degree-prefix families with both edge differences (up to 20 vertices).")

if __name__ == "__main__":
    main()
