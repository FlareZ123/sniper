#!/usr/bin/env python3
"""Exact rational certificates for the two-dimensional Schatten modulus.
Run with Python 3 and sympy==1.14.0. No floating point arithmetic, grid,
interval sampling, or unproved positivity checks. See
../im-results/intermediate-schatten-scalar-criterion-agent3.md.
"""
from math import comb
from sympy.polys.fields import field
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
import argparse

CASES = {
    ("3/2", "1"): (0, 0),
    ("3/2", "3"): (0, 4),
    ("4/3", "1"): (0, 0),
    ("4/3", "8/3"): (32, 32),
}

def certify(p_text, q_text):
    p, q = QQ(p_text), QQ(q_text)
    r = q / p
    P, Q = int(p.numerator), int(p.denominator)
    K, u, v = field("u,v", QQ)
    s = (1-u**Q)/(1+u**Q)
    a = 1+s
    # All derivative quantities below are normalized by g, a positive scalar.
    # alpha=g_s/g, gamma0=g_c/(c*g), E=g_ss/g,
    # K0=g_sc/(c*g), T=g_cc/g, z=c^2.
    if q == 1:
        # u=((1-s)/(1+s))^(1/Q), v=(mu_-/mu_+)^(1/P).
        # The full regular domain is 0<u<v<1.
        c = (1+u**P)*(1-v**P)/((1-u**P)*(1+v**P))
        wp = 1/(1+v**Q)
        wm = 1-wp
        M, D = 1+u**P, 1-u**P
        Ms, Ds = p/a*(1-u**(P-Q)), p/a*(1+u**(P-Q))
        Mss = p*(p-1)/a**2*(1+u**(P-2*Q))
        Dss = p*(p-1)/a**2*(1-u**(P-2*Q))
        mup, mum = M+c*D, M-c*D
        lp, lm = (Ms+c*Ds)/mup, (Ms-c*Ds)/mum
        mp, mm = D/mup, -D/mum
        def avg(X,Y):
            return wp*X+wm*Y
        alpha = avg(lp,lm)/p
        gamma = avg(mp,mm)/p
        E = (avg((Mss+c*Dss)/mup,(Mss-c*Dss)/mum)
             +(r-1)*avg(lp**2,lm**2))/p+(1-q)*alpha**2
        Ksc = (avg(Ds/mup,-Ds/mum)+(r-1)*avg(lp*mp,lm*mm))/p+(1-q)*alpha*gamma
        T = (r-1)*avg(mp**2,mm**2)/p+(1-q)*gamma**2
        z, gamma0, K0 = c*c, gamma/c, Ksc/c
    else:
        assert r.denominator == 1
        z = v  # full regular domain 0<u<1, 0<v<1
        M, D = 1+u**P, 1-u**P
        R = int(r.numerator)
        N = sum(comb(R,j)*M**(R-j)*D**j*z**(j//2)
                for j in range(0,R+1,2))
        def ds(f):
            return f.diff(u)/s.diff(u)
        # g is a*N^(1/q) up to a constant; logarithmic differentiation.
        alpha = 1/a+ds(N)/(q*N)
        gamma0 = 2*N.diff(v)/(q*N)
        E = ds(alpha)+alpha**2
        K0 = ds(gamma0)+alpha*gamma0
        T = gamma0+2*z*gamma0.diff(v)+z*gamma0**2

    # Schur complement formulas, with C=c*C0, Ksc=c*K0.
    A = 1-s*alpha-z*gamma0
    B = alpha/s-z*gamma0/s**2
    C0 = gamma0/s
    L = (1-2*s*alpha)/(1-s**2)
    M0 = (A-B)*s/(1-s*s)-z*C0
    D = L*L-M0*M0
    J = z*C0**2*(1-z)/D
    b0 = A+gamma0-J*L
    f1 = B+gamma0/s**2-J*L
    b1 = A+(1-z)*(T-z*K0*K0/E)
    f0 = B+(1-z)/s**2*(T-z*(K0-gamma0/s)**2/E)
    W = -C0+(1-z)*T/s+J*M0-(1-z)*z*K0*(K0-gamma0/s)/(s*E)
    mid = b0*f1+b1*f0-W*W

    R, x, y = ring("x,y", QQ)
    def orthant(poly):
        """Clear positive denominators after u=x/(1+x).
        q=1: v=(u+y)/(1+y), else v=y/(1+y).
        Both are bijections from x,y>0 to the stated domain.
        """
        du,dv = poly.degrees()
        B = {}
        for (i,j),val in poly.items():
            if q==1:
                for k in range(j+1):
                    w=val*comb(j,k)
                    for l in range(dv-j+1):
                        key=(i+k,j-k+l)
                        B[key]=B.get(key,0)+w*comb(dv-j,l)
            else:
                for l in range(dv-j+1):
                    key=(i,j+l)
                    B[key]=B.get(key,0)+val*comb(dv-j,l)
        maxu=du+dv if q==1 else du
        out={}
        for (i,j),val in B.items():
            if val:
                for k in range(maxu-i+1):
                    key=(i+k,j)
                    out[key]=out.get(key,0)+val*comb(maxu-i,k)
        return R.from_dict({k:v for k,v in out.items() if v})

    checks = [
        ("A",A), ("B",B), ("L",L), ("D",D), ("E",E),
        ("b0",b0), ("b1",b1), ("f0",f0), ("f1",f1), ("mid",mid),
    ]
    for name, expr in checks:
        assert expr.numer and expr.denom, (p_text,q_text,name,"zero")
        den = orthant(expr.denom)
        assert den
        sign = -1 if all(a<0 for a in den.values()) else 1
        den *= sign
        assert all(a>0 for a in den.values()), (p_text,q_text,name,"den")
        num = sign*orthant(expr.numer)
        if name=="b1":
            i,j=CASES[(p_text,q_text)]
            num *= (1+x)**i*(1+y)**j
        assert num and all(a>0 for a in num.values()), (p_text,q_text,name,"num")
        print(p_text,q_text,name,"PASS",num.degrees(),len(num),
              den.degrees(),len(den),flush=True)
    print("ALL EXACT POSITIVITY CHECKS PASS",p_text,q_text,flush=True)

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--case",nargs=2,metavar=("P","Q"))
    args=parser.parse_args()
    for p,q in ([tuple(args.case)] if args.case else CASES):
        certify(p,q)
