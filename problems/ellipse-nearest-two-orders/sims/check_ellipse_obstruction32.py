"""Exact rational obstruction on every rational r>sqrt(3); Fraction arithmetic."""
from fractions import Fraction as Q
def ds(p,q): return sum((x-y)**2 for x,y in zip(p,q))
def points(r):
    assert r*r>3
    # Sine of doubled angle < 4u, so u<bound/4 suffices.
    bound=(r*r-3)/(3*(r*r-1))
    u=bound/8
    def top(z): return (-r*2*z/(1+z*z),(1-z*z)/(1+z*z))
    A=(r,Q(0)); B=top(u); C=top(2*u)
    return [A,B,C]+[tuple(-x for x in p) for p in (A,B,C)]
def check(r):
    P=points(r)
    assert len(set(P))==6
    assert all(x*x/(r*r)+y*y==1 for x,y in P)
    # Strictly convex cyclic ordering follows from 0<u<2u<1.
    for i in range(6):
        maxadj=max(ds(P[i],P[(i-1)%6]),ds(P[i],P[(i+1)%6]))
        mindiag=min(ds(P[i],P[j]) for j in range(6) if (j-i)%6 not in (0,1,5))
        assert mindiag<maxadj
    return min(max(ds(P[i],P[(i-1)%6]),ds(P[i],P[(i+1)%6]))-min(ds(P[i],P[j]) for j in range(6) if (j-i)%6 not in (0,1,5)) for i in range(6))
if __name__=="__main__":
    rs=[Q(26,15),Q(1733,1000),Q(1732051,1000000),Q(7,4),Q(2),Q(10)]
    for r in rs:
        margin=check(r)
        print("r=",r,"strict positive rational margin",margin)
    for n in range(1,151):
        for m in range(n,3*n+1):
            if m*m>3*n*n: check(Q(m,n))
    print("PASS")
