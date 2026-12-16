#!/usr/bin/env python3
"""Exact structural regression for even near-mincuts with trivial minimum cuts."""
from collections import Counter, defaultdict
from itertools import combinations
import random


def k4(t):
    E=[]
    for (a,b),m in [((0,1),t),((2,3),t),((0,2),t),((1,3),t),((0,3),1),((1,2),1)]:
        E += [(a,b)]*m
    return E


def substitute(E,v,t,n,rng):
    # degree 2t+1 vertex -> three vertices of a weighted K4
    a,b,c=n,n+1,n+2
    idx=[i for i,(x,y) in enumerate(E) if v in (x,y)]
    ports=[a]*t+[b]*t+[c]; rng.shuffle(ports)
    assert len(idx)==len(ports)
    for i,p in zip(idx,ports):
        x,y=E[i]; E[i]=(p if x==v else x,p if y==v else y)
    E.extend([(a,b)]+[(a,c)]*t+[(b,c)]*t)
    # rename vertices to avoid hole
    names={x:i for i,x in enumerate(sorted(set(x for e in E for x in e)))}
    return [(names[x],names[y]) for x,y in E],n+2


def decorate(E,n,t,rng):
    # Put even-degree nonterminals on selected bundles of width >=t.
    # A width-t bundle is subdivided at most once, wider bundles may be chains.
    M=Counter(tuple(sorted(e)) for e in E); E=[]
    for (x,y),m in sorted(M.items()):
        if m>=t and rng.randrange(3)!=0 and n<15:
            h=1 if m==t else min(rng.randrange(1,3),15-n)
            if h<=0: E.extend([(x,y)]*m); continue
            P=[x]+list(range(n,n+h))+[y];n+=h
            for u,v in zip(P,P[1:]): E.extend([(u,v)]*m)
        else: E.extend([(x,y)]*m)
    return E,n


def cap(E,S):
    return sum(((S>>u)^(S>>v))&1 for u,v in E)


def edges_between(E,A,B):
    return sum(((A>>u)&1 and (B>>v)&1) or ((A>>v)&1 and (B>>u)&1) for u,v in E)


def subset(A,B):return A&B==A


def chain_partition(P):
    # P order is inclusion of the sets of cuts containing a class, reversed.
    # 2-color the incomparability graph; each color is a chain.
    m=len(P); adj=[[] for _ in P]
    for i,j in combinations(range(m),2):
        if not subset(P[i][1],P[j][1]) and not subset(P[j][1],P[i][1]):
            adj[i].append(j);adj[j].append(i)
    colors={}
    for i in range(m):
        if i in colors: continue
        colors[i]=0; q=[i]
        for a in q:
            for b in adj[a]:
                if b not in colors: colors[b]=1-colors[a];q.append(b)
                else: assert colors[b]!=colors[a]
    C=[[i for i in range(m) if colors[i]==b] for b in (0,1)]
    return [[P[i][0] for i in sorted(c,key=lambda i:-P[i][1].bit_count())] for c in C]


def connected(E,S):
    if not S:return False
    q=[(S&-S).bit_length()-1]; seen=1<<q[0]
    A=defaultdict(list)
    for u,v in E:A[u].append(v);A[v].append(u)
    for u in q:
        for v in A[u]:
            if S>>v&1 and not seen>>v&1: seen|=1<<v;q.append(v)
    return seen==S


def check(E,n,t,rng):
    lam=2*t;r=lam+1;F=(1<<n)-1
    deg=Counter(v for e in E for v in e)
    T=sum(1<<v for v in range(n) if deg[v]%2)
    root=(T&-T).bit_length()-1 if T else 0
    cuts=[];m=n*max(deg.values(),default=1)
    # Enumerate unordered cuts with root outside.
    for S in range(1,F):
        if S>>root&1:continue
        d=cap(E,S);m=min(m,d)
        if d<=r:cuts.append((S,d))
    if m!=lam or any(d==lam and min(S.bit_count(),(F^S).bit_count())!=1 for S,d in cuts):return None
    D=defaultdict(list); out=Counter(graphs=1)
    for S,d in cuts:
        assert connected(E,S) and connected(E,F^S)
        if d==r:
            assert S&T and S&T!=T and (S&T).bit_count()%2
            D[S&T].append(S)
    A=list(D); L={a:F for a in A};U={a:0 for a in A}
    Z={}
    for a,Ss in D.items():
        for S in Ss:L[a]&=S;U[a]|=S
        assert L[a] in Ss and U[a] in Ss
        Z[a]=U[a]^L[a]
        assert cap(E,Z[a])<=2*r
        if Z[a]:out['nonempty-zones']+=1
        sigs=defaultdict(int)
        for v in range(n):
            if Z[a]>>v&1:sigs[sum(1<<i for i,S in enumerate(Ss) if S>>v&1)]|=1<<v
        P=list((vs,sig) for sig,vs in sigs.items())
        assert all(cap(E,vs)%2==0 and lam<=cap(E,vs)<=2*r for vs,sig in P)
        C1,C2=chain_partition(P)
        if C2:out['width-two-zones']+=1
        out['free-classes']+=len(P)
        pref=[[0],[0]]
        for j,C in enumerate((C1,C2)):
            for vs in C:pref[j].append(pref[j][-1]|vs)
        coord={}
        for S in Ss:
            x=[i for i,p in enumerate(pref[0]) if subset(p,S)][-1]
            y=[i for i,p in enumerate(pref[1]) if subset(p,S)][-1]
            assert S==L[a]|pref[0][x]|pref[1][y]
            coord[x,y]=S
        # Any two incomparable feasible corners span a full edge-disjoint rectangle.
        for (x1,y1),(x2,y2) in combinations(coord,2):
            if x1>x2:x1,x2=x2,x1;y1,y2=y2,y1
            if x1<x2 and y1>y2:
                R1=pref[0][x2]^pref[0][x1];R2=pref[1][y1]^pref[1][y2]
                assert edges_between(E,R1,R2)==0
                assert cap(E,R1)<=2*r and cap(E,R2)<=2*r
                assert all((x,y) in coord for x in range(x1,x2+1) for y in range(y2,y1+1))
                out['incomparable-rectangles']+=1
        # Random arbitrary monotone orientations generated by upward closure of
        # random ideals; verify the exact active-rectangle normal form.
        pts=list(coord)
        for rep in range(8):
            P0=[p for p in pts if rng.randrange(3)==0]
            val={p:any(q[0]<=p[0] and q[1]<=p[1] for q in P0) for p in pts}
            M=[p for p in pts if val[p] and not any(q!=p and val[q] and q[0]<=p[0] and q[1]<=p[1] for q in pts)]
            if not M: continue
            lo,hi=min(M),max(M)
            x0,y1=lo;x1,y0=hi
            assert x0<=x1 and y0<=y1
            for x,y in pts:
                if x<x0 or y<y0: assert not val[x,y]
                elif x>=x1 or y>=y1: assert val[x,y]
                else:assert x0<=x<x1 and y0<=y<y1
            out['orientation-normal-forms']+=1
    for a,b in combinations(A,2):
        assert subset(a,b) or subset(b,a) or not a&b
        if subset(b,a):a,b=b,a
        if subset(a,b):
            assert subset(L[a],L[b]) and subset(U[a],U[b])
            V=U[a]&~L[b]
            if V:
                assert V.bit_count()==1 and cap(E,V)==lam
                assert edges_between(E,V,U[a]^V)==t
                assert edges_between(E,V,F^(U[a]|L[b]))==t
                out['nested-exceptions']+=1
        else:
            assert not (L[a]&U[b] or L[b]&U[a])
            V=U[a]&U[b]
            if V:
                assert V.bit_count()==1 and cap(E,V)==lam
                assert edges_between(E,V,U[a]^V)==t
                assert edges_between(E,V,U[b]^V)==t
                out['sibling-exceptions']+=1
    for a in A:
        shared=0
        for b in A:
            if a!=b: shared|=Z[a]&Z[b]
        assert shared.bit_count()<=4
        out['shared-zone-vertices']+=shared.bit_count()
    # Parent of a trace and its assigned minimum-shore remainder.
    parent={a:min((b for b in A if a!=b and subset(a,b)),key=int.bit_count,default=T) for a in A}
    # Root T represents all vertices rather than an actual trace.
    L[T]=F
    for p in [T]+A:
        children=[a for a in A if parent[a]==p]
        region=L[p]
        for a in children:region&=~L[a]
        ex=0
        for a in children:
            assert subset(Z[a]&L[p],region)
            exc=Z[a]&~L[p]
            assert exc.bit_count()<=1
            ex|=exc
        assert ex.bit_count()<=2
        for v in range(n):
            assert sum(bool(U[a]>>v&1) for a in children)<=2
    out['traces']+=len(A);out['near-cuts']+=sum(map(len,D.values()))
    return out


def main():
    rng=random.Random(921208);total=Counter()
    for t in range(2,7):
        for j in range(18):
            E=k4(t);n=4
            for _ in range(j%3):E,n=substitute(E,rng.randrange(n),t,n,rng)
            # Some core bundles become heavier, retaining degree parity.
            if j%5==1:
                x,y=rng.choice(E);E += [(x,y)]*2
            E,n=decorate(E,n,t,rng)
            q=check(E,n,t,rng)
            if q:total.update(q)
    # Unstructured random capacitated examples (including Eulerian cores).
    for _ in range(80):
        n=rng.randrange(5,9);E=[]
        for u,v in combinations(range(n),2): E += [(u,v)]*rng.randrange(3)
        d=Counter(v for e in E for v in e);lam=min(d.values(),default=0)
        if lam>=4 and lam%2==0:
            q=check(E,n,lam//2,rng)
            if q:total.update(q)
    print(dict(total))
    assert total['nested-exceptions'] and total['sibling-exceptions'] and total['width-two-zones']
if __name__=='__main__':main()
