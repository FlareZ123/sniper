#!/usr/bin/env python3
"""Exact domination DP for 3 common core pairs + 4 edge-paired prefix tries.
Independent of the counting proof. Standard library only.
"""
from itertools import product
from functools import lru_cache

INF=10**30

# Each edge group is (prefix x, prefix x with last bit changed).
GROUPS=[(x,x|1) for x in range(0,8,2)]

def endpoints(x):
    return sum(1 << (2*i+((x>>i)&1)) for i in range(3))

@lru_cache(None)
def subtree(depth, covered):
    """covered: bit mask of core prefixes whose leaves already have a
    selected neighbor. Result[active] = exact min local size, active records
    which copies have at least one selected leaf. Each bottom leaf has two
    copies, no edges between copies. Internal pair endpoints only have mate
    and descendant-leaf neighbors. External coverage of leaves can only come
    from selected core or ancestor endpoints, never from selected leaves.
    """
    if depth==0:
        return tuple(a.bit_count() if (a|covered)==3 else INF for a in range(4))
    out=[INF]*4
    for mask in range(4):
        left=subtree(depth-1,3 if mask&1 else covered)
        right=subtree(depth-1,3 if mask&2 else covered)
        for a,b in product(range(4),repeat=2):
            if mask==0 and (a==0 or b==0):
                continue
            out[a|b]=min(out[a|b],mask.bit_count()+left[a]+right[b])
    return tuple(out)

def gamma(k):
    assert k>=4
    best=INF
    witnesses=[]
    for mask in range(64):
        c=mask.bit_count()
        missing=0
        for i in range(3):
            bits=3<<(2*i)
            if mask&bits==0: missing|=bits
        dp={0:c}
        for x,y in GROUPS:
            ex,ey=endpoints(x),endpoints(y)
            covered=bool(mask&ex)+2*bool(mask&ey)
            nd={}
            for old,cost in dp.items():
                for active,v in enumerate(subtree(k-3,covered)):
                    if v>=INF:continue
                    new=old|(ex if active&1 else 0)|(ey if active&2 else 0)
                    nd[new]=min(nd.get(new,INF),cost+v)
            dp=nd
        val=min((v for a,v in dp.items() if a&missing==missing),default=INF)
        if val<best:
            best=val;witnesses=[mask]
        elif val==best:witnesses.append(mask)
    return best,witnesses

def construct(k):
    pairs=[('core',i) for i in range(3)]
    pairs += [('suffix',g,d,p) for g in range(4) for d in range(k-3) for p in range(1<<d)]
    idx={p:i for i,p in enumerate(pairs)}
    m=len(pairs)
    leaf_neigh=[]
    for x in range(8):
        for y in range(1<<(k-3)):
            nb=[2*idx[('core',i)]+((x>>i)&1) for i in range(3)]
            for d in range(k-3):
                b=(y>>(k-4-d))&1
                prefix=y>>(k-3-d) if d else 0
                nb.append(2*idx[('suffix',x//2,d,prefix)]+b)
            leaf_neigh.append(nb)
    colors=[1+i for i in range(3)]+[4+p[2] for p in pairs[3:]]
    assert all(len(set(ns))==k and {colors[v//2] for v in ns}==set(range(1,k+1)) for ns in leaf_neigh)
    assert all(any(v in ns for ns in leaf_neigh) for v in range(2*m))
    return m,len(leaf_neigh),m+sum(map(len,leaf_neigh))

if __name__=='__main__':
    for k in range(4,13):
        m=2**(k-1)-1
        g,w=gamma(k)
        assert g==m+1,(k,g,m)
        assert construct(k)==(m,2**k,m+k*2**k)
        print(f'k={k} m={m} n={2*m+2**k} e={m+k*2**k} gamma={g} rainbow={2*m} optimal_core_masks={len(w)}')
    print('PASS: exact domination DP, independent construction and canonical-label checks')
