"""Exact scalar bridge for all-order genuine D=8 high-cut caps.
Only standard library. Graph and electrical reductions are proved in
../im-results/degree-eight-highcut-all-orders-agent57.md.
"""
from fractions import Fraction as F
from functools import lru_cache

A = F(1674427, 8769900)
M = -F(4172173, 26309700)
TAU, C = F(2, 9), F(9, 40)
D1, LAMBDA, D7 = F(1, 360), F(1, 640), F(7, 576)
P0, P4 = F(31, 35)**7, F(559, 630)**7
START_N = {2: 815, 4: 454, 6: 828}
GAP = F(266267483146142368755413, 399180499552532224800000000)
INTERCEPT = {
    2: -F(608937956511067955896437791, 1121428893118773657600000000),
    4: -F(619436284173304240019886750482261, 2047885330499315208489369600000000),
    6: -F(685887933529008424557019165182880678091153, 1242526127992523064861940507130265600000000),
}

@lru_cache(None)
def flowlength(n, p):
    """Upper bound on arc count of an acyclic integral p-flow."""
    assert n >= 2 and p >= 1
    f = [0] * (n-1)
    for i in range(1, n-1):
        f[i] = min(f[i-s] + min(4*s, p+s*(s-1)//2)
                   for s in range(1, min(i, 8)+1))
    return p + f[-1]

def target(n,k):
    return 3*((n-1)*A + (k//2)*M)

def endpoint_margins(n,k,tail=False):
    assert n >= 23 and k in START_N
    N = n-1
    m0 = 4*N-k//2
    ell = F(k+6, 8*k-1)
    eta = int(k==6)
    tmax = F(3*N,2)+eta if tail else 3*N//2+eta
    U = F(1) if tail else F(flowlength(n,7),flowlength(n,7)+49)
    Kmin = 4*N-F(k*(k-1),2)
    H = (D1-LAMBDA)*(m0-tmax)+LAMBDA*Kmin
    minsum = TAU*m0+H
    def reserve(mu):
        return (U-TAU)*H-D7*(N-mu-TAU*m0)
    G = k*(P0-(F(31,35)-(ell-C)/7)**7)
    leaf = N*P0+F(tmax,2)*(P4-P0)-G
    q = F(6*n-(33 if k==2 else 48),13)
    if not tail:
        q = q.numerator//q.denominator
    # Only the four small root-six profiles need the twelve-cut baseline.
    B = 12 if not tail and k==6 and 23 <= n <= 26 else 10
    beta = F(2,B)
    # At k=6 every <=10 nonsingleton shore has >=8 vertices.
    # Two leaf blocks in the selected-edge quotient cost >=14 extra vertices.
    correction = F(q,20) + (F(n-15,30) if B==12 else 0)
    forest = N*beta+(F(1,4)-beta)*leaf+correction
    def ordinary(mu):
        return (TAU+U)*(N-mu)-TAU*U*m0-reserve(mu)
    if k==2:
        if tail:
            hi = F(1)
        else:
            l = flowlength(n-1,7)
            hi = min(F(l+49,l+98),(N-minsum)/2)
        lo = F(5,9)
        assert lo<=hi
        return tuple(target(n,k)-(ordinary(2*w)+2*w*w+forest+
                                    2*(1-beta)*(1-w)) for w in (lo,hi))
    p = k-1
    V = F(1) if tail else F(flowlength(n,p),flowlength(n,p)+p*p)
    lo = k*ell
    hi = F(k) if tail else min(k*V,N-minsum)
    assert lo<=hi
    return tuple(target(n,k)-(ordinary(mu)+(ell+V)*mu-ell*V*k+forest+
                              (F(2,k)-beta)*((k-mu)/(k-1))**(k-1))
                 for mu in (lo,hi))

def main():
    assert D1+6*LAMBDA==D7
    for j in range(1,8):
        d=F(j,36*(9+j))
        assert D1+LAMBDA*(j-1)<=d<=D7
    # Only the two leaf minima are used for the packing inequalities.
    for k in (2,4,6):
        for s in range(2,8):
            assert s*(9-s)>8
            if k!=2:
                assert s*(9-s)-(8-k)+2*max(0,s-1-k)>8
            if k==6:
                assert s*(9-s)>10
                assert s*(9-s)-(8-k)+2*max(0,s-1-k)>10
    for s in range(3,7):
        assert s*(9-s)>16
    # All tail endpoints are affine in N, with the SAME slope.
    reserve_slope=(1-TAU)*((D1-LAMBDA)*F(5,2)+4*LAMBDA)-D7*(1-4*TAU)
    forest_slope=F(1,5)+(P0+F(3,4)*(P4-P0)+F(6,13))/20
    assert 3*A-(1-3*TAU)-forest_slope+reserve_slope==GAP>0
    total=0
    for k,start in START_N.items():
        ends=endpoint_margins(23,k,tail=True)
        # Independent endpoint evaluation of the intercept; same slope proven above.
        assert min(ends)-22*GAP==INTERCEPT[k]
        assert endpoint_margins(24,k,tail=True)==tuple(x+GAP for x in ends)
        assert GAP*(start-1)+INTERCEPT[k]<=0<GAP*start+INTERCEPT[k]
        minimum=min((min(endpoint_margins(n,k)),n) for n in range(23,start+1))
        assert minimum[0]>0,(k,minimum)
        total+=start-22
        print(f'k={k} finite n=23..{start} count={start-22}; minimum={minimum[0]} at n={minimum[1]}')
        print(f'k={k} affine N>={start}; first margin={GAP*start+INTERCEPT[k]}')
    assert total==2031
    print('PASS: 2031 exact finite profiles, three positive affine tails, all orders n>=23')

if __name__=='__main__':
    main()
