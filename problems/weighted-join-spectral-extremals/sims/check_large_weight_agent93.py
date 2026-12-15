"""Exact rational diagnostics for large-weight classification.
No numerical eigenvalue tie-breaking is used for the b=3u+2 case.
Decimal arithmetic checks the strict comparisons for the irrational cases.
"""
from fractions import Fraction as F
from decimal import Decimal as D, localcontext

def q2(u,a):
    A=a-1
    x=2*u-A
    c1=F(2*(2*u+1)**2,3*u+1)
    c2=F(4*(u+1)*(2*u+1),3*u+2)
    return (c1/x+F(2*u+2,2*u+1),
            c1/(2*u)+F(2*u+2,x+1),
            c2/(x+1)+F(2*u+1,2*u),
            c2/(2*u+1)+F(2*u+1,x))

for u in range(1,501):
    for a in range(1,u+1):
        j1,j2,j3,j4=q2(u,a)
        assert j1>=j2 and (j1>j2 or a==1)
        assert j1>max(j3,j4)
    j1,j2,j3,j4=q2(u,u+1)
    j0=F(4)+F(2,u)+F(1,3*u+1)
    assert j0-j1==F(2*u*u+2*u+1,(3*u+1)*(2*u+1))
    # Correct exact second gap from direct subtraction; numerator
    # (12u^2+11u+2)-(4u^2+4u+1)-2u(3u+1).
    assert j0-j2==F(2*u*u+5*u+1,u*(3*u+1))
    assert j0-j3==F(u+2,3*u+2)+F(3,2*u)+F(1,3*u+1)
    assert j0-j4==F(2*u,3*u+2)+F(1,u)+F(1,3*u+1)
    assert j0>max(j1,j2,j3,j4)

with localcontext() as ctx:
    ctx.prec=70
    for b in range(3,1001):
        u,j=divmod(b,3)
        def roots(k):
            r=(D(k-1)+(D((k-1)**2+4*k*(b-k))).sqrt())/2
            return r,D(b-k-1)
        # Discrete maximum, checking the competing neighbors of the
        # exact continuous optimum, and their leading-order comparisons.
        r,rp=roots(u)
        nu=r+rp
        if u>1:
            assert nu>sum(roots(u-1))
        if u+1<b:
            v=sum(roots(u+1))
            assert nu==v if j==2 else nu>v
        for a in (1,u,u+1):
            C=D(a+b-2)
            assert (nu>C)==(a<=u)
            assert (nu==C)==(j==2 and a==u+1)
        if j==2:
            continue
        v=D(b-u);k=D(u)
        c=(k+v*k/r)**2/(k+v*(k/r)**2)
        for a in range(2,u+1):
            A=D(a-1)
            assert c/(r*(r-A))>v/(rp*(rp-A))
print("PASS: exact rational second-order comparisons, integer tie identities, and 998 irrational/rational split-size diagnostics")
