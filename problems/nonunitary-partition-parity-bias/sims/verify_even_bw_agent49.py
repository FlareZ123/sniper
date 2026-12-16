#!/usr/bin/env python3
"""Exact finite check for the even-weight BW parity conjecture, arXiv:2611.38934.
Only standard Python, arbitrary precision integer arithmetic.
"""

def parameters():
    E=[]
    for t in range(2,15):
        for l in range(2,t+1):
            if (t-l)%2: continue
            r=(t-l)//2
            f=l*(l+1)//2+2*r*l+r
            cost=5*l if r==0 else 2*t+3*l
            if f<cost:E.append((t,l,r,f))
    # All other types are covered analytically by f-cost=l(l-9)/2+r(2l-3).
    return E

def threshold():
    E=parameters()
    assert len(E)==17
    N=0
    for e,(t,l,r,f) in enumerate(E):
        M=50+3*e
        C=lambda i:15+(M-f+i-1)//i
        assert t<15 and M>f
        N=max(N,f+sum(i*(C(i)-1) for i in range(1,t+1))+1)
    return N

def counts(N):
    # P_t[j]=# partitions of j with parts at most t.
    P=[1]+[0]*N
    B=[1]+[0]*N
    for t in range(1,N+1):
        for j in range(t,N+1):P[j]+=P[j-t]
        # t=number of parts in original partition, l=number of even parts.
        for l in range(t%2,t+1,2):
            r=(t-l)//2
            f=3*r if l==0 else l*(l+1)//2+2*r*l+r
            if f>N:continue
            for j in range(f,N+1):B[j]+=P[j-f]
    return P,B

def direct(N):
    # Independent DP by maximal lower even part, in original weight units.
    B=[0]*(2*N+1)
    D=[1]+[0]*(2*N)
    for a in range(N+1):
        if a==0:
            F=D.copy()
            low=3
        else:
            F=[0]*(2*N+1)
            for j in range(2*a,2*N+1):F[j]=D[j-2*a]
            for j in range(2*N,2*a-1,-1):D[j]+=D[j-2*a]
            low=2*a+1
        for k in range(low,2*N+1,2):
            for j in range(k,2*N+1):F[j]+=F[j-k]
        for j in range(2*N+1):B[j]+=F[j]
    return B[::2]

if __name__=='__main__':
    N=threshold()
    assert N==2457
    P,B=counts(N-1)
    assert B[:81]==direct(80)
    assert all(B[m]<=P[m] for m in range(4,N))
    print('exceptional types:', len(parameters()))
    print('all-order injection threshold:',N)
    print('independent DP overlap: m=0..80 PASS')
    print('exact residual: m=4..%d PASS (%d cases)'%(N-1,N-4))
    print('m=0..10:', [(m,P[m],B[m]) for m in range(11)])
    print('last gap:', P[-1]-B[-1])
