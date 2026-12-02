#!/usr/bin/env python3
"""Finite diagnostics for the near-mincut tree-respecting orientation code."""
from itertools import combinations
from random import Random
from collections import defaultdict, Counter
from fractions import Fraction


def le(A,B):return not A&~B


def cross(A,B,U):return bool(A&B and A&~B and B&~A and U&~(A|B))


def cost(A,E):return sum(w for u,v,w in E if bool(A>>u&1)!=bool(A>>v&1))


def packtree(n,E,rng):
    p=list(range(n));es=list(E);rng.shuffle(es);T=[]
    def root(x):
        while p[x]!=x:x=p[x]
        return x
    for u,v,w in es:
        a,b=root(u),root(v)
        if a==b:continue
        p[a]=b;T.append((u,v,1))
    return T if len(T)==n-1 else None


def components(n,T,removed):
    adj=[[] for _ in range(n)]
    for i,(u,v,w) in enumerate(T):
        if i not in removed:adj[u].append(v);adj[v].append(u)
    U=(1<<n)-1;out=[]
    while U:
        root=(U&-U).bit_length()-1;Q=[root];S=1<<root;U^=S
        for x in Q:
            for y in adj[x]:
                if U>>y&1:Q.append(y);U^=1<<y;S|=1<<y
        out.append(S)
    return out


def chain_partition(F):
    # Laminar sets partitioned by a minimal member's ancestor path.
    leaves=[x for x in F if not any(y!=x and le(y,x) for y in F)]
    out=[[] for _ in leaves]
    for x in F:
        i=next(i for i,y in enumerate(leaves) if le(y,x));out[i].append(x)
    for L in out:
        L.sort(key=int.bit_count);assert all(le(x,y) for x,y in zip(L,L[1:]))
    return out


def check(n,E,T,lam,d,M,c):
    U=(1<<n)-1
    assert all(cross(x,y,U) for x,y in combinations(M,2))
    B=int(Fraction(d,1)/(lam-Fraction(d,2)))+1
    assert B<=6
    O=[];K=U;ones=[]
    for X in M:
        es={i for i,(u,v,w) in enumerate(T) if bool(X>>u&1)!=bool(X>>v&1)}
        assert 1<=len(es)<=2
        if len(es)==1:ones.append(X);continue
        C=components(n,T,es);assert len(C)==3
        mid=next(z for z in C if z in (X,U^X))
        parts=[z for z in C if z!=mid];assert parts[0]|parts[1]==U^mid
        K&=mid;O.append((X,*parts))
    assert len(ones)<=1
    c['cliques']+=1;c['cuts']+=len(M)
    if not O:return
    assert K
    F={x for _,a,b in O for x in (a,b)}
    assert all(not(x&y) or le(x,y) or le(y,x) for x,y in combinations(F,2))
    maxi=sorted(x for x in F if not any(y!=x and le(x,y) for y in F))
    assert all(not x&y for x,y in combinations(maxi,2))
    assert sum(maxi)==U^K
    groups=defaultdict(list)
    for X,a,b in O:
        i=next(i for i,z in enumerate(maxi) if le(a,z));j=next(i for i,z in enumerate(maxi) if le(b,z));assert i!=j
        if i>j:i,j,a,b=j,i,b,a
        groups[i,j].append((X,a,b))
    assert all(set(p)&set(q) for p,q in combinations(groups,2))
    assert len(groups)<=B
    c['max_supports']=max(c['max_supports'],len(groups))
    c['max_branches']=max(c['max_branches'],len(maxi))
    recovered=[];num=0
    for p,C in groups.items():
        LA=chain_partition({a for X,a,b in C});LB=chain_partition({b for X,a,b in C})
        assert len(LA)<=B and len(LB)<=B
        c['max_chain_cover']=max(c['max_chain_cover'],len(LA),len(LB))
        for A in LA:
            for B0 in LB:
                R=[(X,a,b) for X,a,b in C if a in A and b in B0]
                if not R:continue
                num+=1
                R.sort(key=lambda t:t[1].bit_count())
                assert all(a!=a2 and b!=b2 and le(a,a2) and le(b2,b) for (_,a,b),(_,a2,b2) in zip(R,R[1:]))
                # Decode the two monotone position bitvectors by opposite pairing.
                aa=sorted([a for X,a,b in R],key=int.bit_count)
                bb=sorted([b for X,a,b in R],key=int.bit_count,reverse=True)
                got=[x|y for x,y in zip(aa,bb)]
                assert got==[a|b for X,a,b in R]
                got=[x if not x&1 else U^x for x in got]
                assert got==[X for X,a,b in R]
                recovered.extend(got)
                c['max_geodesic']=max(c['max_geodesic'],len(R))
    assert num<=B**3
    assert set(recovered+ones)==set(M)
    c['geodesics']+=num


def run():
    rng=Random(395);c=Counter();graphs=[]
    for n in range(2,6):
        P=list(combinations(range(n),2))
        for m in range(1<<len(P)):
            graphs.append((n,[(u,v,1) for i,(u,v) in enumerate(P) if m>>i&1]))
    for n in range(5,10):
        for _ in range(80):
            graphs.append((n,[(u,v,rng.randrange(1,21)) for u,v in combinations(range(n),2) if rng.random()<.6]))
    # Weighted K4, wheel, prism and deliberately long cycles.
    for t in (1,3,7):
        graphs.append((4,[(u,v,t) for u,v in combinations(range(4),2)]))
        graphs.append((5,[(u,(u+1)%4,3*t) for u in range(4)]+[(u,4,2*t) for u in range(4)]))
        graphs.append((6,[(u,v,3*t) for C in [(0,1,2),(3,4,5)] for u,v in combinations(C,2)]+[(u,u+3,4*t) for u in range(3)]))
    for n,E in graphs:
        T=packtree(n,E,rng)
        if T is None:continue
        U=(1<<n)-1
        F=[(X,cost(X,E)) for X in range(2,1<<n,2)];lam=min(w for X,w in F);d=(3*lam-1)//2
        c['graphs']+=1
        for _ in range(3):
            T=packtree(n,E,rng)
            S=[X for X,w in F if w<=d and cost(X,T)<=2];c['trees']+=1
            for _ in range(5):
                rng.shuffle(S);M=[]
                for X in S:
                    if all(cross(X,Y,U) for Y in M):M.append(X)
                check(n,E,T,lam,d,M,c)
    for m in range(2,41):
        n=2*m+1;U=(1<<n)-1;E=[(i,(i+1)%n,1) for i in range(n)];T=E[:-1]
        M=[((1<<(m+1))-1)<<i for i in range(1,m+1)]
        check(n,E,T,2,2,M,c)
    # Branching outer-subtree family: same maximal support pair, width two.
    E=[(0,1,3),(0,2,1),(0,4,2),(1,2,1),(1,3,2),(2,3,2),(2,5,2),(3,4,1),(3,5,1),(4,5,3)]
    T=[(0,1,1),(0,4,1),(1,2,1),(1,3,1),(4,5,1)]
    M=[52,56,46]
    lam=min(cost(X,E) for X in range(2,64,2));assert lam==6
    assert all(cost(X,E)<=8 for X in M)
    check(6,E,T,6,8,M,c);assert c['max_chain_cover']>=2
    return c


if __name__=='__main__':print(dict(run()))
