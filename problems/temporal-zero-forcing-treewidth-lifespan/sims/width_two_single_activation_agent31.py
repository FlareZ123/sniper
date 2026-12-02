#!/usr/bin/env python3
"""Exact diagnostics for single-activation, snapshot-degree-two width-two hardness."""
from itertools import combinations
from random import Random
from math import inf


def matching(n, edges):
    incident=[[i for i,e in enumerate(edges) if v in e] for v in range(n)]; own={}
    def aug(v,seen):
        for e in incident[v]:
            if e in seen:continue
            seen.add(e)
            if e not in own or aug(own[e],seen):own[e]=v;return True
        return False
    assert all(aug(v,set()) for v in range(n))
    return {v:e for e,v in own.items()}


def make(n, edges):
    designate=matching(n,edges)
    H=[('hub',v) for v in range(n)]; X=[('element',e) for e in range(len(edges))]
    P={(v,e):('port',v,e) for e,uv in enumerate(edges) for v in uv if designate[v]!=e}
    one={}
    for v in range(n):
        pp=[p for (w,e),p in P.items() if w==v];assert len(pp)==2
        for i,p in enumerate(pp,1):one[p]=i
    two={}
    for e,uv in enumerate(edges):
        pp=[P[v,e] for v in uv if (v,e) in P]
        if len(pp)==1:two[pp[0]]=3-one[pp[0]]
        elif one[pp[0]]!=one[pp[1]]:
            for p in pp:two[p]=3-one[p]
        else:two[pp[0]]=3-one[pp[0]];two[pp[1]]=3
    logical=[]
    logical += [(one[p],(H[v],p)) for (v,e),p in P.items()]
    logical += [(two[p],(p,X[e])) for (v,e),p in P.items()]
    logical += [(3,(H[v],X[designate[v]])) for v in range(n)]
    logical += [(6-one[p]-two[p],(p,)) for p in P.values()]
    leaves=H+list(P.values())+X
    colors={v:set() for v in leaves}
    for c,vs in logical:
        for v in vs:assert c not in colors[v];colors[v].add(c)
    assert all(len(colors[v])<=3 for v in leaves)
    C={1:('center',1),2:('center',2)}; private={}
    contacts=[]
    for i,(c,vs) in enumerate(logical):
        z=C[c] if c<=2 else ('private',i)
        contacts.append((z,vs))
        if c==3:private[z]=vs
    centers=list(C.values())+list(private)
    support={z:('support',z) for z in centers}
    rounds=[(z,(support[z],)) for z in centers]+contacts
    footprint={frozenset((z,v)) for z,vs in rounds for v in vs}
    assert len(footprint)==sum(len(vs) for z,vs in rounds)
    assert all(len(vs)<=2 for z,vs in rounds)
    # Explicit width-2 tree decomposition.
    bags=[set(C.values())]; parent=[-1]
    def add(b,p):bags.append(set(b));parent.append(p);return len(bags)-1
    for z in C.values():add((z,support[z]),0)
    used=set()
    for z,vs in private.items():
        if len(vs)==1:
            a=vs[0];b=add((C[1],C[2],a),0);b=add((a,z),b)
        else:
            a,x=vs;assert x[0]=='element' and a[0] in ('hub','port')
            c=next(iter(colors[x]-{3}));assert colors[x]=={3,c}
            b=add((C[1],C[2],a),0);b=add((C[c],a,z),b);add((C[c],z,x),b)
        add((z,support[z]),b);used.update(vs)
    for v in leaves:
        if v not in used:add((C[1],C[2],v),0)
    vertices=set(leaves+centers+list(support.values()))
    assert set.union(*bags)==vertices and max(map(len,bags))<=3
    for e in footprint:assert any(e<=b for b in bags)
    for v in vertices:
        containing={i for i,b in enumerate(bags) if v in b}
        assert sum(parent[i] in containing for i in containing)==len(containing)-1
    # Convert actual rounds to masks; centers may be initially white.
    nodes=leaves+centers+list(support.values()); ix={v:i for i,v in enumerate(nodes)}
    masks=[(1<<ix[z],sum(1<<ix[v] for v in vs)) for z,vs in rounds]
    witness={H[v]:v for v in range(n)};witness.update({p:v for (v,e),p in P.items()})
    witness.update({X[e]:uv[0] for e,uv in enumerate(edges)})
    return H,X,leaves,centers,support,masks,ix,witness


def run(masks, blue):
    for z,vs in masks:
        if blue&z:
            white=vs&~blue
            if white and white&(white-1)==0:blue|=white
        elif blue&vs:blue|=z
    return blue


def test(n,edges,rng,all_small=False):
    H,X,L,C,S,masks,ix,wit=make(n,edges); full=(1<<len(ix))-1
    cover=lambda b:all(b>>u&1 or b>>v&1 for u,v in edges)
    vc=min(b.bit_count() for b in range(1<<n) if cover(b));count=0
    base=sum(1<<ix[z] for z in C)
    for b in range(1<<n):
        if not cover(b):continue
        seeds=sum(1<<ix[H[v]] for v in range(n) if b>>v&1)
        assert run(masks,base|seeds)==full
        base2=sum(1<<ix[rng.choice((z,S[z]))] for z in C)
        assert run(masks,base2|seeds)==full;count+=2
    for z in C:
        # Even every other vertex seeded cannot recover the unseeded support.
        assert run(masks,full&~((1<<ix[z])|(1<<ix[S[z]])))!=full;count+=1
    if all_small:
        sets=range(1<<len(L))
    else:
        sets=[sum(1<<i for i in c) for k in range(vc+1) for c in combinations(range(len(L)),k)]
        sets += [rng.randrange(1<<len(L)) for _ in range(3000)]
    best=inf
    for b in sets:
        seeds=sum(1<<ix[L[i]] for i in range(len(L)) if b>>i&1)
        if run(masks,base|seeds)==full:
            out=0
            for i,v in enumerate(L):
                if b>>i&1:out|=1<<wit[v]
            assert cover(out);best=min(best,b.bit_count())
        count+=1
    assert best==vc
    return count,len(ix),len(C)


def main():
    rng=Random(3112026)
    K4=list(combinations(range(4),2));K33=[(u,v) for u in range(3) for v in range(3,6)]
    prism=[(0,1),(1,2),(0,2),(3,4),(4,5),(3,5),(0,3),(1,4),(2,5)]
    cube=[(u,v) for u in range(8) for v in range(u+1,8) if (u^v).bit_count()==1]
    total=0
    for n,E in [(4,K4),(6,K33),(6,prism),(8,cube)]:
        c,v,b=test(n,E,rng,n==4);total+=c;print('Cubic input',n,'actual vertices',v,'baseline',b,'checks',c,flush=True)
    print('Total width-two gadget exact checks:',total)

if __name__=='__main__':main()
