"""Exact small residuals for the even-t gamma-kernel theorem (stdlib only).

The infinite ranges are covered by the endpoint argument in the proof;
this script checks just the finite arithmetic used there.
"""
from math import comb


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def unsigned(p, c, k, j):
    """Gamma coefficient of the unsigned kernel on gamma monomial k."""
    r = p * (c - 1)
    s = r - k
    if not (0 <= k <= r and 0 <= j <= min(2*p, s+p)):
        return 0
    return C(k+2*p, 2*p-j) * sum(
        2**b * C(2*s, b) * C(2*p-j, j-b)
        for b in range(min(j, 2*s)+1)
    )


def kernel(p, c, k, j):
    return unsigned(p,c,k,j) - c*(-4)**j*C(p,j)


def gamma_next(p,c,g):
    """g is the padded gamma vector of h_c; output that of h_{c+1}."""
    r=p*(c-1)
    assert len(g)==r+1
    out=[0]*(r+p+1)
    for k,v in enumerate(g):
        if v:
            for j in range(min(2*p, r+p-k)+1):
                out[k+j]+=v*kernel(p,c,k,j)
    assert all(v%(c+1)==0 for v in out)
    return [v//(c+1) for v in out]


def gamma(p,d):
    g=[1]
    for c in range(1,d):g=gamma_next(p,c,g)
    return g


def finite_checks():
    cases=[(2,c) for c in range(2,7)]+[(3,2),(4,2)]
    negatives=[]
    count=0
    for p,c in cases:
        r=p*(c-1)
        ell=next(k for k in range(r+1) if C(2*p+k,2*p)>=c)
        for k in range(ell,r+1):
            for j in range(min(2*p,r+p-k)+1):
                count+=1
                value=kernel(p,c,k,j)
                if value<0: negatives.append((p,c,k,j,value))
    expect=[(2,c,2*(c-1),2,C(2*(c+1),2)-16*c) for c in range(2,7)]+[(4,2,4,4,-17)]
    assert negatives==expect, (negatives,expect)
    print('finite signed-kernel entries:',count,'negative exceptions:',negatives)
    for p,d in [(2,d) for d in range(3,8)]+[(4,3)]:
        g=gamma(p,d)
        assert min(g)>=0,(p,d,g)
        print('gamma p,d=',p,d,':',g)
    assert C(15,5)>=2*4**5 and C(16,4)>=3*4**4
    assert C(12,3)>=3*4**3 and C(16,2)>=7*4**2
    assert C(12,2)*C(10,5)+6*4**5 >= 2*(4**6-C(12,6))
    print('all residual checks passed')


if __name__=='__main__':finite_checks()
