#!/usr/bin/env python3
"""Independent exact certificate for Albright et al. Conjecture 3.4.

No graph enumeration, no degree-profile DP, no numerical linear algebra, and
no CAS dependency.  The degree-pair bound is proved in the accompanying
Agent145 review. Multivariate Newton differences certify the entire integer
orthant, not a cutoff in graph order.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb, prod


def path_score(k, t):
    l = k - 1
    v = t + 2*l
    return 2*(l-Q(2*l*l, v)+Q(l*(4*l*l-1), 3*v*v))-2+Q(3, v)


def lollipop_score(n, k):
    b = n-k
    q = k*(k-1)+2*b
    return 2*(b-Q(2*b*b,q)+Q(b*(4*b*b-1),3*q*q))-2+Q(3,q)+Q(2*(k-1)**3,q*q)


def pair_bound(k, t, adj, d, e):
    """Local C_B upper bound, valid for any exterior mass distribution."""
    qmax = (k-2)*(k-3)+2*(d+e-adj)+t
    assert qmax >= 2*k+t and qmax >= d+e
    # Shorting every other vertex gives a parallel edge + two-arm circuit.
    r0 = 1/(Q(adj)+Q((d-adj)*(e-adj),d+e-2*adj))
    c = Q(d*e,d+e)
    delta = max(Q(0), c*r0*r0-r0/2)
    return Q(k,2)*(1-Q(d+e,qmax))**2-delta


def scalar_bound(k,t,adj):
    """Degree-free bound: maximize mass and minimize the variance margin."""
    smax=2*(k-2+adj)
    assert smax>=4
    a=(k-2)*(k-3)+t-2*adj
    assert a>=0 # the triangle t=0 is treated separately
    if adj:
        margin=min(Q(1,9),Q(2*(smax-2),(smax+2)**2))
    else:
        margin=Q(2,smax)
    return Q(k,2)*(1-Q(4,a+8))**2-margin


def finite_block():
    # For k>=16, P(k,0)-k/2=(k-16)/6+4/(3*(k-1))>0.
    # For all k>=3 P is strictly increasing with t>=0 (analytic proof).
    cutoff = {3:22,4:10,5:8,6:6,7:6,8:4,9:4,10:4,
              11:4,12:2,13:2,14:2,15:2}
    count = 0
    scalar_count=0
    scalar_least=None
    least = None
    least_parameters = None
    for k, stop in cutoff.items():
        assert stop % 2 == 0 and path_score(k, stop) > Q(k,2)
        for t in range(0, stop, 2):
            # Sole 2-connected graph of order three with no exterior is
            # K3. Its three pairs have C=0, equal to the P3 far edge.
            if (k,t)==(3,0):
                assert lollipop_score(3,1)==0
                continue
            target = path_score(k,t) if t else max(
                lollipop_score(k,h) for h in range(1,k))
            for adj in (0,1):
                if 2*(k-2+adj)>=4:
                    gap=target-scalar_bound(k,t,adj)
                    assert gap>0,(k,t,adj,gap)
                    scalar_count+=1
                    if scalar_least is None or gap<scalar_least:
                        scalar_least=gap
                # If x,y are not adjacent, their degrees are <=k-2.
                # Symmetry permits d<=e.
                for d in range(2,k-1+adj):
                    for e in range(d,k-1+adj):
                        qmax = (k-2)*(k-3)+2*(d+e-adj)+t
                        if qmax < 2*k+t:
                            continue # impossible in a 2-connected block
                        gap = target-pair_bound(k,t,adj,d,e)
                        assert gap>0,(k,t,adj,d,e,gap)
                        count+=1
                        if least is None or gap<least:
                            least,least_parameters=gap,(k,t,adj,d,e)
    assert scalar_count==64 and scalar_least==Q(1,18)
    print("PASS: 64 degree-free scalar gates, strict minimum",scalar_least,flush=True)
    assert count==1183 and least==Q(1,18)
    assert least_parameters==(4,0,1,2,2)
    print("PASS: 13 monotone cutoffs, 1183 degree-pair gates, triangle identity;",
          "strict minimum",least,"at",least_parameters,flush=True)


def S(v):
    num=4*v**3-v
    assert num%3==0
    return num//3


def E(n,r):
    return S(n+r*(r-1)//2)-S(r*(r+1)//2)+r**3


def H(n,r):
    return 4*n*n+4*n*r*r-5*r**3-10*r*r-8*r-3


def I(n,r,j):
    return E(n,r)+j*H(n,r)


def P(d,r,j,l,branch):
    n=r+l
    s=2*n+r*(r-1)+2*j
    rp,jp=(r,j-d+1) if branch=="A" else (r-1,r-d+j)
    return (d*r*(I(n,r,j)-I(n-1,rp,jp))-r*(s-d)**2
            -d*r*(s-3*d+1)-d*j*(r-j)*(4*r*(l-1)+1))


def parameters(case, x):
    a,b,c,t=x
    if case=="A1":
        return (2+b,2+b+a+c,1+b+a,2+t,"A")
    if case=="A2":
        return (2+b,3+b+c,1+b,1,"A")
    assert case=="B"
    return (2+a+b,2+a+b+c,a,1+t,"B")


def newton():
    # E as a rational polynomial has total degree <=6. The interpolation
    # slope identity below has total degree <=6, so a 7x7 grid proves it.
    for n,r in product(range(7),repeat=2):
        assert E(n,r+1)-E(n,r)==r*H(n,r)
    # P has total degree <=8, even after each affine substitution.
    # For |alpha|>8 its forward difference at 0 is zero.
    # Newton's multivariate expansion writes P(x) as the sum of
    # Delta^alpha P(0) * product_i binom(x_i,alpha_i).
    # All basis functions are nonnegative on integer x_i>=0.
    D=8
    indices=[x for x in product(range(D+1),repeat=4) if sum(x)<=D]
    assert len(indices)==495
    expected={"A1":(126,16,194),"A2":(26,92,92),"B":(143,16,104)}
    for case in expected:
        vals={x:P(*parameters(case,x)) for x in indices}
        co={}
        for alpha in indices:
            co[alpha]=sum(
                (-1)**(sum(alpha)-sum(beta))*
                prod(comb(a,b) for a,b in zip(alpha,beta))*vals[beta]
                for beta in product(*(range(a+1) for a in alpha))
            )
        assert min(co.values())>=0,case
        positive=[v for v in co.values() if v]
        got=(len(positive),min(positive),co[(0,0,0,0)])
        assert got==expected[case],(case,got)
        print("PASS: Newton orthant",case,"495 coefficients,",
              "positive/minimum/constant",got,flush=True)


if __name__=="__main__":
    finite_block()
    newton()
    print("PASS: all independent finite and universal arithmetic obligations")
