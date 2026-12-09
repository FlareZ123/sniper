from math import gcd


def construct(h):
    assert h >= 2
    lo, hi = 1-h, h
    arcs = []
    for x in range(h):
        for y in range(1-h, h):
            if (x == 0 and y <= 0) or gcd(x, y) != 1:
                continue
            u = (x, y)
            def extreme(u):
                k = min(hi//v if v > 0 else (-lo)//(-v) for v in u if v)
                return tuple(k*v for v in u)
            p, q = extreme(u), extreme(tuple(-v for v in u))
            arcs.extend(((p,q), (q,p)))
    for a in range(1,2*h):
        if gcd(a,h)!=1:
            continue
        b = a+h if a<h else a-h
        p, q = (h-a,h), (h,h-b)
        arcs.extend(((p,q),(q,p)))
    return arcs


def check(h, arcs):
    lo, hi = 1-h,h
    grid = {(x,y) for x in range(lo,hi+1) for y in range(lo,hi+1)}
    lamps = {p for p,q in arcs}
    assert len(lamps)==len(arcs)==len({q for p,q in arcs})
    assert lamps == {q for p,q in arcs} and lamps <= grid
    seen,covered = set(),set()
    for p,q in arcs:
        dx,dy=q[0]-p[0],q[1]-p[1]
        k=gcd(dx,dy)
        assert k>0
        u=(dx//k,dy//k)
        assert u not in seen
        seen.add(u)
        for i in range(1,k+1):
            v=(p[0]+i*u[0],p[1]+i*u[1])
            assert v in grid and (i==k or v not in lamps)
            covered.add(v)
    assert covered==grid
    phi=lambda r:sum(gcd(i,r)==1 for i in range(1,r+1))
    assert len(lamps)==8*sum(phi(r) for r in range(1,h))+4*phi(h)
    return len(lamps)


if __name__=='__main__':
    import sys
    H=int(sys.argv[1]) if len(sys.argv)>1 else 100
    for h in range(2,H+1):
        count=check(h,construct(h))
    print(f'PASS: h=2..{H}; last n={2*H}, lamps={count}')
