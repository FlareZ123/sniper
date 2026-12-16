"""Exact rational checks for the fixed-power clique-path-star theorem.

This tests the nine-class formula against a direct vertex-pair sum for integer
p, proves the finite lattice certificate by exact integers, and illustrates
(not proves) eventual p=2 rounding on large orders.
"""
from fractions import Fraction as Q
from itertools import product

XS = [35,14,28,7,21,35,14,28,7,21,35,14,28,7,21,35,14,28,42,21,35,14,28,42,21,0,14,28,42,21,35,14,28,7,21]
YS = [0,-8,-16,11,3,-5,-13,-21,6,-2,-10,17,9,1,-7,-15,12,4,-4,-12,-20,7,-1,-9,-17,10,2,-6,-14,13,5,-3,-11,16,8]


def cost(x, y):
    return 24192*x*x+31752*x*y+27783*y*y-1064520*x-691695*y


def broom(p, h, m, q):
    """h clique vertices, m-1 new path vertices, q terminal leaves."""
    assert p >= 1 and h >= 2 and m >= 3 and q >= 1
    beta = Q(1, 2**p)
    N = m-2
    W = Q(q+1)**p
    A = Q(h-1)**(p+1)
    B = Q(h-1)**(1-p)
    X = Q(h)**p+A
    Y = Q(h)**(-p)+B
    E = Q(N*(N+1), 2)
    return (
        Q(2,h)*((h-1)*(h-2)+(h-1)*(Q(h,h-1)**p+Q(h-1,h)**p))
        +(beta*X+2**p*Y)*E+Q(2*N,h)*(beta*A+2**p*B)
        +(X/W+W*Y)*(m-1)+Q(2,h)*(A/W+W*B)
        +q*((X+Y)*m+Q(2,h)*(A+B))
        +Q(N**3-N,3)+(Q(2**p)/W+beta*W)*E
        +(2**p+beta)*q*(N*m-E)+q*(W+1/W)+2*q*(q-1)
    )


def direct(p, h, m, q):
    """Vertex-by-vertex exact formula from series bridges and clique R=2/h."""
    # (type, index, degree): C = clique; T = path incl. hub; L = leaf
    v = [('C',j,h if j == 0 else h-1) for j in range(h)]
    v += [('T',j,2 if j < m-1 else q+1) for j in range(1,m)]
    v += [('L',j,1) for j in range(q)]
    result=Q(0)
    for i,(a,x,d) in enumerate(v):
        for b,y,e in v[i+1:]:
            if a == b == 'C':
                resistance=Q(2,h)
            elif a == 'C':
                resistance=(y if b == 'T' else m)+(Q(2,h) if x else 0)
            elif a == b == 'T':
                resistance=abs(x-y)
            elif a == 'T' and b == 'L':
                resistance=m-x
            else:
                assert a == b == 'L'
                resistance=2
            result += resistance*(Q(d,e)**p+Q(e,d)**p)
    return result


def main():
    checks=0
    for p,h,m,q in product(range(1,5),range(2,7),range(3,8),range(1,6)):
        assert broom(p,h,m,q)==direct(p,h,m,q)
        checks+=1
    print('Exact nine-class versus direct pair checks:',checks)
    min_gap=None
    for r,(x,y) in enumerate(zip(XS,YS)):
        assert (x+21*r)%35==(y+8*r)%35==0
        assert cost(x,y)<=-2253150
        cand=[]
        for i,j in product(range(-1,2), repeat=2):
            X=(-21*r)%35+35*i
            Y=(-8*r)%35+35*j
            assert 2744*cost(X,Y)+32135523920==147*(672*X+441*Y-14785)**2+5*(3087*Y+613)**2
            cand.append((cost(X,Y),X,Y))
        cand.sort()
        assert cand[0]==(cost(x,y),x,y)
        gap=cand[1][0]-cand[0][0]
        min_gap=gap if min_gap is None else min(min_gap,gap)
    assert min_gap==100800
    print('Residue classes: 35; minimum lattice cost gap:',min_gap)
    ncases=0
    for k in (100,1000,10000):
        for r,(x,y) in enumerate(zip(XS,YS)):
            n=35*k+r
            h,m=(21*n+x)//35,(8*n+y)//35
            q=n-h-m+1
            star=broom(2,h,m,q)
            for i,j in product(range(-3,4),repeat=2):
                if i or j:
                    assert broom(2,h+i,m+j,q-i-j)<star,(n,i,j)
            ncases+=1
    print('Illustrative exact finite-size neighborhoods: ',ncases)
    print('The finite checks do not replace the analytic all-graph theorem.')

if __name__ == '__main__':
    main()
