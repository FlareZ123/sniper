#!/usr/bin/env python3
"""Exact witnesses for all noncancelling single-block extensions of V."""
from functools import lru_cache
from collections import defaultdict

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

def coeff(U,L,n):
    @lru_cache(None)
    def b(n):
        if n==0: return 1
        if n<0: return 0
        return sum(a*b((n-j)//L) for j,a in U.items()
                   if j<=n and (n-j)%L==0)
    return b(n)

def word(ds,L):
    return sum(d*L**j for j,d in enumerate(ds))

def small_digit_witness(L,h,k,J):
    # Section 5: exact radix-digit construction.
    K=k+1 if (k+1)%L==0 else k-2 if (k-2)%L==0 else None
    n=k+1
    if K is not None:
        z=K
        j=0
        occupied=None
        ok=True
        while z:
            z,d=divmod(z,L)
            if d not in J: ok=False
            if d and occupied is None: occupied=(j,d)
            j+=1
        if ok:
            assert occupied is not None
            j,d=occupied
            assert 1<=j<=h-2
            n+=((4-d) if J==(0,1,2,3) else max(J))*L**j
    assert n<min(L**(h-1),L*k-1)
    return n

def zero_residue_word(L,h,r,k):
    M=sum(L**j for j in range(1,h-1))
    if r==1 and k%L in (1,2):
        return [0]*h,0,(0,3)
    if r==L-1 and k%L in (L-1,0):
        return [0]+[1]*(h-1),0,(0,3)
    if r==1:
        return [0]+[2]*(h-2)+[L-1],M-1,(0,1)
    if r==L-1:
        return [0,L-1]+[L-2]*(h-3)+[1],M,(0,1)
    d=next(i for i in (r,r+1) if i not in (k%L,(k+r)%L))
    return [0,d]+[r]*(h-3)+[0],M,(0,1)

def distant_witness(L,h,r,t):
    E=L**h
    q=E//L
    a=t%L
    assert 2*L<=t<=E-2*L
    if t==2*L: return E*(q+3)
    if h==2: return L*(t+L+(t==2*L+1))
    if a==0:
        k=t//L
        ds,M,J=zero_residue_word(L,h,r,k)
        n=small_digit_witness(L,h,k,J)
        return word(ds,L)+E*(M+n)
    if a==L-1:
        k=(t+1)//L
        ds=[0]+[1]*(h-2)+[0]
        J=(0,1,2,3) if r==1 else (0,3)
        return word(ds,L)+E*small_digit_witness(L,h,k,J)
    if r==L-1 and a==1:
        ds=[0,L-1]+[L-2]*(h-3)+[2]
        M=sum(L**j for j in range(1,h-1))
        return word(ds,L)+E*(M+t//L+1)
    if r==L-1 and a==L-2:
        ds=[0,0]+[1]*(h-3)+[L-2]
        return word(ds,L)+E*(t//L+1)
    return q*(t+L+(a==(1 if r<L-1 else 2)))

def appended_witness(L,h,r,s):
    E=L**h
    q=E//L
    t=2*E+L+s
    U=add(V(L,h,r),t)
    if s>E//(L-1): return rev(U),E+s
    if s%L:
        U=rev(U)
        n=E+s if coeff(U,L,E+s)<0 else E+s+L
        return U,n
    if h==2:
        assert s==L
        d=1 if r==L-2 else 0
        return U,L*d+E*(2*L+3)
    k=t//L
    ds,M,J=zero_residue_word(L,h,r,k)
    return U,word(ds,L)+E*(M+k+1)

def mask(U,L):
    p=defaultdict(int)
    for i,a in U.items():
        for j in range(L): p[i+j]+=a
    return {i:a for i,a in p.items() if a}

def local_poly(L,h,r,t):
    E=L**h
    P=defaultdict(int)
    for i in (E-L+r,E+r,E+L+r,t):
        for j,a in ((0,1),(L,-1),(2*L,1)):
            for u in (0,1):
                P[i+j+u]+=a
    return dict(P)

def check():
    nd=na=nl=ny=0
    for L in range(7,11):
        for h in range(2,5):
            E=L**h
            for r in range(1,L):
                for t in range(2*L,E-2*L+1):
                    U=add(V(L,h,r),t)
                    n=distant_witness(L,h,r,t)
                    assert coeff(U,L,n)==-1,(L,h,r,t,n)
                    nd+=1
                for s in list(range(L,E//(L-1)+1))+[E//(L-1)+1,E,2*E]:
                    U,n=appended_witness(L,h,r,s)
                    assert coeff(U,L,n)==-1,(L,h,r,s,n)
                    na+=1
                good={E-2*L+r,E+r,E+2*L+r}
                local=list(range(E-2*L+1,E-2*L+r+1))
                local+=list(range(E+1,E+L))
                local+=list(range(E+2*L+r,E+3*L))
                # Right local geometry actually permits all starts >=E+2L+r;
                # the central window ends at E+3L-1.
                for t in local:
                    U=add(V(L,h,r),t)
                    P=local_poly(L,h,r,t)
                    bad=[j for j,a in P.items() if a<0]
                    if t in good:
                        assert not bad
                        p=mask(U,L)
                        assert len(p)==6*L and set(p.values())=={1} and p[0]==1
                        # Direct f_L T' positivity (all-index induction premise).
                        T=defaultdict(int)
                        for i in (E-L+r,E+r,E+L+r,t):
                            for j,a in ((0,1),(L,-1),(2*L,1)): T[i+j]+=a
                        assert min(T.values())>=0
                        ny+=1
                    else:
                        assert bad
                        n=E//L*bad[0]
                        assert coeff(U,L,n)==P[bad[0]]<0,(L,h,r,t,n)
                        nl+=1
    # Longer delays: selected boundary/near-power starts and all r.
    for L in (7,9,13):
        for h in (5,6,7):
            E=L**h
            for r in range(1,L):
                ts={2*L,2*L+1,3*L-1,3*L,L*L-L,L*L-1,L*L,
                    E//L-1,E//L,E//L+1,E-3*L,E-2*L}
                for t in ts:
                    if 2*L<=t<=E-2*L:
                        assert coeff(add(V(L,h,r),t),L,distant_witness(L,h,r,t))==-1
                        nd+=1
                for s in {L,L+1,L**2-L,L**2,E//(L-1),E//(L-1)+1}:
                    U,n=appended_witness(L,h,r,s)
                    assert coeff(U,L,n)==-1
                    na+=1
    print("PASS",nd,"distant witnesses;",na,"append witnesses;",nl,
          "local rejection witnesses;",ny,"local acceptance identities")

if __name__=="__main__": check()
