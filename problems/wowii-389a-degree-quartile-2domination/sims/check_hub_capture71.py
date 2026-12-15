#!/usr/bin/env python3
"""Exact rational replay of the forced-hub/cut certificate (Agent71).
No graph search or floating-point decisions are used. Fixtures illustrate the
unbounded construction; the manuscript proves the general graph theorem.
"""
from fractions import Fraction as Q
from itertools import product
import random

P = Q(6,25)
T = 1-P
LAM = 4*P*P*T**4
BASE = 24*P+sum(T**d*(T+d*P) for d in range(7,31))
BUDGET = Q(3237,2500)


def f(d):
    return T**d*(T+d*P)


def valid_graph(g):
    assert all(v not in nbr for v,nbr in enumerate(g))
    assert all(v in g[w] for v,nbr in enumerate(g) for w in nbr)


def e(g,A,B):
    assert not A&B
    return sum(len(g[v]&B) for v in A)


def two_dom(g,D):
    return all(v in D or len(nbr&D)>=2 for v,nbr in enumerate(g))


def exact_expected(g,L,S,B):
    """Independent Bernoulli high experiment with deterministic S union B."""
    V=set(range(len(g))); H=V-L; C=L-B; W=H-S; D0=S|B
    assert S<=H and B<=L
    assert all(len(g[v]&D0)>=2 for v in C)
    cost=Q(len(D0))+P*len(W)
    for v in W:
        h=len(g[v]&W); s=len(g[v]&D0); c=len(g[v]&C)
        assert h+s+c==len(g[v])
        if s==0: cost+=f(h)
        elif s==1: cost+=T**(h+1)
    base=P*len(H)+sum(f(len(g[v])) for v in H)
    signed=base+T*len(S)+len(B)-sum(f(len(g[v])) for v in S)
    signed+=sum(f(len(g[v])-len(g[v]&C))-f(len(g[v])) for v in W)
    coarse=base+T*len(S)+len(B)+LAM*e(g,C,W)
    assert cost<=signed<=coarse
    return cost,signed,coarse


def weighted_residual_cut(g,L,S):
    """Deterministic local maximum cut, then choose its cheaper orientation."""
    V=set(range(len(g))); H=V-L; W=H-S
    s={v:len(g[v]&S) for v in L}
    K={v for v in L if s[v]>=2}
    R=L-K
    F={v for v in R if len(g[v]&R)+2*s[v]<3}
    U=R-F; rem=set(U); B=set(F)
    while rem:
        v=min(rem); C={v}; stack=[v]; rem.remove(v)
        while stack:
            x=stack.pop()
            for y in g[x]&rem:
                rem.remove(y); C.add(y); stack.append(y)
        A=set(); Z=set(C)
        while True:
            flips=[v for v in C if 2*len(g[v]&(Z if v in A else A))<len(g[v]&C)]
            if not flips: break
            x=min(flips)
            if x in A: A.remove(x); Z.add(x)
            else: Z.remove(x); A.add(x)
        ca=len(A)+LAM*e(g,Z,W)
        cz=len(Z)+LAM*e(g,A,W)
        B |= A if ca<=cz else Z
    assert all(len(g[v]&(S|B))>=2 for v in L-B)
    price=len(B)+LAM*e(g,L-B,W)
    cap=Q(len(R)+len(F),2)+LAM*(e(g,K,W)+Q(e(g,U,W),2))
    assert price<=cap
    return B,cap


def literal_expected(g,L,S,B):
    """Enumerate all high sample sets, check domination, and sum exact weights."""
    W=sorted(set(range(len(g)))-L-S); D0=S|B
    ans=Q(0)
    for bits in product((0,1),repeat=len(W)):
        R={v for v,b in zip(W,bits) if b}; A=D0|R
        D=A|{v for v in W if v not in A and len(g[v]&A)<2}
        assert two_dom(g,D)
        ans+=P**len(R)*T**(len(W)-len(R))*len(D)
    return ans


def add(g,v,w):
    assert v!=w and w not in g[v]
    g[v].add(w); g[w].add(v)


def delete(g,v,w):
    g[v].remove(w); g[w].remove(v)


def swap(g,v,w,x,y):
    delete(g,v,w); delete(g,x,y); add(g,v,y); add(g,w,x)


def circulant(g,vs,d):
    n=len(vs); assert n%2==0 and 0<=d<n
    for step in range(1,d//2+1):
        for i in range(n): add(g,vs[i],vs[(i+step)%n])
    if d%2:
        for i in range(n//2): add(g,vs[i],vs[i+n//2])


def family(m,half=False):
    """Connected saturated q=9 graphs for every even m>=64.
    L is independent; high hub size m (outside exposure 4m) or m/2 (10m).
    Add 2m long high-high cross edges without changing the certificate.
    """
    assert m>=64 and m%2==0
    g=[set() for _ in range(28*m)]
    C={d:list(range((d-3)*m,(d-2)*m)) for d in range(3,31)}
    L=set().union(*(set(C[d]) for d in range(3,7)))
    S=set(C[30][:m//2] if half else C[30]); ss=sorted(S)
    ext={d:0 for d in range(7,31)}; group=7
    for d in range(3,7):
        for i,v in enumerate(C[d]):
            for j in range(2 if half else d-1): add(g,v,ss[(i+j)%len(ss)])
        if half:
            for _ in range(d-2):
                for i,v in enumerate(C[d]): add(g,v,C[group][i])
                ext[group]=1; group+=1
        else:
            for i,v in enumerate(C[d]): add(g,v,C[d+4][i])
            ext[d+4]=1
    for d in range(7,30): circulant(g,C[d],d-ext[d])
    if half:
        a=C[30][:m//2]; b=C[30][m//2:]
        circulant(g,a,14); circulant(g,b,30)
        swap(g,a[4],a[6],b[4],b[6])
    else:
        circulant(g,C[30],16)
    # Long mixing between two high classes, preserving the base step-one cycles.
    for i in range(m):
        j=(i+3)%m
        swap(g,C[11][i],C[11][j],C[29][i],C[29][j])
    for d in range(7,30):
        swap(g,C[d][4],C[d][6],C[d+1][0],C[d+1][2])
    valid_graph(g)
    assert all(len(g[v])==d for d in C for v in C[d])
    assert all(not g[v]&L for v in L)
    assert len(S)==(m//2 if half else m)
    assert all(len(g[v]&S)>=2 for v in L)
    assert e(g,L,set(range(len(g)))-L-S)==(10*m if half else 4*m)
    seen={0}; stack=[0]
    while stack:
        v=stack.pop()
        for w in g[v]-seen: seen.add(w); stack.append(w)
    assert len(seen)==len(g)
    assert e(g,set(C[11]),set(C[29]))==2*m
    return g,L,S


def main():
    assert LAM==Q(18766224,244140625)
    assert BASE<Q(19263,2500)
    assert BASE+T*Q(17,10)<9
    assert BASE+T/2+10*LAM<9
    assert BASE+T+6*LAM<9
    assert T/2+10*LAM<=BUDGET and T+6*LAM<=BUDGET
    # Diagnostic: exact decrement, maximum at k=4; unbounded induction in Lean.
    for d in range(180):
        assert f(d)-f(d+1)==d*P*P*T**d<=LAM
    rng=random.Random(7146328); samples=0; orientations=0
    for i in range(220):
        n=rng.randrange(4,10); g=[set() for _ in range(n)]
        for v in range(n):
            for w in range(v):
                if rng.randrange(3)!=0: add(g,v,w)
        L={v for v in range(n) if rng.randrange(2)==0}
        S={v for v in set(range(n))-L if rng.randrange(3)==0}
        B={v for v in L if rng.randrange(2)==0}
        if all(len(g[v]&(S|B))>=2 for v in L-B):
            ex,*_=exact_expected(g,L,S,B)
            assert ex==literal_expected(g,L,S,B); samples+=1
        # Weighted residual cut applies to any graph; forced F handles low degrees.
        B,cap=weighted_residual_cut(g,L,S)
        ex,*_=exact_expected(g,L,S,B)
        assert ex==literal_expected(g,L,S,B); orientations+=1
    print('base =',BASE,'=',float(BASE),'lambda =',LAM)
    print('literal seed-space tests:',samples+orientations,'residual cuts:',orientations)
    for m in (64,96,128):
        for half in (False,True):
            g,L,S=family(m,half)
            ex,sg,co=exact_expected(g,L,S,set())
            bound=BASE+T*Q(len(S),m)+LAM*(10 if half else 4)
            assert co/m==bound<9
            print(f'M={m} half={half} exact expectation/M={float(ex/m):.12f} signed/M={float(sg/m):.12f} bound/M={float(bound):.12f}')
    print('PASS: exact hub/cut inequalities and unbounded-family diagnostics')

if __name__=='__main__': main()
