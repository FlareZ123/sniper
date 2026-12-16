"""Exact rational certificates for the prolate Neumann threshold.

Python 3 standard library only. The analytic criterion and tail bound
are established in the accompanying manuscript, not by this script.
"""
from fractions import Fraction as F


def weights(n, m):
    if m == 0:
        return F(1), F(0)
    den = 2*m+n-2
    return F(m+n-2, den), F(m, den)


def interval(n, r, J):
    assert n >= 2 and r >= 1 and J >= 1
    e = 1-1/(r*r)
    # Q_m(e)=xi^(-m) Z_m(xi), e=xi^(-2), plus two derivatives.
    qm = (F(1), F(0), F(0))
    qp = qm
    P = [F(1), F(0)]
    for m in range(1, 2*J):
        a, b = weights(n, m)
        q = ((qm[0]-b*e*qp[0])/a,
             (qm[1]-b*(qp[0]+e*qp[1]))/a,
             (qm[2]-b*(2*qp[1]+e*qp[2]))/a)
        l = m+1
        W = l*q[0]-2*e*q[1]
        Wp = (l-2)*q[1]-2*e*q[2]
        assert W > 0
        P.append(l-1-2*e*Wp/W)
        qp, qm = qm, q
    # p_{j,m} is the law after 2j transitions on nonnegative degrees.
    prob = [F(1)]
    S = F(0)
    d = F(1,2)
    power = e
    for step in range(1, 2*J+1):
        nxt = [F(0)]*(step+1)
        for m in range((step-1)%2, step, 2):
            a,b = weights(n,m)
            nxt[m+1] += a*prob[m]
            if m:
                nxt[m-1] += b*prob[m]
        prob = nxt
        if step%2==0:
            j=step//2
            C = sum(prob[m]*P[m] for m in range(0,step+1,2))
            assert sum(prob)==1
            assert 0 < C <= 2*j-1
            S += d*power*C
            power *= e
            d *= F(2*j-1,2*j+2)
    # d and power have already advanced to J+1.
    tail = d*power*((2*J+1)/(1-e)+2*e/(1-e)**2)
    return S, S+tail


def check(n, lo, hi, J):
    lo,hi=F(lo),F(hi)
    s,t=interval(n,lo,J)
    a,b=interval(n,hi,J)
    assert t<1, (n,lo,float(t))
    assert a>1, (n,hi,float(a))
    print(f'n={n:3d}  {lo} < R_n < {hi}  '
          f'low margin={float(1-t):.8g} high margin={float(a-1):.8g}; J={J}', flush=True)


if __name__=='__main__':
    for case in [(2,'3.0867','3.0869',110), (3,'2.667','2.669',75),
                 (4,'2.492','2.494',65), (10,'2.201','2.203',50),
                 (5,'2.393','2.395',60), (20,'2.104','2.106',50),
                 (50,'2.043','2.044',50), (100,'2.022','2.023',50)]:
        check(*case)
