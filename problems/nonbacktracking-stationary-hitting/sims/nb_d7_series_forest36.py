"""Exact arithmetic for d7-series-forest-agent36.md."""
from fractions import Fraction as F
from nb_d7_augmented_cubic36 import (rho,lam,beta,M,K0,K1,Dc,s0,B,CASES,rows)

def envelope(case):
    P,an,ns,_,_,weights=case
    rs=list(range(P,B)); ar=[]; h=F(0)
    for r,n in zip(rs,ns):
        c=F(14,15*r*(r+1))
        ar.append(c*(1-n*(2+(r-1)*n)/(1+(r-1)*n)**2))
        h+=c*n*n/(1+(r-1)*n)**2
    D=Dc+2*K1*an; Q0=beta+K1*an*an+h; Kbase=s0+h; C0=1-M
    R=rows(P); L=[F(0)]*(2+len(rs)); Bq=Bc=F(0)
    for name,num in weights.items():
        w=F(num,10**9); assert w>=0
        row,b,c=R[name]
        L=[a+w*x for a,x in zip(L,row)]; Bq+=w*b; Bc+=w*c
    Q=Q0+Bq+max(F(0),-D-L[0])/7+sum(max(F(0),a-b) for a,b in zip(ar,L[2:]))
    return Q,Kbase-L[1],C0+Bc

def check():
    t0=F(6,5)*(M-beta+(beta-F(5,6)*K0)/7)/7+K1*F(6,5)**3/343
    delta=t0-s0
    assert delta>0
    thresholds={3:[(391,391)],4:[(33,33)],5:[(18,93),(20,31)],
                6:[(12,144),(14,35)],7:[(8,116),(10,33)]}
    for case in CASES:
        P=case[0]; Q,K,C=envelope(case)
        u=F(11,15)+2*(K+delta)
        H=max(C-1+u,C-1+2*u-M-F(2*(P-2),3*P),C-1+2*u-1+F(2,15))
        assert H>=0 and K<lam
        for m,q in thresholds[P]:
            assert m>=8 and q>=m
            slope=Q+H/m; const=C-H
            assert slope<rho
            assert slope*q+K+const<rho*q-lam,(P,m,q)
            print('P,m,q:',P,m,q,'exact slope',slope,'class charge',H)
    print('PASS: all series-class all-order certificates')

if __name__=='__main__': check()
