"""Exact sum-difference gap for a union of two finite integer APs.

Uses O(1) arithmetic operations after gcd and modular inverses, independently
of the lengths and the normalized step sizes. No set enumeration in gap().
"""
from math import gcd

EMPTY = (1, 0)


def length(I):
    return max(0, I[1] - I[0] + 1)


def intersect(*intervals):
    return max(I[0] for I in intervals), min(I[1] for I in intervals)


def ceildiv(x, y):
    return -((-x) // y)


def residue(x, a, b):
    """Unique i in [0,b) with a*i = x mod b, for gcd(a,b)=1."""
    return 0 if b == 1 else x * pow(a, -1, b) % b


def segments(modulus, *points):
    bs = sorted({0, modulus, *(p for p in points if 0 < p < modulus)})
    return [(lo, hi - lo) for lo, hi in zip(bs, bs[1:])]


def gap(a, b, n, m, c, *, components=False):
    """A = a*[0,n] union (c+b*[0,m]); a,b>0, n,m>=0; integer c.

    Return |A-A|-|A+A|, or (gap,M0,N0,L0) if components=True.
    Uses the accounting identity in Chu proof-agent131.md and an independent
    exact CRT interval decomposition to evaluate all three terms.
    """
    assert a > 0 and b > 0 and n >= 0 and m >= 0
    g = gcd(a, b)
    a, b = a // g, b // g
    ell = a*b
    w = min(n//b, m//a)
    W = 2*w+1
    if (2*c) % g:
        M0 = (n+1)*(m+1)-max(0,n-b+1)*max(0,m-a+1)
        N0, L0 = 0, W
        return (M0+N0-L0,M0,N0,L0) if components else M0+N0-L0

    d = 2*c//g+b*m-a*n
    p = residue(d, a, b)
    q = residue(d, b, a)
    h = (d-a*p-b*q)//ell
    N,r = divmod(n,b)
    M,s = divmod(m,a)

    def cross(i,j):
        x,y = N-(i>r), M-(j>s)
        return EMPTY if min(x,y)<0 else (0,x+y)

    def fibers(i,j):
        I = cross(i,j)
        ip,jp = (i+p)%b,(j+q)%a
        T = h+(i+p>=b)+(j+q>=a)
        J = cross(ip,jp)
        return I,(J[0]-T,J[1]-T)

    ipoints = (r+1,b-p,(r+1-p)%b)
    jpoints = (s+1,a-q,(s+1-q)%a)
    isegs = segments(b,*ipoints)
    jsegs = segments(a,*jpoints)
    total = 0
    for i,ni in isegs:
        for j,nj in jsegs:
            I,J = fibers(i,j)
            total += ni*nj*(length(I)-length(intersect(I,J)))

    if c % g:
        # Half-integral scaled cross differences, all disjoint from U and V.
        k0 = residue(d,a,b)
        e = (a*k0-d)//b
        Ui = (ceildiv(-n-k0,b),(n-k0)//b)
        Vi = (ceildiv(-m-e,a),(m-e)//a)
        M0,N0,L0 = total,length(intersect(Ui,Vi)),W
        return (M0+N0-L0,M0,N0,L0) if components else M0+N0-L0

    c //= g
    z0 = c-a*n
    jA = residue(-z0,b,a)
    iB = residue(-z0,a,b)
    iD = residue(d-z0,a,b)
    alpha = (c+b*jA)//a

    def U(i):
        return ceildiv(-alpha-i,b),(2*n-alpha-i)//b

    def V(i,j,shift=0):
        beta = (z0+a*i-shift)//b
        return ceildiv(-m-beta-j,a),(m-beta-j)//a

    def asym_in(i,j,K):
        I,J = fibers(i,j)
        return length(intersect(I,K))-length(intersect(I,J,K))

    Mu = sum(ni*asym_in(i,jA,U(i)) for i,ni in
             segments(b,*ipoints,(-alpha)%b,(2*n-alpha)%b+1))
    beta = (z0+a*iB)//b
    Mv = sum(nj*asym_in(iB,j,V(iB,j)) for j,nj in
             segments(a,*jpoints,(-m-beta)%a,(m-beta)%a+1))
    Wfiber = intersect(U(iB),V(iB,jA))
    Muv = asym_in(iB,jA,Wfiber)
    M0 = total-Mu-Mv+Muv
    L0 = W-length(intersect(cross(iB,jA),Wfiber))
    Nfiber = intersect(U(iD),V(iD,jA,d))
    N0 = length(Nfiber)-length(intersect(cross(iD,jA),Nfiber))
    return (M0+N0-L0,M0,N0,L0) if components else M0+N0-L0


def direct(a,b,n,m,c):
    U={a*i for i in range(-n,n+1)}
    V={b*j for j in range(-m,m+1)}
    C={c-a*i+b*j for i in range(n+1) for j in range(m+1)}
    d=2*c+b*m-a*n
    M0=len(C-{-x for x in C}-U-V)
    L0=len((U&V)-C)
    N0=len((U&{x+d for x in V})-C)
    A=set(range(0,a*(n+1),a))|set(range(c,c+b*(m+1),b))
    direct_gap=len({x-y for x in A for y in A})-len({x+y for x in A for y in A})
    assert direct_gap==M0+N0-L0
    return direct_gap,M0,N0,L0


if __name__=='__main__':
    from itertools import product
    from random import Random
    cases=0
    for a,b,n,m,c in product(range(1,7),range(1,7),range(5),range(5),range(-12,13)):
        actual=gap(a,b,n,m,c,components=True)
        expected=direct(a,b,n,m,c)
        assert actual==expected,(a,b,n,m,c,actual,expected)
        cases+=1
    print('Exhaustive exact direct-component cases:',cases)
    rng=Random(139)
    for _ in range(5000):
        a,b=rng.randint(1,25),rng.randint(1,25)
        n,m=rng.randint(0,30),rng.randint(0,30)
        c=rng.randint(-2*b*m-1,2*a*n+1)
        actual=gap(a,b,n,m,c,components=True)
        expected=direct(a,b,n,m,c)
        assert actual==expected,(a,b,n,m,c,actual,expected)
    print('Seeded larger exact direct-component cases: 5000')
    for _ in range(1000):
        a,b,n,m=[rng.randrange(10**80,10**81) for _ in range(4)]
        c=rng.randrange(-b*m,a*n+1)
        v=gap(a,b,n,m,c)
        assert v>=0
        assert v==gap(b,a,m,n,-c)
        assert v==gap(a,b,n,m,a*n-c-b*m)
    print('Huge integer symmetry and nonnegativity cases: 1000')
