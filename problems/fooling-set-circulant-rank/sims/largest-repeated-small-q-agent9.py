#!/usr/bin/env python3
"""Exact scalar regressions for largest repeated factor; not a rank census."""
from math import isqrt
from fractions import Fraction as Fq

def prime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))

checks=0
def check(x):
    global checks
    assert x
    checks+=1

for b in range(5,12):
    X=2**b
    for p in (p for p in range(3,isqrt(2*X)+1,2) if prime(p)):
        P=p*p
        while P<=X:
            P*=p
        if P>=2*X:
            continue
        F=P-P//p
        z=P-X
        check(z>=3)
        for q in (q for q in range(3,X,2) if q!=p and prime(q)):
            Q=q-1; h=X-Q; r=P-q; T=P+X*q-1
            check(r>=h+2)
            # H<X full Y sector: d=1 and h>=H+2.
            for c in range(1,b):
                H=2**c
                base=Q*(z-1)+1+H*(Q//2-1)
                check(base>0)
                if h<=H:
                    u=P//p
                    check(q*z-Fq(4*P,3)>0)
                    check(q*z-P+(h-1)*u+H*(Fq(Q,2)-u)+2>0)
                    check(q*z-2*P+h*u+H*((p-3)*u+Fq(Q,2))+2>0)
                    check(F*(X+Q-H)-X*Q+Q*(H//2-1)-P-X+1>0)
            D=p
            while D<P:
                U=P-D+1; L=(D-D//p-1)*Q
                if U>q:
                    check(L>=D-1)
                elif U==q:
                    check(L-D-X+2>=0)
                else:
                    check(2<=r<D-1 and 2*D<X)
                    check(2*L>=r+X*(D-1-r))
                    check(2*X-P+D-3+h*(X-D)>0)
                    for c in range(2,b+1):
                        H=2**c
                        for d0 in range(3):
                            for S in {H//2+1+(d0==2),H}:
                                if S>H:
                                    continue
                                for w in {D-D//p+1,D}:
                                    ell=w-(D-D//p)
                                    C=S-1-d0
                                    W=w+C; s=D+1-w; t=H+1-S
                                    A=(D-1)*(S-1)-H*(D//p)
                                    R0=Q*W+(X-H)*(P-D+s)+(P-D)*t+1
                                    gap=r*(X-S)+A+H*(ell-1)+1-h*(w-1)-d0*Q
                                    check(R0-T==gap and gap>=1)
                D*=p
            if q>=5:
                check(2*(q-2)*F>=X*Q)
                check(Q*F-P-X+1>0)
                rem=T-Q*(F+X//2)
                check(rem<=Fq((12-Q)*X,6)-1)
                if p>=5 or q>=7:
                    check(rem<(p-1)*X//2)
                else:
                    check(p==3 and q==5 and rem<3*X//2)
                    check(2*P-3*X//2-2>0)
                check((q-2)*F-Q*X//2>=0)
                check((q-2)*P-q*X//2>0)
            else:
                check(p>=5 and 4*X+2*F>T and X*F>T)
                check(T-2*F-X<2*X)

print(f"Passed {checks} exact scalar assertions.")
