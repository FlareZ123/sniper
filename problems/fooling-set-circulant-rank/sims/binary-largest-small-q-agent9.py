#!/usr/bin/env python3
"""Exact scalar regressions for the binary-largest theorem (not Fourier proof)."""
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
    for p in (p for p in range(3,isqrt(X)+1,2) if prime(p)):
        P=p*p
        while P<=X//2:
            P*=p
        if P>=X:
            continue
        F=P-P//p; delta=X-P
        check(delta>=3)
        for q in (q for q in range(3,P,2) if q!=p and prime(q)):
            Q=q-1; r=P-q; h=X-Q; T=X+P*q-1
            check(h==delta+r+1 and h>=6)
            D=p
            while D<P:
                U=P-D+1; L=(D-D//p-1)*Q
                if U>q:
                    check(U+X*q-1+L>=T)
                elif U==q:
                    check(L-D-X+2+delta*Q>0)
                else:
                    check(2<=r<D-1 and 3*D<=P)
                    check(2*L>=T-(X*U+q-1))
                    check(-P+delta*(Q-D+1)+r*(X-D)>0)
                    for c in range(2,b+1):
                        H=2**c
                        for d0 in range(3):
                            for S in {H//2+1+(d0==2),H}:
                                if S>H:
                                    continue
                                for w in {D-D//p+1,D}:
                                    ell=w-(D-D//p)
                                    C=S-1-d0; W=w+C; s=D+1-w; t=H+1-S
                                    A=(D-1)*(S-1)-H*(D//p)
                                    R0=Q*W+(X-H)*(P-D+s)+(P-D)*t+1
                                    gap=r*(X-S)+A+H*(ell-1)+1-h*(w-1)+(delta-d0)*Q
                                    check(R0-T==gap and gap>=1)
                D*=p
            for c in range(2,b):
                H=2**c
                base=Q*(H//2-1)-H+1
                if h>=H+2:
                    check(base>=1 if q>=5 else base==-1)
                if h<=H:
                    u=P//p
                    check(q>=5)
                    check(-X+(h-1)*u+H*(Fq(Q,2)-u)+2>0)
                    check(-X-P+h*u+H*((p-3)*u+Fq(Q,2))+2>0)
                    check(F*(X+Q-H)+Q*(H//2-1)-T>0)
            if q>=5:
                check(2*(q-2)*F>=P*Q)
                check(Q*(F+X)>T)
                rem=T-Q*(F+X//2)
                check(rem<Fq((12-Q)*X,6)-1)
                if p>=5 or q>=7:
                    check(rem<(p-1)*X//2)
                else:
                    check(p==3 and q==5 and rem<3*X//2)
                    check(5*X//2-2*P-2>0)
                check(Q*X//2-P-(q-2)*P//p>0)
                check((q-2)*X//2-P>0)
            else:
                check(4*X>T and T-X-2*F<2*X)
                check(2*X+2*P-2>T)
                check(T-X-2*P-F<P//p)
                check(2*(X//4-1)>Fq(X,5) and X//4>Fq(X,5))
print(f"Passed {checks} exact scalar assertions.")
