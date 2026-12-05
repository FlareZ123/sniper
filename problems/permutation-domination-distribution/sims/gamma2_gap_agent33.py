"""Exact gap-compressed domination-two enumeration. No third-party dependencies.

Usage: python gamma2_gap_agent33.py [max_order=100] [brute_order=8] [joint_order=18]
"""
from collections import defaultdict, Counter
from itertools import permutations
from math import factorial
import sys

BT, TT = 0, 1

def add(tab, key, weight, mult=1):
    assert mult >= 0
    if weight and mult:
        tab[key] += weight*mult


def initial():
    return {(BT,1,1):1}, {(BT,1,2):1}, {}


def step(j, B, T, D):
    """B/T keys (mode,gap,marker); D keys (mode,b,t)."""
    NB, NT, ND = defaultdict(int), defaultdict(int), defaultdict(int)
    for (m,g,b), w in B.items():
        assert 1 <= g <= j-1
        if m == BT:
            assert 1 <= b <= j-g
            add(NB,(TT,g,b+1),w)
            add(NB,(BT,g,b+1),w,b-1)
            add(NB,(BT,g,b),w,j+1-b-g)
            add(ND,(BT,b,0),w,g)
        elif b:
            assert 2 <= b <= j-g
            add(NB,(BT,g,b+1),w)
            add(NB,(TT,g,b+1),w,b-1)
            add(NB,(TT,g,0),w,j-b-g)
        else:
            assert g <= j-2
            add(NB,(BT,g,1),w)
            add(NB,(TT,g,2),w)
            add(NB,(TT,g,0),w,j-2-g)
    for (m,g,t), w in T.items():
        if m == BT:
            if t:
                assert g+1 <= t <= j
                add(NT,(TT,g,t+1),w)
                add(NT,(BT,g,0),w,t-1-g)
                add(NT,(BT,g,t),w,j+1-t)
            else:
                add(NT,(TT,g,0),w)
                add(NT,(BT,g,j+1),w)
                add(NT,(BT,g,0),w,j-1-g)
        else:
            add(NT,(BT,g,0),w)
            if t:
                assert g+2 <= t <= j
                add(NT,(TT,g,t+1),w,t-1-g)
                add(NT,(TT,g,t),w,j-t)
                add(ND,(TT,0,t+1),w,g)
            else:
                assert g <= j-2
                add(NT,(TT,g,0),w,j-1-g)
                add(ND,(TT,0,0),w,g)
    def birth(b,t,g,w):
        assert b and t and g
        # All cross births preserve their current mode.
        add(NB,(m,g,b),w)
        add(NT,(m,g,t),w)
    for (m,b,t), w in D.items():
        if m == BT:
            assert b and not t
            add(ND,(TT,b+1,0),w)
            add(ND,(BT,b+1,0),w,b-1)
            add(ND,(BT,b,0),w,j-b)
            birth(b,j+1,j+1-b,w)
        elif b:
            assert b>=2 and not t
            add(ND,(BT,b+1,0),w)
            add(ND,(TT,b+1,0),w,b-1)
            add(ND,(TT,0,0),w,j-b)
        elif t:
            assert t>=3
            add(ND,(BT,1,0),w)
            birth(2,t+1,t-1,w)
            add(ND,(TT,0,t+1),w,t-2)
            add(ND,(TT,0,t),w,j-t)
        else:
            add(ND,(BT,1,0),w)
            add(ND,(TT,2,0),w)
            add(ND,(TT,0,0),w,j-2)
    # The two marginals agree on total live counts by mode and gap.
    bm,tm = Counter(),Counter()
    for (m,g,b), w in NB.items(): bm[m,g] += w
    for (m,g,t), w in NT.items(): tm[m,g] += w
    assert bm==tm
    return dict(NB),dict(NT),dict(ND)


def joint_step(j,J):
    """Independent literal four-marker insertion, with one transition per slot."""
    N=defaultdict(int)
    for (m,b,t,L,R),w in J.items():
        for k in range(1,j+2):
            if m==TT and k==j+1: continue
            def s(x): return x+(x>=k) if x else 0
            lp,rp = (0,0) if L<k<=R else (s(L),s(R))
            if m==BT:
                bp=s(b)
                if k==1:
                    mp=TT;tp=s(t)
                elif k==j+1:
                    mp=BT;tp=s(t) or k
                    if not lp: lp,rp=bp,k
                    else: lp,rp=max(lp,bp),min(rp,k)
                else:
                    mp=BT;tp=s(t) if 0<t<k else 0
            else:
                bp=s(b) if b>=k else 0
                if k in (1,2) and not bp: bp=k
                if k==1:
                    mp=BT;tp=0
                else:
                    mp=TT;tp=s(t)
                    if k==2 and t:
                        if not lp: lp,rp=k,tp
                        else: lp,rp=max(lp,k),min(rp,tp)
            assert lp<rp or lp==rp==0
            N[mp,bp,tp,lp,rp]+=w
    return dict(N)


def project(J):
    B,T,D=defaultdict(int),defaultdict(int),defaultdict(int)
    for (m,b,t,L,R),w in J.items():
        if L:
            B[m,R-L,b]+=w;T[m,R-L,t]+=w
        else: D[m,b,t]+=w
    return dict(B),dict(T),dict(D)


def brute(n):
    H=P=A=0
    for pi in permutations(range(n)):
        pos=[0]*n
        for i,v in enumerate(pi):pos[v]=i
        nbr=[1<<i for i in range(n)]
        for i in range(n):
            for k in range(i+1,n):
                if pos[i]>pos[k]:nbr[i]|=1<<k;nbr[k]|=1<<i
        allv=(1<<n)-1
        has_pair=has_edge=False
        for i in range(n):
            for k in range(i+1,n):
                if nbr[i]|nbr[k]==allv:
                    has_pair=True
                    has_edge|=bool(nbr[i] & (1<<k))
        H+=not has_edge;P+=not has_pair;A+=allv not in nbr
    return H,P,A-P


def run(N=100,bruteN=8,jointN=18):
    B,T,D=initial()
    J={(BT,1,2,1,2):1}
    H0=H1=1
    A=[1,0]
    for n in range(2,N+1):
        A.append(factorial(n)-sum(A[w-1]*factorial(n-w) for w in range(1,n+1)))
        if n>2:
            B,T,D=step(n-1,B,T,D)
            if n<=jointN:J=joint_step(n-1,J)
        if n<=jointN:assert (B,T,D)==project(J),n
        H=sum(B.values())+sum(D.values())
        P=sum(w for (m,b,t),w in D.items() if not t)
        G=A[n]-P
        if n>2: assert H==(2*n-4)*H1-((n-1)**2-3*(n-1)+1)*H0
        H0,H1=H1,H
        if n<=bruteN: assert (H,P,G)==brute(n), (n,H,P,G)
        if n<=10 or n%10==0 or n==N:
            print(n,'H',H,'P',P,'g2',G,'keys',len(B),len(T),len(D),flush=True)
    print(f'PASS: exact projection through {min(N,jointN)}; literal graph through {min(N,bruteN)}; H recurrence and live marginals through {N}.')

if __name__=='__main__':
    run(*map(int,sys.argv[1:]))
