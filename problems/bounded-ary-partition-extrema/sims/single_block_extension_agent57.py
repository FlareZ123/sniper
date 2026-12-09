#!/usr/bin/env python3
"""Exact independent recurrence and generator checks; no prefix acceptance."""
from collections import defaultdict
from functools import lru_cache

def W(L):
    e=L*L
    return {0:1,L:1,e:-1,e-1:1,e+L-1:1,2*e:1,2*e+L:1}
def V(L,h,r):
    E=L**h
    return {0:1,L:1,E:-1,E+L:-1,2*E:1,2*E+L:1,
            E-L+r:1,E+r:1,E+L+r:1}
def add(U,t):
    R=U.copy()
    R[t]=R.get(t,0)+1
    return {i:v for i,v in R.items() if v}
def rev(U):
    D=max(U)
    return {D-i:v for i,v in U.items()}
def mask(U,L):
    p=defaultdict(int)
    for i,a in U.items():
        for j in range(L): p[i+j]+=a
    return {i:v for i,v in p.items() if v}
def coeff(U,L,n):
    @lru_cache(None)
    def b(n):
        if n==0: return 1
        if n<0: return 0
        return sum(a*b((n-j)//L) for j,a in U.items()
                   if j<=n and (n-j)%L==0)
    return b(n)
def sections(U,R,L):
    out=[defaultdict(int) for _ in range(L)]
    for i,a in U.items():
        for j,b in R.items():
            q,r=divmod(i+j,L)
            out[r][q]+=a*b
    return [{i:v for i,v in R.items() if v} for R in out]
def cone_member(R,S):
    # S has exactly one -1. Subtract the required shifted S at each
    # negative coefficient, then require a nonnegative remainder.
    R=R.copy()
    j=next(i for i,v in S.items() if v==-1)
    for k in sorted(list(R)):
        if R.get(k,0)<0:
            if k<j: return False
            m=-R[k]
            for i,a in S.items(): R[k-j+i]=R.get(k-j+i,0)-m*a
    return all(v>=0 for v in R.values())
def witnessW(L,t):
    q,r=divmod(t,L)
    if r==1 and q in [2,L+2,2*L+2]:
        d,m={2:(2,3*L+1),L+2:(4,L+3),2*L+2:(2,L+2)}[q]
        return L+L*L*d+L**3*m
    if r==L-1 and q==2*L-2:
        return L*r+L**2*(3*L-1)
    return L*r+L**2*(q+1)
def check():
    nw=nc=nm=nd=0
    for L in range(7,51):
        e=L*L;D=2*e+L
        w=W(L); wr=rev(w)
        acc={2*L,e-L-1,e+2*L-1,e+2*L,2*e-L,2*e+2*L}
        ts=list(range(2*L,e-L))+list(range(e+2*L-1,2*e-L+1))+list(range(2*e+2*L,2*e+2*L+3))
        S=sections(w,{0:1},L)[0]; Sr=sections(wr,{0:1},L)[0]
        accepted=[]
        for t in ts:
            U=add(w,t)
            p=mask(U,L)
            assert len(p)==6*L and set(p.values())=={1} and p[0]==1
            if t not in acc:
                assert coeff(U,L,witnessW(L,t))==-1,(L,t)
                nw+=1
                continue
            assert all(cone_member(R,S) for R in sections(U,{0:1},L)+sections(U,S,L))
            nc+=1
            accepted.append(U)
            if t<D:
                accepted.append(rev(U))
        U=add(wr,2*e+2*L)
        assert all(cone_member(R,Sr) for R in sections(U,{0:1},L)+sections(U,Sr,L))
        nc+=1
        accepted.append(U)
        accepted+= [rev(add(w,2*e+2*L)),rev(U)]
        keys={tuple(sorted(u.items())) for u in accepted}
        assert len(keys)==14
        assert sum(max(u)==D for u in accepted)==10
        assert all(len(mask(u,L))==6*L and set(mask(u,L).values())=={1} for u in accepted)
        nm+=len(keys)
        assert coeff(add(wr,2*e+2*L+1),L,2*L+L**2*(3*L+3))==-1
        nw+=1
        for h in range(2,13):
            E=L**h;q=E//L
            for r in range(1,L):
                U=add(V(L,h,r),E)
                if h==2 and r==1:
                    assert U==add(wr,e-L+1)
                else:
                    n=E*((E-1)//(L-1)) if h>=3 and r==L-1 else L*(1+q+q*q)
                    target=2-h if h>=3 and r==L-1 else -1
                    assert coeff(U,L,n)==target,(L,h,r)
                    nd+=1
                # Cancellation of the other endpoint is exactly reflection.
                assert rev(U)==add(V(L,h,L-r),E+L)
    print("PASS",nw,"W/W* negative witnesses;",nc,"accepted cone pairs;",nm,
          "literal distinct masks;",nd,"arbitrary-delay cancellation witnesses")
if __name__=="__main__": check()
