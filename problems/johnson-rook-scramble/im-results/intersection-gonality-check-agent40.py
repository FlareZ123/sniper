#!/usr/bin/env python3
"""Finite arithmetic corroboration of the analytic ordinary/q intersection theorem.
No finite range is used as a substitute for the proof.
"""
from functools import lru_cache

@lru_cache(None)
def gauss(n,k,q):
    if n < 0 or k < 0 or k > n: return 0
    if k==0 or k==n: return 1
    return gauss(n-1,k-1,q)+q**k*gauss(n-1,k,q)

def parameters(n,k,t,q):
    G=lambda a,b:gauss(a,b,q)
    N,P,L,b=G(n,k),G(n,t),G(n-t,k-t),G(k,t)
    d=sum(G(k,i)*G(n-k,k-i)*q**((k-i)**2) for i in range(t,k))
    assert N*b==P*L
    return N,P,L,b,d

def check_parameters():
    ordinary=finite=0
    for q in (1,2,3,4,5,7,11,101):
        for k in range(2,15):
            for t in range(1,k//2+1):
                for n in range(2*k-t+1, 3*k+8):
                    N,P,L,b,d=parameters(n,k,t,q)
                    Q=q**t
                    if q==1 and k==2:
                        assert 2*(n-2)==d
                        continue
                    if q==1 and k==4 and t==2 and n in (7,8):
                        lam=2*d-N+2
                        assert lam>0
                        assert (L-b)*lam>=2*N
                        assert (d-L+2)*lam*b>=P*lam+2*N*b
                        assert lam*d>=4*N
                    elif (q,k,t,n)==(2,2,1,4):
                        assert Q*L==14 and N==35 and d==18
                        assert min(s*(d-s+1) for s in (3,4))>=N
                        assert L-2>b and (d-2+1)*b>(L-1)*b+P
                        assert Q*L*d>=4*N
                    else:
                        assert (L-b)*Q*b>=2*P, (q,n,k,t,'charge')
                        assert (d-L+2)*Q*b>=(Q+2)*P, (q,n,k,t,'fire')
                        assert Q*d*b>=4*P, (q,n,k,t,'star')
                    if q==1: ordinary+=1
                    else: finite+=1
    return ordinary,finite

def check_eigen_action():
    count=0
    for q in (1,2,3,5):
        for k in range(2,9):
            for t in range(1,k//2+1):
                for n in (2*k-t+1, 2*k+3):
                    G=lambda a,b:gauss(a,b,q)
                    N,P,L,b,d=parameters(n,k,t,q)
                    for i in range(1,t+1):
                        for r in range(i+1):
                            lhs=sum(G(r,a)*G(k-r,t-a)*q**((r-a)*(t-a))
                                    *G(n-t-i+a,k-t-i+a) for a in range(min(r,t)+1))
                            rhs=sum(q**(j*(k-t-i+j))*G(n-t-i,n-k-j)
                                    *G(k-j,t-j)*G(r,j) for j in range(i+1))
                            assert lhs==rhs,(q,n,k,t,i,r)
                            count+=1
                        eig=q**(i*(k-t))*G(k-i,t-i)*G(n-t-i,k-t)
                        if q==1: assert eig*k<=b*L*t
                        else: assert eig*(q**k-1)<=b*L*(q**t-1)
    return count

if __name__=='__main__':
    a,b=check_parameters()
    print(f'parameter inequalities: {a} ordinary and {b} finite-field cases')
    print(f'weighted incidence eigen-action identities: {check_eigen_action()} exact evaluations')
