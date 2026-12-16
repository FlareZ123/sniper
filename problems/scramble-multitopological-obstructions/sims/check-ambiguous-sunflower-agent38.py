#!/usr/bin/env python3
"""Finite diagnostic for the stabilized-red-mask bypass and sunflower linkage lemmas.
No nonconstructive signature or Ramsey bound is tested here."""
from itertools import combinations
from random import Random

def bits(m):
    while m:
        b = m & -m
        yield b.bit_length()-1
        m ^= b

def transversal(left, r):
    # inclusion-minimal transversal; minimum cardinality is convenient
    return next(t for t in sorted(range(1,1<<r), key=lambda x:(x.bit_count(),x))
                if all(t & x for x in left))

def check_transversal():
    families = 0
    right_masks = 0
    for r in range(1,5):
        universe = range(1, 1<<r)
        for f in range(1,1<<len(universe)):
            left = [x for x in universe if f >> (x-1) & 1]
            t = transversal(left, r)
            y = (t & -t) | (((1<<r)-1)^t)
            assert all(x&t for x in left)
            for x in universe:
                if all(x&z for z in left):
                    assert x&y, (left,x,t,y)
                    right_masks += 1
            assert t.bit_count()+y.bit_count()==r+1
            families += 1
    return families,right_masks

def conn(mask, adj):
    if not mask: return False
    seen = mask & -mask
    todo = seen
    while todo:
        b=todo&-todo
        todo^=b
        add=adj[b.bit_length()-1]&mask&~seen
        todo|=add
        seen|=add
    return seen==mask

def connected_between(left,right,allowed,adj):
    seen=left&allowed
    todo=seen
    while todo:
        b=todo&-todo
        todo^=b
        add=adj[b.bit_length()-1]&allowed&~seen
        seen|=add
        todo|=add
    return bool(seen&right)

def min_sep(left,right,allowed,adj,k):
    for d in range(k):
        for ds in combinations(list(bits(allowed)),d):
            D=sum(1<<v for v in ds)
            if not connected_between(left,right,allowed^D,adj):
                return D
    return None

def exact_h_ge5(F,n):
    if n<5:return False
    for ds in combinations(range(n),4):
        D=sum(1<<v for v in ds)
        if all(D&e for e in F):
            return False
    return True

def trial(rng, c, t, red, force_linked=False):
    k=c-t
    assert k>=2 and 1<=red<=t
    m=rng.randint(3,5)  # number of sunflower cuts
    sizes=[max(3,t+k)]+[k if force_linked else rng.randint(1,k+1) for _ in range(m-1)]+[max(3,t+k)]
    # For exact hitting checks, keep vertex count modest.
    bounds=[0]
    for s in sizes:bounds.append(bounds[-1]+s)
    layers=[list(range(bounds[i],bounds[i+1])) for i in range(len(sizes))]
    layer_masks=[sum(1<<v for v in L) for L in layers]
    n=bounds[-1]
    ALL=(1<<n)-1
    # Occurrence identifiers are positions in edges.
    edges=[]
    for L in layers:
        for a,b in combinations(L,2):
            edges.extend([(a,b)]*3)
    bypass=[]
    for j in range(t):
        a,b=(layers[0][j],layers[-1][j]) if force_linked else (rng.choice(layers[0]),rng.choice(layers[-1]))
        bypass.append((a,b)); edges.append((a,b))
    petals=[]
    for i,(A,B) in enumerate(zip(layers,layers[1:])):
        p=[]
        for j in range(k):
            a,b=(A[(t+j) if i==0 else j],B[(t+j) if i==len(layers)-2 else j]) if force_linked else (rng.choice(A),rng.choice(B))
            p.append((a,b));edges.append((a,b))
        petals.append(p)
    adj=[0]*n
    for a,b in edges:
        adj[a]|=1<<b;adj[b]|=1<<a
    cuts=[(1<<bounds[i+1])-1 for i in range(m)]
    red_edges=bypass[:red]
    d=5-c
    def lm(E): return sum(1<<j for j,(a,b) in enumerate(red_edges) if E>>a&1)
    def rm(E): return sum(1<<j for j,(a,b) in enumerate(red_edges) if E>>b&1)
    def compatible(E,F):
        for U in cuts:
            if E&~U==0 and F&U==0 and (lm(E)&rm(F)).bit_count()<d:return False
            if F&~U==0 and E&U==0 and (lm(F)&rm(E)).bit_count()<d:return False
        return True
    F=[]
    # Choose asymmetric whole end families that jointly hit red edges.
    if force_linked and red==2 and d==1:
        F=[1<<red_edges[0][0],1<<red_edges[1][0],sum(1<<b for a,b in red_edges)]
    else:
        F=[sum(1<<a for a in set(a for a,b in red_edges)),sum(1<<b for b in set(b for a,b in red_edges))]
    if force_linked:
        for j in range(k):
            F.append(sum(1<<L[(t+j) if i in (0,len(layers)-1) else j] for i,L in enumerate(layers)))
    assert all(conn(E,adj) for E in F)
    assert all(compatible(E,G) for E,G in combinations(F,2))
    for _ in range(140):
        E=1<<rng.randrange(n)
        for _ in range(rng.randint(0,n)):
            N=0
            for v in bits(E):N|=adj[v]
            avail=N&~E
            if not avail:break
            E|=1<<rng.choice(list(bits(avail)))
        if E not in F and all(compatible(E,G) for G in F):F.append(E)
    masks=[(frozenset(lm(E) for E in F if E&~U==0),
            frozenset(rm(E) for E in F if E&U==0)) for U in cuts]
    # Check every constant-mask run of at least two cuts.
    H5=exact_h_ge5(F,n)
    stats=dict(runs=0,strips=0,nonlinked=0,linked=0,h5_strips=0,avoiding=0)
    i=0
    while i<m:
        j=i+1
        while j<m and masks[j]==masks[i]:j+=1
        if j-i>=2:
            L,R=masks[i]
            assert L and R
            assert all((x&y).bit_count()>=d for x in L for y in R)
            T=transversal(L,red)
            H=0
            for q,(a,b) in enumerate(bypass):
                if q>=red or T>>q&1:H|=1<<a
                else:H|=1<<b
            H|=1<<red_edges[(T&-T).bit_length()-1][1]
            assert H.bit_count()<=t+1
            avoid=[E for E in F if not E&H]
            assert all(E&cuts[i] and E&~cuts[j-1] for E in avoid)
            stats["runs"]+=1
            stats["avoiding"]+=len(avoid)
            for x in range(i,j-1):
                W=cuts[x+1]^cuts[x]
                a=sum(1<<v for v in set(b for a,b in petals[x]))
                b=sum(1<<v for v in set(a for a,b in petals[x+1]))
                for E in avoid:
                    assert connected_between(a,b,E&W,adj)
                D=min_sep(a,b,W,adj,k)
                stats["strips"]+=1
                if H5:stats["h5_strips"]+=1
                if D is None:stats["linked"]+=1
                else:
                    stats["nonlinked"]+=1
                    assert (H|D).bit_count()<=c
                    assert all(E&(H|D) for E in F)
                    assert not H5
        i=j
    return stats,H5

def main():
    a,b=check_transversal()
    rng=Random(3804)
    totals=dict(runs=0,strips=0,nonlinked=0,linked=0,h5_strips=0,avoiding=0)
    h5=0
    # c=4, t=1 or 2; 3EC rules out t=3 between nested cuts.
    for _ in range(300):
        t=rng.randint(1,2)
        r=rng.randint(1,t)
        s,ok=trial(rng,4,t,r)
        h5+=ok
        for key in totals:totals[key]+=s[key]
    for _ in range(40):
        t=rng.randint(1,2)
        # Each linked planted family has five pairwise disjoint core eggs.
        s,ok=trial(rng,4,t,t,True)
        assert ok
        h5+=ok
        for key in totals:totals[key]+=s[key]
    print(f"transversal families={a}, compatible right masks={b}")
    print(f"layered graphs=340, h>=5 families={h5}, "+", ".join(f"{k}={v}" for k,v in totals.items()))

if __name__=="__main__":main()
