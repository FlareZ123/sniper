"""Exact diagnostics for A92's axis-ear monotonicity lemmas.

No random sampling is used for the scalar identities; the chart search is a
seeded stress test (not a proof of the analytic theorem).  Standard Python 3.
"""
from fractions import Fraction
from itertools import product
from math import gcd, comb
from random import Random


def corner(u, v, a, b):
    return tuple(max(0, a*x+b*y) for x,y in zip(u,v))


def leq(c, d):
    return all(x<=y for x,y in zip(c,d))


def min_corners(u, v, h):
    # Any active relation has each absolute coordinate <= h.  Cramer's
    # rule using the largest minor supplies a complete coefficient box.
    pairs = [(abs(u[i]*v[j]-u[j]*v[i]),i,j)
             for i in range(len(u)) for j in range(i)]
    det,i,j = max(pairs)
    if det == 0:
        return None
    A = h*(abs(v[i])+abs(v[j]))//det
    B = h*(abs(u[i])+abs(u[j]))//det
    if (2*A+1)*(2*B+1)>3000:
        return None
    candidates = []
    for a in range(-A,A+1):
        for b in range(-B,B+1):
            if gcd(a,b)!=1:
                continue
            c = corner(u,v,a,b)
            if sum(c)<=h:
                # Exclude nongeneric active signs or equal corners, rather
                # than extrapolating the generic geometric hypotheses.
                if any(a*x+b*y==0 for x,y in zip(u,v)):
                    return None
                candidates.append(((a,b),c))
    mins = [(p,c) for p,c in candidates if not any(
        q!=p and leq(d,c) for q,d in candidates)]
    P = dict(mins)
    if any((-a,-b) not in P for a,b in P):
        return None
    return P


def deficit(corners,h):
    # Inclusion-exclusion, combining equal componentwise maxima.
    terms = {}
    for c in corners:
        delta = {c:1}
        for d,coeff in terms.items():
            m = tuple(max(x,y) for x,y in zip(c,d))
            if sum(m)<=h:
                delta[m] = delta.get(m,0)-coeff
        for m,coeff in delta.items():
            terms[m] = terms.get(m,0)+coeff
        terms = {m:coeff for m,coeff in terms.items() if coeff}
    k = len(corners[0])
    return sum(coeff*comb(h-sum(m)+k-1,k-1) for m,coeff in terms.items())


def upper_axis(u,v,h,P):
    if P is None or (1,0) not in P:
        return None
    finite = [Fraction(a,b) for a,b in P if b>0]
    if len(finite)<3:
        return None
    r = max(finite)
    if r.denominator!=1 or (int(r)-1,1) not in P:
        return None
    r = int(r)
    roots = [Fraction(-y,x) for x,y in zip(u,v)]
    return r,roots


def actual_deficit(u,v,h,P,anchor):
    cs = [c for (a,b),c in P.items() if a*u[anchor]+b*v[anchor]<0]
    assert cs and all(c[anchor]==0 for c in cs)
    return deficit(cs,h)


def run():
    nscalar = 0
    for R,u,v,b,e in product(range(-4,5),range(-4,5),range(-5,6),
                            range(1,5),range(5)):
        a = b*R+e
        c = max(0,R*u+v)
        d = max(0,a*u+b*v)
        if u>=0:
            assert c<=d
            nscalar+=1
        elif R*u+v<=0:
            assert d==0
            nscalar+=1
    rng = Random(92021213)
    far2 = far1 = art = lines = charts = 0
    # Vary a pair of rows along a line, keeping the other rows fixed.
    for trial in range(5000):
        u = [rng.randint(-7,7) for _ in range(4)]
        u.append(-sum(u))
        if 0 in u or u[0]<=0 or u[1]>=0:
            continue
        v = [0,rng.randint(-15,15)]+[rng.randint(-12,12) for _ in range(2)]
        v.append(-sum(v))
        C = v[0]+v[1]
        h = rng.randint(8,35)
        previous_both = previous_one = None
        seen = False
        for t in range(-15,16):
            # Increasing t makes positive-u row 0 farther, negative-u
            # row 1 larger on finite slopes below its zero.
            v[0],v[1] = -t,C+t
            P = min_corners(u,v,h)
            axis = upper_axis(u,v,h,P)
            if axis is None:
                continue
            charts+=1
            r,roots = axis
            if roots[0]<=r+1 or roots[1]<=r-1:
                continue
            D = actual_deficit(u,v,h,P,0)
            if roots[1]>r+1:
                assert sum(corner(u,v,r+1,1))>h
                if previous_both is not None:
                    t0,r0,D0 = previous_both
                    assert t0<t and r<=r0 and D<D0, (u,v,h,r,t,D,previous_both)
                    far2+=1
                previous_both = (t,r,D)
                seen=True
            elif all(x>0 or z<=r+1 for x,z in zip(u,roots)):
                # Test the artificial-corner domination beyond r+1 on a
                # finite grid.  The manuscript proves it for all a,b.
                q = corner(u,v,r+1,1)
                assert q[0]==0
                for b in range(1,6):
                    for a in range(b*(r+1),b*(r+1)+7):
                        c = (0,)+corner(u,v,a,b)[1:]
                        assert leq(q,c)
                        art+=1
                if previous_one is not None:
                    t0,D0 = previous_one
                    assert t0<t and D<D0, (u,v,h,r,t,D,previous_one)
                    far1+=1
                previous_one=(t,D)
                seen=True
        lines+=int(seen)
    print(dict(scalar=nscalar, charts=charts, nonempty_lines=lines,
               two_far_comparisons=far2, one_far_comparisons=far1,
               artificial_corner_checks=art))


if __name__ == '__main__':
    run()
