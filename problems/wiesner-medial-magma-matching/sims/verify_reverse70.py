"""Exact scalar certificate for A70 rare-witness reverse transfer (>139/20).
Uses the already checked A19 and A63 data; Python standard library only.
"""
from fractions import Fraction as F
from verify_global19 import validate, phi_dual, ROWS
from verify_mixed_cdf63 import ROWS as COLLAPSE_ROWS, base, deriv, j_numer

D = F(139, 20)
DMIN = F(137, 20)
C = F(847, 200)
X = F(2637, 1000)

def lower_charge(P0, t, u):
    A0 = (D-P0)**2/D
    s0 = min(F(1), (1-u)**2/A0)
    T0 = 1-X*(1-s0)
    return (C*t+4*(1-u)**2*max(F(0),T0-u))/D

def nonpositive_branch():
    assert DMIN > F(1,4) and X*X > D
    a,b=F(10285,5000),F(10385,5000)
    assert a*a < C and 0 < D-b*b and (D-b*b)**2 < D
    assert b*b < D
    # D-sqrt(D) increases for D>=DMIN. Thus C<P<=D-sqrt(D)
    # places y=sqrt(P) in the checked interval.
    gaps=[]
    for k in range(10285,10385):
        a,b=F(k,5000),F(k+1,5000)
        P0=max(C,a*a)
        L=min(lower_charge(P0,F(i,2000),F(i+1,2000)) for i in range(2000))
        gap=L*L*DMIN/(b*b)+2/b+phi_dual(b)-1
        assert gap>0,(k,gap)
        gaps.append(gap)
    margin=min(gaps)
    assert margin==F(17862142688456395807,13636369815552000000000)
    assert margin>F(13,10000)
    return margin

def positive_branch():
    # A63's unchanged exact scalar collapse-style certificate.
    gaps=[]
    for k in range(104):
        x=F(1601+2*k,800)
        gap=base(x)-abs(deriv(x))/800+max(F(0),F(j_numer(k),1536*10**9*768))-1
        assert gap>0,(k,gap)
        gaps.append(gap)
    assert base(F(226,100))>1 and deriv(F(226,100))>0
    return min(gaps)

if __name__=='__main__':
    assert ROWS==COLLAPSE_ROWS
    count=validate()
    print('PASS',count,'coverage profiles; 200000 nonpositive boxes, margin',nonpositive_branch())
    print('PASS 104 positive intervals, margin',positive_branch())
