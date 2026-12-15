"""Exact bounded-polytope certificates for the contact-cover theorem."""
from fractions import Fraction as F
from itertools import combinations


def solve(rows):
    n = len(rows)
    a = [list(map(F, r)) for r in rows]
    for i in range(n):
        p = next((j for j in range(i, n) if a[j][i]), None)
        if p is None:
            return None
        a[i], a[p] = a[p], a[i]
        v = a[i][i]
        a[i] = [x / v for x in a[i]]
        for j in range(n):
            if i != j and a[j][i]:
                v = a[j][i]
                a[j] = [x-v*y for x, y in zip(a[j], a[i])]
    return tuple(r[-1] for r in a)


def cert(zmax, eta, mean, frame, t=F(3,10), zmin=F(5,6)):
    # Variables a0,a1,a2,a3,a4,y,z. Each row represents c.x <= RHS.
    rows = []
    def add(d,b):
        rows.append(tuple(F(d.get(i,0)) for i in range(7))+(F(b),))
    for i in range(4):
        add({i:1,i+1:-1},0)
    add({4:2*t,5:-1,6:1},t*t)
    add({0:-2,5:1,6:-4},-1)
    add({0:-1,1:-1,5:1,6:F(-9,2)},F(-9,4)+eta)
    add({5:1},1)
    add({5:-1,6:1},t*t)
    add({6:-1},-zmin)
    add({6:1},zmax)
    add({i:1 for i in range(5)},mean)
    add({i:-1 for i in range(5)},mean)
    vertices = set()
    rank = 0
    count = 0
    for ids in combinations(range(len(rows)),7):
        count += 1
        x = solve([rows[i] for i in ids])
        if x is None:
            continue
        rank += 1
        if all(sum(a*b for a,b in zip(row,x))<=row[-1] for row in rows):
            vertices.add(x)
    assert count == 1716
    best = max(sum(a*a for a in x[:5])-frame*x[5] for x in vertices)
    assert best < 0
    print("Z", zmax, "nonsingular", rank, "vertices", len(vertices), "max Q", best)
    return rank, len(vertices), best


def main():
    Z=F(1003,1200)
    l=F(9817,50000)
    u=1-4*l
    s0=1-3*l
    L=1+((1-Z)*(1-s0)**2-s0*s0)/(2*l*(s0-l))
    U=(-l-L*(1-2*l))/l
    assert 0<l<=F(1,5) and 0<u<1 and 2*l<=s0<1
    assert Z<F(8,9)
    assert 1-F(9,8)*Z>(l/(1-l))**2
    assert (1-Z)*(1-2*l)**2-(2*l)**2<0 and L<0
    assert -l-L*(1-2*l)>0 and U+F(1,4)<=F(27,100)
    assert (2*(1-L)*l+L)/u>=F(9,10)
    assert 40*(F(1,5)-l)<=F(3,20)
    L=F(9,2)*(1-F(64,75))-1
    assert -1-3*L+F(1,4)==F(27,100) and 2+3*L==F(49,50)
    assert cert(F(15,16),F(0),F(0),F(5,4))==(552,30,F(-145859,591680))
    assert cert(Z,F(27,100),F(3,20),F(9,10))==(552,80,F(-18437167,1244160000))
    assert cert(F(64,75),F(27,100),F(0),F(49,50))==(552,32,F(-1518379,19440000))
    print("PASS: all three strict contact-cover certificates")


if __name__=="__main__":
    main()
