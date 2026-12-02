#!/usr/bin/env python3
"""Independent finite diagnostic for the deficient-crossing-component theorem.
No external libraries. Exhaustive small weighted graphs and seeded larger cases.
The algorithmic theorem is analytic; this does not implement MSO model checking.
"""
from itertools import combinations, product
from random import Random
import json
from collections import Counter


def edge_list(n, weights):
    return [(u,v,w) for (u,v),w in zip(combinations(range(n),2),weights) if w]


def component_records(n, edges, colors):
    crossing = [(u,v,w) for u,v,w in edges if colors[u]!=colors[v]]
    adj = [set() for _ in range(n)]
    for u,v,w in crossing:
        adj[u].add(v); adj[v].add(u)
    seen=set(); records=[]
    for u in range(n):
        if u in seen or not adj[u]: continue
        C={u}; stack=[u]
        while stack:
            x=stack.pop()
            for y in adj[x]-C:
                C.add(y); stack.append(y)
        seen.update(C)
        W=sum(w for x,y,w in crossing if x in C)
        records.append((frozenset(C),W))
    return records


def global_defects(n, edges, cap):
    out=set()
    for col in product(range(3),repeat=n):
        for C,W in component_records(n,edges,col):
            if W<=cap and 2*W<3*len(C):
                out.add((C,W))
    return out


def local_defects(n,edges,cap):
    """Independent local characterization: constraints only in C and its neighbors."""
    out=set()
    adj=[set() for _ in range(n)]
    for u,v,w in edges: adj[u].add(v); adj[v].add(u)
    for size in range(2,min(n,cap+1)+1):
        for comb in combinations(range(n),size):
            C=set(comb)
            inner=[(u,v,w) for u,v,w in edges if u in C and v in C]
            if len(inner)<size-1: continue
            outside=[adj[z]&C for z in range(n) if z not in C and adj[z]&C]
            for vals in product(range(3),repeat=size-1):
                col=dict(zip(comb,(0,)+vals))
                if any(len({col[x] for x in N})>1 for N in outside): continue
                cross=[(u,v,w) for u,v,w in inner if col[u]!=col[v]]
                if len(cross)<size-1: continue
                W=sum(w for _,_,w in cross)
                if W>cap or 2*W>=3*size: continue
                seen={comb[0]}
                while True:
                    old=len(seen)
                    for u,v,w in cross:
                        if u in seen or v in seen: seen.update((u,v))
                    if len(seen)==old: break
                if seen==C: out.add((frozenset(C),W))
    return out


def marks(records):
    return set().union(*(C for C,_ in records)) if records else set()


def heavy_pattern_marks(n,edges,cap):
    adj=[set() for _ in range(n)]
    weights={}
    for u,v,w in edges:
        adj[u].add(v); adj[v].add(u); weights[u,v]=weights[v,u]=w
    Z=set()
    if cap>=2:
        for u,v,w in edges:
            if w==2 and not(adj[u]&adj[v]): Z.update((u,v))
    if cap>=4:
        for y in range(n):
            for x,z in combinations(adj[y],2):
                if weights[x,y]==weights[y,z]==2 and (adj[x]&adj[y])<={z} and (adj[y]&adj[z])<={x}:
                    Z.update((x,y,z))
    return Z


def matching_unit_pattern_check(n,edges,cap):
    for col in product(range(3),repeat=n):
        for C,W in component_records(n,edges,col):
            if W>cap or 2*W>=3*len(C): continue
            cross=[w for u,v,w in edges if u in C and v in C and col[u]!=col[v]]
            assert (len(C),sorted(cross)) in [(2,[1]),(3,[1,3]),(4,[1,1,3])],(n,edges,col,C,W,cross)


def boundary(n,edges,S):
    return sum(w for u,v,w in edges if (u in S)!=(v in S))


def blocker(n,edges,col):
    return sum(min(len(C),W) for C,W in component_records(n,edges,col))


def brute_blocker(n,edges,col):
    cross=[(u,v,w) for u,v,w in edges if col[u]!=col[v]]
    return min(mask.bit_count()+sum(w for u,v,w in cross if not((mask>>u&1) and (mask>>v&1))) for mask in range(1<<n))


def corner_checks(n,edges,k,Z,all_masks=True,rng=None):
    count=0; brute=0; proper=0
    cols=product(range(4),repeat=n) if all_masks else (tuple(rng.randrange(4) for _ in range(n)) for i in range(180))
    for col in cols:
        # 0=I, 1=X, 2=Y, 3=O
        if any(col[v] not in (0,3) for v in Z): continue
        I={v for v in range(n) if col[v]==0}; S=I|{v for v in range(n) if col[v]==1}; T=I|{v for v in range(n) if col[v]==2}
        a=boundary(n,edges,S)
        if a>=k or boundary(n,edges,T)!=a or boundary(n,edges,I)>a: continue
        p1=tuple(0 if x==0 else 1 if x==1 else 2 for x in col)
        p2=tuple(0 if x==0 else 1 if x==2 else 2 for x in col)
        B1=blocker(n,edges,p1); B2=blocker(n,edges,p2)
        assert min(B1,B2)<=a,(n,edges,k,Z,col,a,B1,B2)
        if len(set(col))==4: proper+=1
        count+=1
        if count<=5:
            assert B1==brute_blocker(n,edges,p1) and B2==brute_blocker(n,edges,p2)
            brute+=2
    return count,brute,proper


def radius(n,edges,S,r):
    adj=[set() for _ in range(n)]
    for u,v,w in edges: adj[u].add(v); adj[v].add(u)
    reached=set(S)
    for _ in range(r):
        reached |= set().union(*(adj[u] for u in reached)) if reached else set()
    return reached


def main():
    rng=Random(1202026); stats=Counter()
    def check(n,edges,k,checkcorners=False):
        cap=2*k-2
        gd=global_defects(n,edges,cap); ld=local_defects(n,edges,cap)
        assert gd==ld,(n,edges,k,gd^ld)
        Z=marks(gd);stats['graphs']+=1;stats['local_global_records']+=len(gd)
        if all(w>=2 for u,v,w in edges):
            assert heavy_pattern_marks(n,edges,cap)==Z
            stats['weight_two_pattern_graphs']+=1
        unit=[(u,v) for u,v,w in edges if w==1]
        if all(w!=2 for _,_,w in edges) and len({x for e in unit for x in e})==2*len(unit):
            matching_unit_pattern_check(n,edges,cap);stats['matching_unit_graphs']+=1
        if checkcorners:
            a,b,c=corner_checks(n,edges,k,Z,n<=5,rng)
            stats['corner_cases']+=a;stats['brute_blockers']+=b;stats['proper_four_color_corners']+=c
            # Independently remove 1--3 arbitrary bundles with budget b<k.
            if edges:
                F=rng.sample(edges,min(len(edges),rng.randint(1,3)))
                b=sum(w for _,_,w in F)
                if b<k:
                    H=[e for e in edges if e not in F]; g=k-b
                    ZH=marks(global_defects(n,H,2*g-2))
                    D={x for u,v,w in F for x in (u,v)}
                    limit=2 if all(w>=2 for _,_,w in edges) else 2*g-2
                    if all(w!=2 for _,_,w in edges) and len({x for e in unit for x in e})==2*len(unit): limit=min(limit,3)
                    assert ZH<=Z|radius(n,edges,D,limit),(n,edges,F,ZH,Z,limit)
                    a,b,c=corner_checks(n,H,g,ZH,n<=5,rng)
                    stats['residual_cases']+=1;stats['residual_corners']+=a;stats['brute_blockers']+=b;stats['proper_four_color_corners']+=c
    # Every weighted graph on up to four vertices with capacities 0..4.
    for n in range(2,5):
        for ws in product(range(5),repeat=n*(n-1)//2):
            es=edge_list(n,ws)
            deg=[sum(w for u,v,w in es if x in (u,v)) for x in range(n)]
            # Both a cutoff suppressing some defects and a cutoff covering every cheap-corner defect.
            k=max(2,max(deg,default=0)+2) if rng.randrange(3) else rng.randint(2,6)
            check(n,es,k,rng.randrange(24)==0)
    # Seeded larger general, all>=2, and matching-unit graphs.
    for _ in range(350):
        n=rng.randint(5,7); mode=rng.randrange(3)
        es=edge_list(n,[rng.choice([0,0,1,2,3,4,5] if mode==0 else [0,0,2,3,4,5]) for _ in combinations(range(n),2)])
        if mode==2:
            used=set(); tmp=[]
            for u,v,w in es:
                if u not in used and v not in used and rng.randrange(4)==0: w=1;used.update((u,v))
                elif w==2: w=3
                tmp.append((u,v,w))
            es=tmp
        k=max([sum(w for u,v,w in es if x in (u,v)) for x in range(n)]+[0])+2
        check(n,es,k,True)
    # Unit-supported triangles; two overlapping pages on shared weight-four base;
    # matching units with two heavy-three common-neighbor supports.
    examples=[(3,[(0,1,1),(0,2,4),(1,2,4)]),
              (4,[(0,1,4),(0,2,1),(1,2,4),(0,3,1),(1,3,4)]),
              (4,[(0,1,1),(0,2,3),(1,2,3),(0,3,3),(1,3,3)]),
              (3,[(0,1,2),(0,2,3),(1,2,3)])]
    for n,es in examples:
        check(n,es,20,True)
        assert not global_defects(n,es,38)
        stats['safe_motif_examples']+=1
    print(json.dumps(dict(sorted(stats.items())),sort_keys=True)); print('PASS')

if __name__=='__main__': main()
