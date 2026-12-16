"""Independent exact replay of A25's deterministic construction.
Uses a binary search with inclusive lower bound and SymPy's rational real-root
counter, not the author's custom Euclidean/Sturm implementation.
"""
from fractions import Fraction
from itertools import product
import sympy as sp

x = sp.Symbol('x')

def first_true(f, lo, hi):
    assert f(hi)
    while lo < hi:
        m = (lo + hi) // 2
        if f(m):
            hi = m
        else:
            lo = m + 1
    assert f(lo) and (lo == 0 or not f(lo-1))
    return lo

def children(node):
    n,k = node
    assert k >= 12**n and k%2 == 0
    target = (4*k+1)**(n+1)
    # Finite bound: t=13^(n+1) certainly passes for a retained node.
    t = first_true(lambda t: 4*(8*t+1)**n >= target,0,13**(n+1))
    j = 2*t
    assert 4*(4*j+11)**n < (4*k+3)**(n+1)
    return [(n+1,j),(n+1,j+2)]

def outward(node):
    n,k = node
    D = 16**(n+1)
    def endpoint(c):
        q = first_true(lambda t: 4*t**n > (4*k+c)*D**n,0,14*D)-1
        return q
    return Fraction(endpoint(1),D), Fraction(endpoint(3)+1,D)

def polynomials():
    for h in range(1,10**9):
        for d in range(1,h+1):
            for lead in range(1,h+1):
                for low in product(range(-h,h+1),repeat=d):
                    if max(d,lead,*(abs(i) for i in low))==h:
                        yield sp.Poly.from_list([lead,*low[::-1]],x,domain=sp.QQ)

def advance(node,p):
    level = [node]
    while len(level)<=p.degree():
        level = [y for item in level for y in children(item)]
    boxes = [outward(y) for y in level]
    assert all(a[1]<b[0] for a,b in zip(boxes,boxes[1:]))
    for i,((lo,hi),y) in enumerate(zip(boxes,level)):
        if p.count_roots(sp.Rational(lo),sp.Rational(hi)) == 0:
            return y,i
    raise AssertionError('Root-count pigeonhole failed')

if __name__ == '__main__':
    assert advance((1,12),sp.Poly(4*x**3-7369,x))[1]==1
    assert sp.Poly((x-1)**2,x).count_roots(0,2)==1
    node = (1,12)
    for i,p in zip(range(1,31),polynomials()):
        node,idx=advance(node,p)
        print(i, node[0], idx)
    assert node == (51,32435985219945338434214631813318687159245910525236821516)
    lo,hi = outward(node)
    D=10**55
    assert int(lo*D)==int(hi*D)==122589002617434190741238184939391204983112829387154558978
    print('Exact 30-stage node and 55-digit fractional prefix independently reproduced.')
