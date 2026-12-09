#!/usr/bin/env python3
"""Exact integer checks: 6x7 minimum layers and 51-layer witness."""
from itertools import combinations, permutations
R=list(combinations(range(6),2))
C=list(combinations(range(7),2))
MASK=(1<<42)-1
BASE=(2631962429782,1985102109067,2572914617427,1351240477798,
      1330241774428,786928653546,3379289566757,3397698009741)
FIXED=3872107468586
EXTRA=3862891946725
P=(1,2,0,4,5,3); Q=(1,2,0,4,5,3,6)
U=(3,4,5,0,1,2); V=(3,4,5,0,1,2,6)
def transform(m,p,q):
    return sum(1<<(6*q[j]+p[i]) for i in range(6) for j in range(7)
               if (m>>(6*j+i))&1)
def twisted(m): return transform(m,U,V)^MASK
def footprints(m):
    out=set()
    for r,s in R:
        for j,k in C:
            vals={(m>>(6*c+i))&1 for c in (j,k) for i in (r,s)}
            if len(vals)==1: out.add((r,s,j,k,vals.pop()))
    return out
def witness():
    layers=[]
    for m in BASE:
        for _ in range(3):
            layers.extend((m,twisted(m)))
            m=transform(m,P,Q)
    assert transform(FIXED,P,Q)==FIXED
    layers.extend((FIXED,twisted(FIXED),EXTRA))
    assert len(layers)==len(set(layers))==51
    used=set()
    for m in layers:
        f=footprints(m)
        assert len(f)==12 and not used.intersection(f)
        used.update(f)
    assert len(used)==612
    return layers
def minimum_multisets():
    masks=[m for m in range(64) if m.bit_count()==3]
    counts=[0]*30
    increments=[]
    for m in masks:
        row=[]
        for k,(i,j) in enumerate(R):
            z=(m>>i)&1
            if z==(m>>j)&1: row.append(2*k+z)
        increments.append(row)
    out=set()
    def dfs(start,seq):
        if len(seq)==7:
            if all(x>=1 for x in counts): out.add(tuple(seq))
            return
        for i in range(start,len(masks)):
            inc=increments[i]
            if any(counts[k]==2 for k in inc): continue
            for k in inc: counts[k]+=1
            dfs(i,seq+[masks[i]])
            for k in inc: counts[k]-=1
    dfs(0,[])
    return out
def theoretical_sets():
    out=set()
    for plus in combinations(range(6),3):
        minus=tuple(i for i in range(6) if i not in plus)
        p=sum(1<<i for i in plus);q=63^p
        for perm in permutations(minus):
            for step in (1,2):
                cols=[p]+[(p^(1<<plus[i]))|(1<<perm[(i+step)%3]) for i in range(3)]
                cols += [(q^(1<<perm[i]))|(1<<plus[(i+step)%3]) for i in range(3)]
                out.add(tuple(sorted(cols)))
            cols=[q]+[(p^(1<<plus[i]))|(1<<perm[j]) for i in range(3) for j in range(3) if j!=i]
            out.add(tuple(sorted(cols)))
    return out
def extension_candidates(layers):
    used=set().union(*(footprints(m) for m in layers))
    allowed={}
    for j,k in C:
        bad=[(r,s,c) for r,s in R for c in (0,1) if (r,s,j,k,c) in used]
        for x in range(64):
            allowed[j,k,x]=sum(1<<y for y in range(64) if all(
                not ((x>>r&1)==(x>>s&1)==(y>>r&1)==(y>>s&1)==c)
                for r,s,c in bad))
        for y in range(64):
            allowed[k,j,y]=sum(1<<x for x in range(64) if allowed[j,k,x]>>y&1)
    result=[]
    def search(assign,domains):
        if not domains:
            result.append(sum(x<<(6*j) for j,x in assign.items()));return
        j=min(domains,key=lambda i:domains[i].bit_count())
        d=domains[j]
        while d:
            bit=d&-d;d^=bit;x=bit.bit_length()-1
            nxt={k:v&allowed[j,k,x] for k,v in domains.items() if k!=j}
            if all(nxt.values()): search({**assign,j:x},nxt)
    search({}, {j:(1<<64)-1 for j in range(7)})
    return sorted(result)
if __name__=='__main__':
    got=minimum_multisets();expected=theoretical_sets()
    assert got==expected and len(got)==360 and all(len(set(x))==7 for x in got)
    layers=witness()
    assert extension_candidates(layers[:-1])==[EXTRA]
    assert extension_candidates(layers)==[]
    print('PASS: 360 classified column multisets; 51 distinct minimum layers; 612 distinct colored slots; unique extension of 50-layer substack; none of 51-layer stack.')
