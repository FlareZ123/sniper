#!/usr/bin/env python3
"""Finite diagnostics for clique-local weak-compatibility packing certificates.
No FPT MSO implementation claimed. All computations use exact integers.
"""
import itertools as it
import random
from collections import Counter


def bits(n): return range(1, 1 << (n-1))  # final vertex is root, always absent

def inc(a,b,full):
    return bool(a&b and a&~b and b&~a and full&~(a|b))


def bad(a,b,c,full):
    cells = [full]
    for x in (a,b,c):
        cells = [z for s in cells for z in (s&~x,s&x)]
    return all(cells[i] for i in (0,3,5,6)) or all(cells[i] for i in (1,2,4,7))


def between(a,b,c): return (a&c)&~b == 0 and b&~(a|c) == 0


def cliques(F,full):
    def go(K,R):
        yield K
        for i,a in enumerate(R):
            yield from go(K+(a,),tuple(b for b in R[i+1:] if inc(a,b,full)))
    yield from go((),tuple(F))


def pack(K,full):
    # True maximum number of pairwise disjoint bad triples in this clique.
    triples = [sum(1<<i for i in I) for I in it.combinations(range(len(K)),3)
               if bad(*(K[i] for i in I),full)]
    memo={0:0}
    def dp(mask):
        if mask not in memo:
            memo[mask]=max((1+dp(mask^t) for t in triples if mask&t==t),default=0)
        return memo[mask]
    return dp((1<<len(K))-1)


def greedy(K,full):
    R=list(K); D=[]
    while True:
        t=next((x for x in it.combinations(R,3) if bad(*x,full)),None)
        if t is None: return tuple(R),tuple(D)
        D.extend(t); R=[x for x in R if x not in t]


def geodesic(R,full):
    # Return one ordered geodesic or None (the four-point square).
    assert all(not bad(*t,full) for t in it.combinations(R,3))
    assert all(any(between(*z) for z in it.permutations(t)) for t in it.combinations(R,3))
    if len(R)<=1: return R
    S,T=max(it.combinations(R,2),key=lambda z:(z[0]^z[1]).bit_count())
    assert all(between(S,C,T) for C in R)
    Q=sorted(R,key=lambda C:(S^C).bit_count())
    if all((S^a)&~(S^b)==0 for a,b in zip(Q,Q[1:])): return Q
    assert len(R)==4
    inner=[C^S for C in R if C not in (S,T)]
    assert inner[0]&inner[1]==0 and inner[0]|inner[1]==S^T
    return None


def connected(mask,adj):
    if not mask:return False
    old=0; reached=mask&-mask
    while old!=reached:
        old=reached
        for i in range(len(adj)):
            if reached>>i&1: reached |= adj[i]&mask
    return reached==mask


def components(mask,adj):
    while mask:
        old=0; reached=mask&-mask
        while old!=reached:
            old=reached
            for i in range(len(adj)):
                if reached>>i&1: reached |= adj[i]&mask
        yield reached
        mask^=reached


def graph_case(n,edges,h,r,ell,cnt):
    full=(1<<n)-1
    adj=[0]*n
    for a,b,w in edges:adj[a]|=1<<b;adj[b]|=1<<a
    if not connected(full,adj):return
    d=r-1
    def cap(s): return sum(w for a,b,w in edges if (s>>a^s>>b)&1)
    F=[s for s in bits(n) if cap(s)<=d and connected(s,adj) and connected(full^s,adj)]
    large=[s for s in F if min(s.bit_count(),n-s.bit_count())>ell]
    small=[min((s,full^s),key=lambda x:(x.bit_count(),x)) for s in F if s not in large]
    M=max((sum(s>>v&1 for s in small) for v in range(n)),default=0)
    degree=max(1,ell-1+d)
    boundM=sum(degree**j for j in range(max(0,2*ell-1))) if ell else 0
    assert M<=boundM
    Ks=list(cliques(large,full)); p=max(pack(K,full) for K in Ks)
    assert len(large)<=(n-1)**2*(max(n+1,4)+3*p)
    # exact orientation enumeration on all cheap bonds, and reconstruction after
    # restricting to large ones, deleting bad triples, and encoding a geodesic.
    deletion_components=[list(components(full^sum(1<<i for i in H),adj))
                         for H in it.combinations(range(n),h-1)] if h<=n else []
    for K in cliques(F,full):
        A=tuple(s if any(k&~s==0 for k in K) else full^s for s in F)
        chosen=[s for s,a in zip(F,A) if s==a and s in large]
        minK=tuple(s for s in chosen if not any(t!=s and t&~s==0 for t in chosen))
        assert minK in Ks or set(minK) in (set(k) for k in Ks)
        R,D=greedy(minK,full); assert len(D)<=3*p
        path=geodesic(R,full)
        if path is not None and len(path)>=2:
            S,T=path[0],path[-1]; W=S^T; const=full^W
            # Process original vertices by the toggled-set prefixes; small
            # markers are introduced with their owners (least set bit).
            for C in path:
                P=const|(S^C)
                cross=[(a,b,w) for a,b,w in edges if (P>>a^P>>b)&1]
                assert sum(w for a,b,w in cross)<=3*d
                names={a if P>>a&1 else b for a,b,w in cross}
                crossing_markers=0
                for i,s in enumerate(small):
                    if s&P and s&~P:
                        crossing_markers+=1
                        owner=(s&-s).bit_length()-1
                        if P>>owner&1:names.add(n+i)
                        else:names.update(v for v in range(n) if s&P&(1<<v))
                assert crossing_markers<=M*len(cross)
                assert len(names)<=3*d*(1+(ell+1)*M)
                cnt['frontiers']+=1
            for C in path:
                # Explicit reconstruction via switch positions.
                switches={v:next(i for i,A0 in enumerate(path) if (A0^S)>>v&1)
                          for v in range(n) if W>>v&1}
                idx=path.index(C)
                X=S&T
                for v,i in switches.items():
                    if ((S>>v&1) and i>idx) or ((T>>v&1) and i<=idx):X|=1<<v
                assert X==C
        B=tuple((s if any(k&~s==0 for k in R+D) else full^s) if s in large else a
                for s,a in zip(F,A))
        assert B==A
        yes=bool(deletion_components) and all(any(all(C&z for z in A) for C in Cs) for Cs in deletion_components)
        reconstructed=bool(deletion_components) and all(any(all(C&z for z in B) for C in Cs) for Cs in deletion_components)
        assert yes==reconstructed
        cnt['graph_orientations']+=1;cnt['witness_orientations']+=yes
    cnt['graphs']+=1;cnt['large_bonds']+=len(large);cnt['small_bonds']+=len(small)


def separation(m,ell,cnt):
    # K4 vertices 0=L,1=R,2=x,3=y; path vertices v_i have bit i+3.
    n=m+4;full=(1<<n)-1;G=15
    E=[(a,b) for a,b in it.combinations(range(4),2)]+[(0,4),(1,n-1)]+[(j,j+1) for j in range(4,n-1)]
    def cut(s):return sum((s>>a^s>>b)&1 for a,b in E)
    def interval(i,j):return sum(1<<(x+3) for x in range(i,j+1))
    a=max(2,ell+1); F=set(); root=1
    def rooted(s):return full^s if s>>root&1 else s
    def add(s):
        if min(s.bit_count(),n-s.bit_count())>ell and cut(s)<6:F.add(rooted(s))
    for i in range(1,m+1):
        for j in range(i,m+1):add(interval(i,j))
    for mask in (1,5,9,13):
        for i in range(m+1):add(mask|(interval(1,i) if i else 0))
    for s in (4,8,12):add(s)
    # Every clique contains at most one member of each of the four nested
    # exceptional chains, and at most three further gadget-local splits.
    pure=[s for s in F if s&G in (0,G)]
    classes=[[] for _ in range(7)]
    for s in F:
        if s in pure:continue
        sg=s&G
        if sg in (1,5,9,13):classes[(1,5,9,13).index(sg)].append(s)
        else:classes[4+(4,8,12).index(sg)].append(s)
    for ch in classes:
        assert all(not inc(a,b,full) for a,b in it.combinations(ch,2))
    # Check all bad triples among pure splits on small instances; for long
    # instances circularity is elementary and enumeration is unnecessary.
    if m<=10:assert all(not bad(*t,full) for t in it.combinations(pure,3))
    # Graph-theoretic crossing component containing many disjoint bad triples.
    C=[rooted(interval(i,i+a-1)) for i in range(1,m-a+2)]
    assert all(s in F for s in C)
    assert all(inc(a,b,full) for a,b in zip(C,C[1:]))
    triples=[]
    for i in range(max(ell+1,1), min(m-a+1,m-ell-1)+1):
        A=rooted(5|interval(1,i));B=rooted(9|interval(1,i));Z=C[i-1]
        assert all(s in F for s in (A,B,Z)) and bad(A,B,Z,full)
        assert all(inc(a,b,full) for a,b in it.combinations((A,B,Z),2))
        triples.append((A,B,Z))
    assert len(set(it.chain.from_iterable(triples)))==3*len(triples)
    q=m//2
    if q>a:
        Q=[rooted(interval(j,j+q-1)) for j in range(2,q+1)]
        assert all(s in F for s in Q)
        assert all(inc(a,b,full) for a,b in it.combinations(Q,2))
        assert all(inc(s,C[j-2],full) for j,s in enumerate(Q,2))
        cnt['separation_clique_members']+=len(Q)
    cnt['separation_instances']+=1;cnt['separation_disjoint_bad_triples']+=len(triples)


def main():
    rng=random.Random(2920261203);cnt=Counter()
    for trial in range(700):
        n=rng.randrange(4,9);full=(1<<n)-1
        F=rng.sample(list(bits(n)),min(rng.randrange(4,15), (1<<(n-1))-1))
        K=list(cliques(F,full));p=max(pack(k,full) for k in K)
        assert len(F)<=(n-1)**2*(max(n+1,4)+3*p)
        for k in K:
            R,D=greedy(k,full);assert len(D)<=3*p
            g=geodesic(R,full)
            if g is not None:assert len(g)<=n+1
            cnt['abstract_cliques']+=1;cnt['abstract_removed']+=len(D)
        cnt['abstract_families']+=1
    for trial in range(500):
        n=rng.randrange(4,9)
        edges=[(i,j,rng.randrange(1,4)) for i,j in it.combinations(range(n),2) if rng.random()<.42]
        h=rng.randrange(2,min(n,6)+1);r=rng.randrange(1,h+1);ell=rng.randrange(0,4)
        graph_case(n,edges,h,r,ell,cnt)
    for trial in range(60):
        n=rng.randrange(5,11)
        m=rng.randrange(4,n+1)
        edges=[(i,(i+1)%m,1) for i in range(m)]
        edges.extend((rng.randrange(j),j,1) for j in range(m,n))
        graph_case(n,edges,rng.randrange(3,min(n,5)+1),3,rng.randrange(0,4),cnt)
    for trial in range(100):
        n=rng.randrange(5,9)
        E={(rng.randrange(j),j) for j in range(1,n)}
        E.update((i,j) for i,j in it.combinations(range(n),2) if rng.random()<.2)
        r=rng.randrange(3,5)
        graph_case(n,[(a,b,1) for a,b in E],r,r,rng.randrange(0,3),cnt)
    for m in (8,10,16,24,40,64,100,160):
        for ell in (0,1,2,3,4):
            if m>=2*max(2,ell+1)+4:separation(m,ell,cnt)
    print('PASS',dict(cnt))

if __name__=='__main__':main()
