#!/usr/bin/env python3
"""Independent exact check of the subcubic deficiency formulas (Agent 47).

Graphs are connected multigraphs with loops counted twice in degree.
All spanning trees and all candidate pairs are enumerated, using edge
occurrences (not merely endpoint pairs) as tree choices. No optimizer.
"""
from collections import Counter
from itertools import combinations, combinations_with_replacement
from math import inf
import random

def roots(n, es):
    p = list(range(n))
    def find(x):
        while p[x] != x:
            p[x] = p[p[x]]
            x = p[x]
        return x
    for u,v in es:
        u,v = find(u),find(v)
        p[u] = v
    return tuple(find(v) for v in range(n))

def connected(n, es):
    return n > 0 and len(set(roots(n, es))) == 1

def profiles(n, es):
    out = Counter()
    for chosen in combinations(range(len(es)), n-1):
        chosen = set(chosen)
        if not connected(n,[e for i,e in enumerate(es) if i in chosen]):
            continue
        cot = [e for i,e in enumerate(es) if i not in chosen]
        r = roots(n,cot)
        out[tuple(sorted(Counter(r[u] for u,v in cot).values()))] += 1
    assert out, (n,es)
    return out

def oddcount(p):
    return sum(k%2 for k in p)

def xi(n,es):
    return min(map(oddcount,profiles(n,es)))

def delete(n,es,vs):
    ids = {v:i for i,v in enumerate(v for v in range(n) if v not in vs)}
    return len(ids), [(ids[u],ids[v]) for u,v in es if u in ids and v in ids]

def centers(n,es):
    mult = Counter(tuple(sorted(e)) for e in es)
    adj = [Counter() for _ in range(n)]
    for u,v in es:
        adj[u][v] += 1
        adj[v][u] += 1
    out = {}
    for x in range(n):
        if len(adj[x]) != 3 or sum(adj[x].values()) != 3 or x in adj[x]:
            continue
        arms = []
        for a in adj[x]:
            bs = [b for b,k in adj[a].items() if k==2 and b!=a]
            if len(bs) != 1:
                break
            arms.append((a,bs[0]))
        if len(arms)==3 and len({x,*[v for pair in arms for v in pair]})==7:
            out[x] = arms
    return out,adj,mult

def check(n,es):
    ps = profiles(n,es)
    od = min((oddcount(p)-1 for p in ps if any(k>=3 and k%2 for k in p)), default=inf)
    ev = min((oddcount(p)+1 for p in ps if any(k>=4 and not k%2 for k in p)), default=inf)
    cs,adj,mult = centers(n,es)
    ex = {tuple(sorted((x,a))):x for x,arms in cs.items() for a,b in arms}
    good = {}
    for u,v in mult:
        if u==v or mult[u,v]!=1 or sum(adj[u].values())!=3 or sum(adj[v].values())!=3:
            continue
        if not connected(n,[e for e in es if tuple(sorted(e))!=(u,v)]):
            continue
        nh,eh = delete(n,es,{u,v})
        if connected(nh,eh):
            good[u,v] = xi(nh,eh)
    d = min(good.values(),default=inf)
    reg = min((val for pair,val in good.items() if pair not in ex),default=inf)
    ext = []
    for x,arms in cs.items():
        vs = {x,*[v for pair in arms for v in pair]}
        nh,eh = delete(n,es,vs)
        allowed = connected(nh,eh) and all(sum(k for v,k in adj[b].items() if v not in vs)==1 for a,b in arms)
        good_arms = [tuple(sorted((x,a))) for a,b in arms if tuple(sorted((x,a))) in good]
        assert len(good_arms)==(3 if allowed else 0), (n,es,x,good_arms,allowed)
        if allowed:
            z=xi(nh,eh)+2
            assert all(good[p]==z for p in good_arms)
            ext.append(z)
    assert d==min(od,ev), (n,es,ps,good,"two alternatives")
    assert reg==od, (n,es,ps,good,"regular pairs")
    assert d==min([od]+ext), (n,es,ps,good,"center alternative")
    return ps,good,od

def degree_ok(n,es):
    deg = [0]*n
    for u,v in es:
        deg[u]+=1;deg[v]+=1
    return max(deg,default=0)<=3

def census():
    ns=nm=0
    for n in range(1,7):
        edges=list(combinations(range(n),2))
        for mask in range(1<<len(edges)):
            es=[e for i,e in enumerate(edges) if mask>>i&1]
            if degree_ok(n,es) and connected(n,es):
                check(n,es); ns+=1
    for n in range(1,6):
        edges=list(combinations_with_replacement(range(n),2))
        # Recursive degree-bounded multiset enumeration.
        deg=[0]*n
        def rec(i,es):
            nonlocal nm
            if i==len(edges):
                if connected(n,es):
                    check(n,es);nm+=1
                return
            u,v=edges[i]
            cap=(3-deg[u])//2 if u==v else min(3-deg[u],3-deg[v])
            for k in range(cap+1):
                deg[u]+=k;deg[v]+=k
                rec(i+1,es+[(u,v)]*k)
                deg[u]-=k;deg[v]-=k
        rec(0,[])
    print("ALL connected simple through 6:",ns,"multigraphs through 5:",nm,flush=True)
    # Independent random labelled pairing samples, includes loops.
    rng=random.Random(47152)
    done=0
    for n in [6,8,10]:
        for _ in range(40):
            stubs=[v for v in range(n) for _ in range(3)]
            rng.shuffle(stubs)
            es=list(zip(stubs[::2],stubs[1::2]))
            if connected(n,es):
                check(n,es);done+=1
    print("Seeded connected cubic samples:",done,flush=True)

def expand(n,es):
    out=[]
    for i,(u,v) in enumerate(es):
        a,b=n+2*i,n+2*i+1
        out.extend([(u,a),(a,b),(a,b),(b,v)])
    return n+2*len(es),out

def main():
    n,es=expand(2,[(0,1)]*3)
    ps,good,od=check(n,es)
    assert ps==Counter({(1,2,2):102,(1,4):48})
    assert len(good)==6 and set(good.values())=={2} and od==inf
    print("Expanded dipole:", dict(ps),"good pairs",good,flush=True)
    census()
    print("PASS",flush=True)
if __name__=="__main__":
    main()
