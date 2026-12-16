from itertools import combinations
from collections import defaultdict
from random import Random
from math import isqrt

def prime_above(n):
    p = max(2, n+1)
    while any(p%d == 0 for d in range(2, isqrt(p)+1)):
        p += 1
    return p

def cut(E,S):
    return tuple(i for i,(u,v) in enumerate(E) if ((S>>u)^(S>>v))&1)

def interval(a,b,t):
    return sum(1<<v for v in range(a*t,b*t))

def crossing(E,parts):
    return [(u,v) for u,v in E if any(((P>>u)^(P>>v))&1 for P in parts)]

def strip(t,N):
    E=[]
    for i in range(N):
        E.extend((i*t+a,i*t+b) for a,b in combinations(range(t),2))
        E.extend((i*t+a,((i+1)%N)*t+a) for a in range(t))
    return E

def connected(n,E,D=()):
    rem=set(range(n))-set(D)
    if not rem: return True
    A=[[] for _ in range(n)]
    for u,v in E: A[u].append(v); A[v].append(u)
    stack=[rem.pop()]
    while stack:
        for v in A[stack.pop()]:
            if v in rem: rem.remove(v); stack.append(v)
    return not rem

# Exact all-cut signature comparison on all connected simple graphs through order 5.
# Include sampled parallel-edge graphs; verify signature equality implies equal/complement shores.
def signature_test(n,E,r):
    p=prime_above(len(E)); b=(p-1).bit_length(); s=min(r-1,len(E)); full=(1<<n)-1
    profiles=[[ (pow(i+1,j,p)>>a)&1 for j in range(1,s+1) for a in range(b)] for i in range(len(E))]
    seen={}; tested=0
    for S in range(1<<n):
        C=cut(E,S)
        if len(C)>=r: continue
        sig=(len(C),)+tuple(sum(profiles[i][d] for i in C) for d in range(s*b))
        if sig in seen: assert S in (seen[sig],full^seen[sig])
        else: seen[sig]=S
        tested+=1
    return tested

graphs=shores=0
for n in range(2,6):
    edges=list(combinations(range(n),2))
    for mask in range(1<<len(edges)):
        E=[e for i,e in enumerate(edges) if mask>>i&1]
        if connected(n,E):
            shores+=signature_test(n,E,5); graphs+=1
rng=Random(390154)
for _ in range(100):
    n=rng.randrange(2,9); E=[(i,i+1) for i in range(n-1)]
    E += [e for e in combinations(range(n),2) for _ in range(rng.randrange(3)) if rng.randrange(3)==0]
    shores+=signature_test(n,E,6); graphs+=1
pairs=deletions=0
for t in range(2,7):
    for m in range(2,13):
        N=4*m+2; E=strip(t,N); n=t*N; U=(1<<n)-1
        S=[interval(2*i,2*i+2*m,t) for i in range(m)]
        for v in range(n): assert sum(((a^b)>>v)&1 for a,b in zip(S,S[1:]))<=1
        for A,B in combinations(S,2):
            I=A&B; X=A&~B; Y=B&~A; O=U&~(A|B)
            assert len(cut(E,A))==len(cut(E,B))==len(cut(E,I))==2*t
            for P in [(I,X,Y|O),(I,Y,X|O)]:
                C=crossing(E,P)
                assert len(C)==3*t and len({v for e in C for v in e})==6*t
            pairs+=1
        if m==2 and t<=3:
            for d in range(t+1):
                for D in combinations(range(n),d):
                    assert connected(n,E,D); deletions+=1
rings=windows=0
for m in range(2,30):
    N=2*m+1
    W=[{(i+j)%N for j in range(m)} for i in range(N)]
    for D in combinations(range(N),2): assert any(not (set(D)&w) for w in W)
    assert all({0,m,2*m}&w for w in W)
    rings+=1; windows+=len(W)
print(f'PASS graphs={graphs} cheap_shores={shores} hard_pairs={pairs} connectivity_deletions={deletions} odd_rings={rings} windows={windows}')
