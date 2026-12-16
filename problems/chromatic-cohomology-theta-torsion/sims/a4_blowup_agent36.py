#!/usr/bin/env python3
"""Exact A4 homogeneous-blowup and clique-sum formulas.
Every rank is over GF(2); optional graph atlas checks use NetworkX.
The all-size theorem is analytic; tests compare compressed blocks with
literal four-set incidence of the expanded graph, not with one another only.
"""
from itertools import combinations, combinations_with_replacement, product
from math import comb
from random import Random
import argparse
from a4_square_rank_agent36 import rank, pairs, graph_from_mask, components, statistics


def triangles(n,E):
    return {t for t in combinations(range(n),3) if all(e in E for e in combinations(t,2))}


def b4(n,E):
    T=triangles(n,E)
    Q=[q for q in combinations(range(n),4) if any(t in T for t in combinations(q,3))]
    ix={t:i for i,t in enumerate(combinations(range(n),3))}
    return len(Q)-rank(sum(1<<ix[t] for t in combinations(q,3) if t not in T) for q in Q)


def is_tri(s,E,C):
    return len(s)==3 and all((u in C if u==v else tuple(sorted((u,v))) in E)
                             for u,v in combinations(s,2))


def has_tri(s,E,C):
    return any(is_tri(t,E,C) for t in combinations(s,3))


def literal_block(n,E,C,gamma):
    k=len(gamma)
    cols=[s for s in combinations(range(n),4-k) if has_tri(gamma+s,E,C)]
    if k==4:return len(cols)
    rows=[r for r in combinations(range(n),3-k) if not is_tri(gamma+r,E,C)]
    ix={r:i for i,r in enumerate(rows)}
    return len(cols)-rank(sum(1<<ix[r] for r in combinations(s,len(s)-1) if r in ix) for s in cols)


def compressed_block(n,E,C,gamma):
    k=len(gamma)
    if k==0:return b4(n,E)
    if k==4:return int(has_tri(gamma,E,C))
    if k==3:
        m=sum(has_tri(gamma+(i,),E,C) for i in range(n))
        return m if is_tri(gamma,E,C) else max(0,m-1)
    if k==2:
        edges={s for s in pairs(n) if has_tri(gamma+s,E,C)}
        removed={i for i in range(n) if is_tri(gamma+(i,),E,C)}
        groups=components(n,edges)[1]
        # All singleton isolated allowed rows cancel with a component term.
        return len(edges)-(n-len(removed))+sum(not (set(c)&removed) for c in groups)
    (i,)=gamma
    L={s for s in pairs(n) if is_tri((i,)+s,E,C)}
    groups=components(n,L)[1]
    g={v:k for k,c in enumerate(groups) for v in c}
    c=len(groups)
    T=triangles(n,E)
    Q={tuple(sorted(g[v] for v in t)) for t in T if len({g[v] for v in t})==3}
    ix={s:j for j,s in enumerate(pairs(c))}
    rt=rank(sum(1<<ix[s] for s in combinations(t,2)) for t in Q)
    cols=sum(has_tri((i,)+s,E,C) for s in combinations(range(n),3))
    return cols-(comb(n,2)-len(L)-comb(c,2))-rt


def expand(n,E,a,C):
    labels=[i for i,k in enumerate(a) for _ in range(k)]
    F={(u,v) for u,v in pairs(len(labels))
       if (labels[u] in C if labels[u]==labels[v] else (labels[u],labels[v]) in E)}
    return len(labels),F


def eval_poly(n,E,a,C=frozenset(),check_blocks=False):
    value=0
    for k in range(5):
        for gamma in combinations_with_replacement(range(n),k):
            mult=1
            for i in set(gamma):
                j=gamma.count(i)
                mult*=comb(a[i]-1,j) if a[i]-1>=j else 0
            # Block checks can test coefficients even when actual size is small.
            if mult or check_blocks:
                c=compressed_block(n,E,C,gamma)
                assert c>=0
                if check_blocks:assert c==literal_block(n,E,C,gamma),(n,E,C,gamma,c)
                value+=mult*c
    return value


def q4(n,E):
    T=triangles(n,E)
    return sum(any(t in T for t in combinations(q,3)) for q in combinations(range(n),4))


def local_q(n,E,v):
    return sum(has_tri((v,)+s,E,set()) for s in combinations((i for i in range(n) if i!=v),3))


def remove(n,E,v):
    m={w:j for j,w in enumerate(w for w in range(n) if w!=v)}
    return {(m[u],m[w]) for u,w in E if v not in (u,w)}


def check_clique_sums(rng,num):
    for _ in range(num):
        s=rng.randrange(5);a=rng.randrange(s+1,s+7);b=rng.randrange(s+1,s+7);n=a+b-s
        S=set(combinations(range(s),2))
        E=graph_from_mask(a,rng.randrange(1<<comb(a,2)))|S
        F=graph_from_mask(b,rng.randrange(1<<comb(b,2)))|S
        mp=lambda v:v if v<s else v+a-s
        G=E|{(mp(u),mp(v)) for u,v in F}
        A=statistics(a,E);B=statistics(b,F);z=comb(s-1,3) if s>=4 else 0
        C=sum(comb(max(0,sum(tuple(sorted((u,w))) in G and tuple(sorted((v,w))) in G
                             for w in range(s))-1),2)
              for u in range(s,a) for v in range(a,n))
        p=A['b4']+B['b4']-comb(s,4)+(b-s)*(A['z2']-z)+(a-s)*(B['z2']-z)-C
        assert b4(n,G)==p,(s,a,b,p,b4(n,G))
    print('clique sums',num,'PASS',flush=True)


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--seeded',type=int,default=800)
    ap.add_argument('--atlas',action='store_true')
    a=ap.parse_args()
    rng=Random(360613)
    count=0
    for n in range(1,5):
        for mask in range(1<<comb(n,2)):
            E=graph_from_mask(n,mask)
            for weights in product((1,2),repeat=n):
                val=eval_poly(n,E,weights,check_blocks=all(x==1 for x in weights))
                assert val==b4(*expand(n,E,weights,set())),(n,E,weights,val)
                count+=1
    print('exhaustive independent blowups',count,'PASS',flush=True)
    for _ in range(a.seeded):
        n=rng.randrange(1,8)
        E=graph_from_mask(n,rng.randrange(1<<comb(n,2)))
        weights=[rng.randrange(1,4) for _ in range(n)]
        for C in (set(),{i for i in range(n) if rng.randrange(2)}):
            val=eval_poly(n,E,weights,C,check_blocks=True)
            assert val==b4(*expand(n,E,weights,C)),(n,E,weights,C,val)
        # Exact false-twin increment and both one-vertex bounds.
        i=rng.randrange(n)
        base=b4(n,E)
        ww=[1]*n;ww[i]=2
        mm,FF=expand(n,E,ww,set())
        inc=b4(mm,FF)-base
        assert inc==compressed_block(n,E,set(),(i,))
        assert inc>=q4(mm,FF)-q4(n,E)-comb(n,2)
        v=rng.randrange(n)
        old=b4(n-1,remove(n,E,v))
        assert 0<=base-old<=local_q(n,E,v)
    print('seeded independent/mixed blowups and marginal tests',2*a.seeded,'PASS',flush=True)
    check_clique_sums(Random(360702),1200)
    # Naive single nonedge symmetrization can decrease b4 in both directions.
    E={(u,v) for u in (0,1) for v in range(2,6)}|{(2,5),(3,4)}
    def clone(u,v):
        F=E.copy()
        for w in range(6):
            if w in (u,v):continue
            p=tuple(sorted((v,w)))
            if tuple(sorted((u,w))) in E:F.add(p)
            else:F.discard(p)
        return F
    assert b4(6,E)==1 and b4(6,clone(2,3))==b4(6,clone(3,2))==0
    print('two-way symmetrization obstruction PASS',flush=True)
    if a.atlas:
        import networkx as nx
        stats={}
        for G in nx.graph_atlas_g():
            n=len(G)
            if n==0:continue
            E={tuple(sorted(e)) for e in G.edges()}
            if any(all(e in E for e in combinations(q,2)) for q in combinations(range(n),4)):continue
            val=b4(n,E)
            if n not in stats or val>stats[n][0]:stats[n]=[val,[E]]
            elif val==stats[n][0]:stats[n][1].append(E)
        for n,(val,ext) in sorted(stats.items()):
            parts=[n//3+(j<n%3) for j in range(3)]
            expected=n*max(0,parts[0]-1)*max(0,parts[1]-1)*max(0,parts[2]-1)//2
            assert val==expected
            print('K4-free atlas',n,'maximum',val,'nonisomorphic maxima',len(ext),flush=True)
            if n>=6:assert len(ext)==1
        print('K4-free atlas PASS',flush=True)

if __name__=='__main__':main()
