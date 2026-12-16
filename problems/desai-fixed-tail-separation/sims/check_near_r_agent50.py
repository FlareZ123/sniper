"""Exact scalar checks for the uniform near-r reduction; not a proof by census."""
from fractions import Fraction as Q
from math import comb


def ratio(n, l, j):
    out = Q(1)
    for i in range(1, j + 1):
        out *= Q(l+i, n-l-i+1)
    return out


def run():
    assert 512*100*2**32 < 3**32
    assert 128*32**2*2**32 < 3**32
    scalar = 0
    subsets = 0
    high = 0
    for l in range(32, 97):
        for r in range(4, 33):
            eps = Q(r**3, 2)*Q(2, r-1)**l
            assert eps < Q(1, 100*r*r)
            assert r*l*eps < Q(1,l)
            for n in {r*l, r*l+l//2, (r+1)*l-1}:
                t = n-l
                a = Q((l+1)*(l+2), (t-1)*(t-2))
                ap = Q((l+2)*(l+3), (t-2)*(t-3))
                assert a < Q(1,7) and ap < Q(1,7)
                assert Q(n*(l+1),t*(t-1)) < Q(1,2)
                assert 1 + Q(1,2) + eps < 2
                assert a + Q(1,2) + eps < 1
                db = (Q(n*(l+1),t-1)+t*eps)/(1-a)
                eb = (l+1+Q((l+2)*(l+3),t-2)+Q(t*(t-1),l+1)*eps)/(1-ap)
                assert db < Q(13,8)*(l+1) < 2*l
                assert eb < Q(13,8)*(l+2) < 2*l
                scalar += 1
                if r >= Q(l,2)+4:
                    assert Q((l+1)**2,t-1)+Q((l+3)*(l+1)*(l+2),(t-1)*(t-2))+t*eps < 2
                    high += 1
            # Majorize every folded non-singleton term at the worst N=RL.
            n = r*l
            c = [Q(comb(r,q)*comb(n,l),comb(n,q*l)) for q in range(2,r//2+1)]
            assert c[0] <= comb(r,2)*Q(2,r-1)**l
            assert all(y <= x for x,y in zip(c,c[1:]))
            assert 2*sum(c) <= eps
            subsets += len(c)
        x = Q(l*l,2)+3*l-1
        margin = 2-Q((l+1)**2)/x-Q((l+3)*(l+1)*(l+2))/(x*(x-1))-Q(1,l)
        assert margin == Q(3*l**4+6*l**3-142*l*l+36*l-8,l*(l*l+6*l-4)*(l*l+6*l-2)) > 0
    # Every singleton base and longer-offset bound used in the near-r family.
    families = 0
    for l in range(32,129):
        for r in range(4, min(30,l//2+4)):
            for e in range(2,min(l-1,12)+1):
                n = r*(l+2)+e-2
                t = n-l
                if 2*(l+e+r)>n:
                    continue
                g1,g2=ratio(n,l,1),ratio(n,l,2)
                assert (1-(r-2)*g1-(r-1)*g2)*t >= r-1+e
                assert ratio(n,l,e) <= Q(2,r)**e
                families += 1
    print(f'PASS {scalar} scalar cases; {subsets} folded-cardinality terms; {high} high-R cases; {families} near-r singleton cases')


if __name__ == '__main__':
    run()
