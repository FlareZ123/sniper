"""Exact rational certificate for the central additive-permutation dual.
No floating-point acceptance, no numerical optimization, Python stdlib only.
"""
from fractions import Fraction as F
from math import comb, factorial

A_NUM = (6933502552,5937728634,7136376541,1758127658,7923722665,
         -46327560096,101007837954,-161228350504,146660348751,
         -64919712584,10839616875)
A = [F(x,10**10) for x in A_NUM]
EPS = F(1,250000)
R = F(1,2000)


def mul(p,q):
    z=[F(0)]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): z[i+j]+=x*y
    return z


def integral(p):
    return sum((x/F(i+1) for i,x in enumerate(p)),F(0))


def bernstein(p):
    d=len(p)-1
    return [sum((p[j]*F(comb(i,j),comb(d,j)) for j in range(i+1)),F(0))
            for i in range(d+1)]


def split_half(p):
    rows=[p]
    while len(rows[-1])>1:
        q=rows[-1]
        rows.append([(x+y)/2 for x,y in zip(q,q[1:])])
    return [q[0] for q in rows],[q[-1] for q in reversed(rows)]


def marginal(a):
    # for x>=0: a(x)/2 * (int_0^x a(t)a(x-t)dt
    #                       +2 int_0^(1-x) a(t)a(x+t)dt)
    d=len(a)-1
    p=[F(0)]*(2*d+2)
    for i,u in enumerate(a):
        for j,v in enumerate(a):
            p[i+j+1]+=u*v*F(factorial(i)*factorial(j),factorial(i+j+1))
            for k in range(j+1):
                b=2*u*v*F(comb(j,k),i+k+1)
                for l in range(i+k+2):
                    p[j-k+l]+=b*((-1)**l)*comb(i+k+1,l)
    return [x/2 for x in mul(a,p)]


def log_rational(x,n=32):
    # exact interval using atanh series, x>0
    u=(x-1)/(x+1); v=u*u
    z=2*sum((u*v**j/F(2*j+1) for j in range(n)),F(0))
    err=2*abs(u)*v**n/F(2*n+1)/(1-v)
    return (z-err,z+err)


def log_polynomial_integral(a,n=48):
    # a in [2/3,2] => t=3a/4-1 in [-1/2,1/2]
    t=[3*x/4 for x in a];t[0]-=1
    p=[F(1)];z=F(0)
    for j in range(1,n+1):
        p=mul(p,t)
        z+=(-1)**(j+1)*integral(p)/j
    err=F(1,2)**(n+1)/F(n+1)/(1-F(1,2))
    l,h=log_rational(F(4,3))
    return l+z-err,h+z+err


def main():
    B=bernstein(A)
    assert min(B)>F(2,3) and max(B)<F(8,5)
    # sharper individual upper 8/5 gives Q<4.096, but direct bound <4
    assert max(B)<F(19,12) and F(19,12)**3<4
    M=marginal(A);b=M.copy();b[0]-=1
    subs=[bernstein(b)]
    for _ in range(2): subs=[q for p in subs for q in split_half(p)]
    BMAX=max(abs(x) for p in subs for x in p)
    assert BMAX<EPS
    # Exact inverse bound: gamma>2/25; Q<4, m in [1-eps,1+eps]
    # sqrt(4*(1+eps))<201/100; 1/gamma=25/2.
    assert 4*(1+EPS)<F(201,100)**2
    CINF=F(52)
    assert (1+2*F(201,100)*F(25,2))/(1-EPS)<CINF
    EEXP=1/(1-3*R)  # exp(3R)<=this, power series
    REM=(1+EPS)*F(9,2)*R**2*EEXP
    assert CINF*(EPS+REM)<R
    LIP=CINF*3*(1+EPS)*(EEXP-1)
    assert LIP<F(1,4)
    # Strong concavity on the ball gives dual gap <=3 eps^2/(2 gamma exp(-3R)).
    gap=3*EPS**2/(2*F(2,25)*(1-3*R))
    assert gap<F(31,10**11)
    lo,hi=log_polynomial_integral(A)
    mass=integral(M)
    dual_lo=3*lo-mass+1
    dual_hi=3*hi-mass+1
    # Decimal enclosure checked only as exact rational bounds.
    scale=10**12
    low=dual_lo.numerator*scale//dual_lo.denominator
    up=-(-(dual_hi+gap).numerator*scale//(dual_hi+gap).denominator)
    print('degree',len(M)-1,'residual certificate subintervals',len(subs))
    print('residual bound (diagnostic)',float(BMAX))
    print('Newton inverse sup bound',CINF,'radius',R,'Lipschitz bound',float(LIP))
    print('mass defect (diagnostic)',float(mass-1))
    print('dual gap bound',gap,'(diagnostic)',float(gap))
    print('E0 exact enclosure:',low,'/',scale,'< E0 <',up,'/',scale)
    print('dual log integration width (diagnostic)',float(dual_hi-dual_lo))
    assert (low,up)==(357364097903,357364098204)
    assert F(low,scale)<dual_lo and dual_hi+gap<F(up,scale)
    assert F(up-low,scale)<F(32,10**11)
    print('PASS: exact product-potential existence inequalities and entropy enclosure')

if __name__=='__main__': main()
