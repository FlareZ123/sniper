#!/usr/bin/env python3
"""Exact small checks for the attachment-cover unary replacement theorem.

No third-party packages. Edges are (u,v,capacity); zero edges count for
connectivity. All graph decisions enumerate cheap cuts and all (h-1)-deletions.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import combinations
from random import Random
import json
import sys


def subsets_of_size(n, j):
    for C in combinations(range(n), j):
        yield sum(1 << x for x in C)


def adjacency(n, edges):
    adj = [0] * n
    for u, v, w in edges:
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    return adj


def components(adj, mask):
    while mask:
        todo = mask & -mask
        seen = todo
        while todo:
            b = todo & -todo
            todo ^= b
            new = adj[b.bit_length()-1] & mask & ~seen
            seen |= new
            todo |= new
        yield seen
        mask ^= seen


def cutcost(edges, mask):
    return sum(w for u, v, w in edges if ((mask >> u) ^ (mask >> v)) & 1)


def uncut_flags(edges, mask):
    flags = 0
    for u, v, _ in edges:
        a, b = (mask >> u) & 1, (mask >> v) & 1
        if a == b:
            flags |= 1 << a
    return flags


def cover_size(edges):
    """Exact vertex cover (small check only); capacity is irrelevant."""
    pairs = tuple(sorted(set(tuple(sorted((u,v))) for u,v,_ in edges)))
    @lru_cache(None)
    def go(E):
        if not E:
            return 0
        u,v = E[0]
        return 1 + min(go(tuple(e for e in E if x not in e)) for x in (u,v))
    return go(pairs)


def profile(n, p, CA, edges, r):
    T = (1 << p)-1
    full = (1 << n)-1
    adj = adjacency(n, edges)
    attachments = [e for e in edges if any(CA >> x & 1 for x in e[:2])]
    allcuts = [[] for _ in range(1 << p)]
    mu = [r] * (1 << p)
    zeta = [[r]*4 for _ in mu]
    for M in range(1 << n):
        c = min(r,cutcost(edges,M))
        Q = M & T
        mu[Q] = min(mu[Q], c)
        f = uncut_flags(attachments,M)
        zeta[Q][f] = min(zeta[Q][f],c)
        allcuts[Q].append((M,c))
    by_size = []
    for j in range(p):
        types = set()
        for H0 in subsets_of_size(n-p,j):
            H = H0 << p
            typ = []
            for S in range(1,1 << p):
                cc = [m for m in components(adj,full & ~H & ~(T^S)) if m&S]
                tr = sum(cc)
                pi = tuple(sorted(m&S for m in cc))
                hit = bool(tr & ~T)
                nu = tuple(min((c for M,c in allcuts[Q] if tr&M==tr),default=r)
                           for Q in range(1<<p) if Q&S==S)
                typ.append((pi,hit,nu))
            types.add(tuple(typ))
        by_size.append(frozenset(types))
    return tuple(mu),tuple(map(tuple,zeta)),tuple(by_size)


def criterion(n, edges, U, CA, p, h, r):
    """Check every cheap cut with an uncut attachment on each shore."""
    full=(1<<n)-1
    A=full^U
    I=[e for e in edges if ((U>>e[0])^(U>>e[1]))&1]
    C = CA | (U & ((1<<p)-1))
    assert C.bit_count()==p
    assert all(any(C>>v&1 for v in e[:2]) for e in I)
    EA=[e for e in edges if all((A>>v&1) and not(CA>>v&1) for v in e[:2])]
    bad=0; relevant=0; strict_gain=0
    for M in range(1,full):
        if not M&1 or cutcost(edges,M)>=r or uncut_flags(I,M)!=3:
            continue
        relevant+=1
        outside=[e for e in EA if ((M>>e[0])^(M>>e[1]))&1]
        charge=p+cover_size(outside)
        # Compare with the cruder p + total positive exterior crossing capacity.
        all_cross=[e for e in edges if all(A>>v&1 for v in e[:2]) and ((M>>e[0])^(M>>e[1]))&1]
        naive=p+sum(max(1,e[2]) for e in all_cross)
        strict_gain+=charge<h<=naive
        bad+=charge>=h
    return not bad,relevant,strict_gain


def exact(n, edges, R, h, r, monochrome=None):
    """Orientation CSP on components of every maximal allowed deletion."""
    if n<h or R.bit_count()<h:
        return False
    full=(1<<n)-1
    if monochrome is None:
        shores=range(1,full,2)
    else:
        parts=[sum(1<<v for v in B) for B in monochrome]
        assert sum(parts)==full and sum(x.bit_count() for x in parts)==n
        shores=(sum(parts[i] for i in range(len(parts)) if x>>i&1)
                for x in range(1, (1<<len(parts))-1,2))
    cuts=[M for M in shores if cutcost(edges,M)<r]
    adj=adjacency(n,edges)
    @lru_cache(None)
    def req(E):
        l=rr=0
        for i,M in enumerate(cuts):
            if not(E&~M): l |= 1<<i
            elif not(E&M): rr |= 1<<i
        return l,rr
    constraints=set()
    for H in subsets_of_size(n,h-1):
        opts=set(req(E) for E in components(adj,full^H) if E&R)
        if not opts:
            return False
        # Any candidate whose requirements are a subset of another's dominates it.
        opts={a for a in opts if not any(a!=b and a[0]&b[0]==b[0] and a[1]&b[1]==b[1] for b in opts)}
        if (0,0) not in opts:
            constraints.add(tuple(sorted(opts)))
    constraints=tuple(sorted(constraints,key=len))
    @lru_cache(None)
    def solve(l,rr):
        best=None
        for opts in constraints:
            if any(a&l==a and b&rr==b for a,b in opts):
                continue
            viable=[(a,b) for a,b in opts if not(a&rr or b&l)]
            if not viable:
                return False
            if best is None or len(viable)<len(best):
                best=viable
                if len(best)==1:
                    break
        if best is None:
            return True
        return any(solve(l|a,rr|b) for a,b in best)
    return solve(0,0)


def local_network(rng,p,CA,m,r):
    n=p+m
    E=[]
    for u in range(n):
        for v in range(max(u+1,p),n):
            if rng.random()<0.52:
                E.append((u,v,rng.choice([1,1,2,r,r])))
    adj=adjacency(n,E)
    if any(not (X&((1<<p)-1)) for X in components(adj,(1<<n)-1)):
        return None
    if not any(any(CA>>v&1 for v in e[:2]) for e in E):
        return None
    return tuple(E)


def attach_context(rng,p,CA,m1,E1,m2,E2,r):
    """Boundary labels unchanged; common retained A and C_U use same names."""
    h=r+rng.randrange(2)
    a=max(1,h-CA.bit_count()+rng.randrange(2))
    CU=((1<<p)-1)^CA
    nD=p+a
    AA=[v for v in range(nD) if not(CU>>v&1)]
    uu=[v for v in range(p) if CU>>v&1]
    D=[]
    for u,v in combinations(AA,2):
        if rng.random()<0.48:
            D.append((u,v,rng.choice([0,1,1,2,r])))
    for u in uu:
        for v in AA:
            if rng.random()<0.55:
                D.append((u,v,rng.choice([1,1,2,r])))
        if not any(u in e[:2] for e in D):
            D.append((u,rng.choice(AA),1))
    for u,v in combinations(uu,2):
        if rng.random()<0.5:
            D.append((u,v,rng.choice([1,2,r])))
    R=sum(1<<v for v in AA)
    def make(m,E):
        ext=lambda v:v if v<p else v+a
        n=nD+m
        ed=tuple(D)+tuple((ext(u),ext(v),w) for u,v,w in E)
        U=CU|sum(1<<v for v in range(nD,n))
        return n,ed,U
    return h,R,make(m1,E1),make(m2,E2)


def test_profiles(rng, trial_count):
    buckets=defaultdict(list)
    report=Counter()
    for _ in range(trial_count):
        p=rng.choice([2,3]); r=rng.choice([3,4,5])
        CA=rng.choice([x for x in range(1,(1<<p)-1)])
        m=rng.choice([1,2,2,3,3,4])
        E=local_network(rng,p,CA,m,r)
        if E is None: continue
        pr=profile(p+m,p,CA,E,r)
        key=p,r,CA,pr
        report['local_networks']+=1
        if buckets[key]:
            report['profile_collisions']+=1
            other=rng.choice(buckets[key])
            if other[0]!=m or other[1]!=E:
                report['distinct_collisions']+=1
                for _ in range(2):
                    h,R,G,G2=attach_context(rng,p,CA,m,E,*other,r)
                    n,ed,U=G; n2,ed2,U2=G2
                    if max(n,n2)>13: continue
                    if len(list(components(adjacency(n,ed),(1<<n)-1)))!=1:continue
                    if len(list(components(adjacency(n2,ed2),(1<<n2)-1)))!=1:continue
                    ok,rel,gain=criterion(n,ed,U,CA,p,h,r)
                    ok2,rel2,gain2=criterion(n2,ed2,U2,CA,p,h,r)
                    assert ok==ok2,(p,r,CA,m,other,G,G2,h)
                    report['criterion_comparisons']+=1
                    report['relevant_cheap_cuts']+=rel+rel2
                    report['improved_charge_cuts']+=gain+gain2
                    if not ok:
                        report['rejected_contexts']+=1
                        continue
                    ans=exact(n,ed,R,h,r); ans2=exact(n2,ed2,R,h,r)
                    assert ans==ans2,(p,r,CA,m,other,G,G2,h)
                    report['exact_profile_comparisons']+=1
                    report['YES' if ans else 'NO']+=1
                    report['strict_size_changes']+=m!=other[0]
                    report['zero_edge_contexts']+=any(w==0 for u,v,w in ed)
        buckets[key].append((m,E))
    report['profile_buckets']=len(buckets)
    return report


def make_path(rng,large=False):
    r=6 if large else rng.choice([4,5])
    q=rng.randrange(2);h=r+q
    a=h+rng.randrange(2)
    A=list(range(a))
    m=rng.choice([5,6,6,7])
    sizes=[2 if large else (1 if rng.random()<0.78 else 2) for _ in range(m)]
    if not large and a+sum(sizes)>14:
        sizes=[1]*m
    bags=[];n=a
    for size in sizes:
        bags.append(list(range(n,n+size)));n+=size
    lam=4 if large else rng.choice([2,3])
    # Large examples have matching-number-two shields with four occurrences;
    # small examples use a star at either end.
    I=[]
    for end in (bags[0],bags[-1]):
        if large:
            for u,v in zip(rng.sample(A,2),end): I.append((u,v,2))
        else:
            u=rng.choice(end)
            for j in range(rng.randint(1,lam)):
                I.append((rng.choice(A),u,1))
    links=[]
    for B,C in zip(bags,bags[1:]):
        c=rng.randint(lam,r-1)
        L=[]
        if large:
            # Four-capacity links have cover two, and five-capacity links
            # may have cover one: a real capacity/blocker trade-off.
            if c==4:
                L=[(B[0],C[0],2),(B[1],C[1],2)]
            else:
                u=rng.choice(B)
                L=[(u,C[0],2),(u,C[1],3)]
        else:
            for _ in range(c):L.append((rng.choice(B),rng.choice(C),1))
        links.append(L)
    if min(sum(w for _,_,w in L) for L in links)<2:raise AssertionError
    EA=[]
    for u,v in combinations(A,2):
        if rng.random()<0.48:EA.append((u,v,rng.choice([1,1,2,r])))
    if q:
        u,v=rng.sample(A,2);EA.append((u,v,0))
    def robust_edges(B):
        return [(u,v,r) for u,v in combinations(B,2)]
    edges=EA+I+sum((robust_edges(B) for B in bags),[])+sum(links,[])
    if len(list(components(adjacency(n,edges),(1<<n)-1)))!=1:return None
    c=[sum(w for _,_,w in L) for L in links]
    b=[cover_size(L) for L in links]
    select={0,len(links)-1,min(range(len(links)),key=lambda i:c[i])}
    if len(links)>2:select.add(min(range(1,len(links)-1),key=lambda i:b[i]))
    select=sorted(select)
    # Rebuild links, preserving exactly the endpoint identifications when two
    # consecutive selected original links meet. End shield ports stay labelled.
    newbags=[[] for _ in range(len(select)+1)]
    ident=[{} for _ in newbags]
    nxt=a
    def port(j,x):
        nonlocal nxt
        if x not in ident[j]:
            ident[j][x]=nxt;newbags[j].append(nxt);nxt+=1
        return ident[j][x]
    newI=[]
    for u,v,w in I:
        j=0 if v in bags[0] else len(select)
        newI.append((u,port(j,v),w))
    newlinks=[]
    for j,i in enumerate(select):
        newlinks.extend((port(j,u),port(j+1,v),w) for u,v,w in links[i])
    newedges=EA+newI+newlinks+sum((robust_edges(B) for B in newbags),[])
    return (n,edges),(nxt,newedges),h,r,(1<<a)-1, m,len(select),b,c,[[u] for u in A]+bags,[[u] for u in A]+newbags


def test_paths(rng,count):
    report=Counter()
    for it in range(count+20):
        large=it>=count
        out=make_path(rng,large)
        if out is None:continue
        (n,E),(n2,E2),h,r,R,m,ns,b,c,B,B2=out
        assert min(c)>=2
        if large:
            ans=exact(n,E,R,h,r,B);ans2=exact(n2,E2,R,h,r,B2)
        else:
            ans=exact(n,E,R,h,r);ans2=exact(n2,E2,R,h,r)
            assert ans==exact(n,E,R,h,r,B) and ans2==exact(n2,E2,R,h,r,B2)
        report["multiport_shield_cases"]+=large
        assert ans==ans2,(out,ans,ans2)
        report['exact_shield_comparisons']+=1
        report['YES' if ans else 'NO']+=1
        report['strict_size_changes']+=n2<n
        report['removed_vertices']+=n-n2
        report['separate_minima']+=not any(x==min(b) and y==min(c) for x,y in zip(b,c))
        report['zero_edge_contexts']+=any(w==0 for u,v,w in E)
    return report


def main():
    rng=Random(40154)
    scale=int(sys.argv[1]) if len(sys.argv)>1 else 1
    p=test_profiles(rng,1400*scale)
    s=test_paths(rng,170*scale)
    print(json.dumps({'seed':40154,'profiles':dict(p),'paths':dict(s)},sort_keys=True,indent=2))

if __name__=='__main__':main()
