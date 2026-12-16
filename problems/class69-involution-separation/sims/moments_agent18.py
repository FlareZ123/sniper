"""Exact first moments and P parity via interval counts (not permutation search)."""
from functools import cache
from math import comb,factorial,exp,sqrt,erfc,pi
import sys

def telephone(n):
    T=[1]*(n+1)
    for i in range(2,n+1):T[i]=T[i-1]+(i-1)*T[i-2]
    return T

def marked(n):
    T=telephone(n)
    fac=[factorial(i) for i in range(n+1)]
    def fall(x,k):return fac[x]//fac[x-k] if 0<=k<=x else 0
    @cache
    def no_cross(p,q,h):
        return sum((-1)**k*comb(p,k)*comb(h,k)*fac[k]*T[p+q+h-2*k] for k in range(min(p,h)+1))
    # P fixed record and fixed second point.
    PF=0
    for l in range(max(0,(n-2)//2+1)):
        m=n-2-2*l
        if m<0:continue
        for k in range(l+1):
            e=n-l-k-2
            PF+=fall(l,k)*fall(e,l-k)*T[m]
    # P nonfixed record, fixed second point.
    PS=0
    for l in range(max(0,(n-3)//2+1)):
        for b in range(n-3-2*l+1):
            h=n-3-2*l-b
            for d in range(l+1):
                e=h+l-d
                PS+=fall(l,d)*fall(e,l-d)*T[b]*T[h]
    # P and Q crossing arcs.
    PC=QC=0
    N=n-4
    if N>=0:
        for l in range(N+1):
            for p in range(N-l+1):
                for q in range(N-l-p+1):
                    for d in range(N-l-p-q+1):
                        e=N-l-p-q-d
                        if d>l:continue
                        if e>=l-d:
                            PC+=fall(l,d)*fall(e,l-d)*no_cross(p,q,e-l+d)
                        if e>=p:
                            QC+=fall(l,d)*fall(e,p)*no_cross(l-d,q,e-p)
    QT=sum(T[i]*T[n-i] for i in range(1,n))
    return PF,PS,PC,QT,QC

def main():
    from distribution_compressed_agent18 import p_distribution_fast,q_distribution_fast
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 30
    check=int(sys.argv[2]) if len(sys.argv)>2 else 16
    T=telephone(lim)
    for n in range(lim+1):
        PF,PS,PC,QT,QC=marked(n)
        p=PF+2*(PS+PC);q=QT+QC
        if n<=check:
            P=p_distribution_fast(n);Q=q_distribution_fast(n)
            assert p==sum(i*c for i,c in enumerate(P)),(n,p,P,PF,PS,PC)
            assert q==sum(i*c for i,c in enumerate(Q)),(n,q,Q,QT,QC)
            assert PF==sum(P[1::2]),(n,PF,P)
        print(n, PF,PS,PC,QT,QC,'sqrt(n) rates',*(round(sqrt(n)*x/T[n],8) for x in (PF,2*PS,2*PC,QT,QC)),flush=True)
    print('c=',exp(.5)*sqrt(pi/2)*erfc(1/sqrt(2)))
if __name__=='__main__':main()
