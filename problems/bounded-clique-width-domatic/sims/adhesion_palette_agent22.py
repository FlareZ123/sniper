"""Exact diagnostics for both bounded-adhesion reserve constructions."""
from collections import Counter, defaultdict
from fractions import Fraction as F
import random


def subtract(a,b,k):
    for i,x in b.items():
        a[i]=a.get(i,0)-k*x
        if not a[i]: del a[i]


def sparse_null(columns):
    basis={}
    for v,col in columns.items():
        col={i:F(x) for i,x in col.items()};comb={v:F(1)}
        while col:
            p=min(col)
            if p not in basis:
                k=col[p];basis[p]=({i:x/k for i,x in col.items()},{i:x/k for i,x in comb.items()});break
            k=col[p];b,c=basis[p];subtract(col,b,k);subtract(comb,c,k)
        else:
            assert comb
            return comb
    raise AssertionError('no null direction')


def round_groups(weights, incidence, q, a):
    # Each group has integer demand, each occurrence contributes to <=a rows.
    x={(g,c):F(w,q) for g,w in weights.items() for c in range(q)}
    while True:
        live=[v for v,z in x.items() if 0<z<1]
        if not live: break
        counts=Counter((t,c) for g,c in live for t in incidence[g])
        active={r for r,z in counts.items() if z>2*a}
        cols={(g,c):{(0,g):1,**{(1,t,c):1 for t in incidence[g] if (t,c) in active}} for g,c in live}
        assert len({g for g,c in live})+len(active)<len(live)
        d=sparse_null(cols)
        step=min((1-x[v])/z if z>0 else -x[v]/z for v,z in d.items())
        for v,z in d.items(): x[v]+=step*z
    assert all(sum(x[g,c] for c in range(q))==w for g,w in weights.items())
    total=Counter();seen=Counter()
    for g,w in weights.items():
        for t in incidence[g]:
            total[t]+=w
            for c in range(q): seen[t,c]+=x[g,c]
    assert all(abs(seen[t,c]-F(w,q))<2*a for t,w in total.items() for c in range(q))
    return {g:[c for c in range(q) if x[g,c]==1] for g in weights}


def example(rng,s,n):
    bags=[];birth=[];edges=[]
    for t in range(n):
        prev=bags[rng.randrange(t)] if t else []
        A=rng.sample(prev,rng.randint(0,min(s,len(prev))))
        X=list(range(len(birth),len(birth)+rng.randint(1,3)))
        birth.extend([t]*len(X));edges.extend(set() for _ in X)
        for u in X:
            for v in A+X:
                if v<u and rng.random()<0.65:edges[u].add(v);edges[v].add(u)
        bags.append(A+X)
    W=[rng.randint(0,5) for _ in birth]
    return bags,birth,edges,W


def solve(bags,birth,edges,W,q,s,poly):
    V=[(v,i) for v,w in enumerate(W) for i in range(w)]
    blocks=defaultdict(list);old={}
    for u in V:
        v=u[0];blocks[birth[v]].append(u)
        old[u]=tuple(sorted(x for x in edges[v] if birth[x]<birth[v]))
        assert len(old[u])<=s
    colors={};groups={};inc={}
    if poly:
        for t,block in blocks.items():
            adj=defaultdict(list)
            for u in block:
                for v in old[u]:adj[v].append(u)
            reserve=set(u for L in adj.values() for u in L[:2*(s+1)*q])
            for u in sorted(reserve):
                g=len(groups);groups[g]=[u];inc[g]=[(0,v) for v in old[u]]+[(1,t)]
        a=s+1
    else:
        for t,block in blocks.items():
            by=defaultdict(list)
            for u in block:
                if old[u]:by[old[u]].append(u)
            for sig,L in by.items():
                if len(L)>=q:colors.update(zip(L[:q],range(q)))
                else:
                    g=len(groups);groups[g]=L;inc[g]=sig
        a=s
    if groups:
        rc=round_groups({g:len(L) for g,L in groups.items()},inc,q,a)
        for g,L in groups.items():colors.update(zip(L,rc[g]))
    # Local constant D=max quotient bag size: cyclic each remaining twin bag.
    for v,w in enumerate(W):
        R=[(v,i) for i in range(w) if (v,i) not in colors]
        colors.update((u,i%q) for i,u in enumerate(R))
    for v,w in enumerate(W):
        L=[(v,i) for i in range(w)];counts=Counter(colors[u] for u in L)
        for c in range(q):
            if len(counts)==min(q,w):break
            if c in counts:continue
            u=next(u for u in L if counts[colors[u]]>1)
            counts[colors[u]]-=1;counts[c]=1;colors[u]=c
        assert len(counts)==min(q,w)
    D=max(map(len,bags));B=(2*s*s+9*s+6) if poly else (2**s-1+5*s)
    for v in range(len(birth)):
        L=[u for u in V if u[0] in edges[v]];r=len({colors[u] for u in L})
        if r<q:
            assert len(L)<=(D+B)*r
            assert sum(birth[u[0]]<birth[v] for u in L)<=s*r
            assert sum(birth[u[0]]>birth[v] for u in L)<=(4*(s+1) if poly else 4*s)*r
    return len(birth)


if __name__=='__main__':
    rng=random.Random(22261203);checks=0
    for _ in range(120):
        s=rng.randint(1,4);q=rng.randint(2,5)
        e=example(rng,s,rng.randint(3,8))
        for poly in (False,True):checks+=solve(*e,q,s,poly)
    print('PASS: 240 weighted decomposition colorings;',checks,'target checks')
