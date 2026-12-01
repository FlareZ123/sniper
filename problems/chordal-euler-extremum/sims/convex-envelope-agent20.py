#!/usr/bin/env python3
"""Independent convex-envelope arithmetic and effective stability bounds."""
from fractions import Fraction as F

def hull(points):
    # Upper concave envelope: every discarded point is dominated
    # by a convex combination of retained points.
    ys = {}
    for x, y in points:
        ys[x] = max(y, ys.get(x, -1))
    h = []
    for x,y in sorted(ys.items()):
        while len(h) >= 2:
            (a,b),(c,d) = h[-2:]
            if (c-a)*(y-d) < (d-b)*(x-c):
                break
            h.pop()
        h.append((x,y))
    return h

def finite_checks(N=140):
    A = [1,0]+[0]*(N-1)
    H = [[(1,1)], []]+[[] for _ in range(N-1)]
    for m in range(2,N+1):
        A[m] = max((p-1)*A[m-p] for p in range(2,m+1))
        H[m] = hull(((p-1)*x,(p-2)*y)
                    for p in range(2,m+1) for x,y in H[m-p])
    small = [1,2,3,4,5,6,8,11,15,19,24,31,42,57,73]
    exceptions = {17,22,27,32,37}
    for n in range(2,N+1):
        C,P = max(((k-2)*x+y,(k-2)*x) for k in range(2,n+1)
                  for x,y in H[n-k])
        if n>=3:
            assert 36*P >= 35*A[n-1], (n,C,P,A[n-1])
        if n<=16:
            expected=small[n-2]
        else:
            t=(-(n-1))%5
            j=(n-1-4*t)//5
            expected=3**t*4**j+(3**(j-1) if t==0 else 2**(t-1)*3**j)
            if n in exceptions:
                q=(n-1)//5
                expected=5*4**(q-1)+4*3**(q-2)
        assert C==expected,(n,C,expected)
        if n>=8:
            if n==11:assert 20*C==19*A[n]
            else:assert 16*C<=15*A[n],(n,C,A[n])
    print('PASS: independent convex-envelope value/large-deletion/gap checks, orders 2..'+str(N))
    return A

def bounds():
    g,c,e=F(76,81),F(47,50),F(1,100000)
    assert c-e>F(15,16)
    assert F(1,4)**18<e # n>=600; m=n-k-1>=593
    assert F(5,6)**42/2+g<c
    assert F(4,5)**49/3+e+g<c
    assert F(5,6)+e<c
    assert g+e<c
    assert (1+e)*(1-F(1,7))<c
    assert (1+e)*F(5,6)<c
    assert g+(3-g)*F(4,5)**33<c
    assert F(243,256)-e>c
    assert F(243,256)+e<F(80,81)
    assert F(243,256)**2<F(15,16)
    print('PASS: rational effective stability inequalities')

if __name__=='__main__':
    finite_checks(); bounds()
