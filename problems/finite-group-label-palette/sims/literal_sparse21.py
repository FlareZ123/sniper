#!/usr/bin/env python3
"""Literal simple-graph construction for the double-cap defect theorem."""
from sparse_transfer21 import nonseparating_masks, restore, components
from itertools import combinations, product


def family(b):
    assert b>=3 and b%2==1
    left=list(range(3)); right=list(range(3,3+b)); n0=3+b; n=n0+10
    core=[(u,v) for u in left for v in right]
    caps=[(u,v) for uv in core for u,v in [uv,uv]]
    for i in range(2):
        block=list(range(n0+5*i,n0+5*i+5))
        caps+=list(combinations(block,2))+[(right[0],v) for v in block[:3]]
    # Odd core degree and two private even reserve pairs in the blocks.
    wires=[(0,3),(1,2)]+list(zip(right[1::2],right[2::2]))
    wires += [(n0+3,n0+4),(n0+8,n0+9)]
    deg=[0]*n
    for u,v in caps+wires: deg[u]+=1; deg[v]+=1
    assert all(d%2 for d in deg) and sum(d//2 for d in deg)%2==1
    assert len(components(n,caps+wires))==1
    # Exterior bits zero, except one same-side wire toggles the aggregate.
    capbits=[None]*(2*len(core))+[0]*(len(caps)-2*len(core))
    wirebits=[0]*len(wires); wirebits[2]=1
    a=[(int(v in left)-deg[v]//2)%4 for v in range(n0)]
    r=[(deg[v]-a[v] if v in left else a[v])%4 for v in range(n0)]
    for (u,v),t in zip(wires,wirebits):
        for w in (u,v):
            if w<n0: r[w]=(r[w]-(1-t if w in left else t))%4
    assert sum(r)%4==2*len(core)%4
    # Nonseparating T-join in K_{3,b}: remove odd extra right vertices, then K3,3.
    odd=[x%2 for x in r]; p=[0]*len(core)
    idx={uv:i for i,uv in enumerate(core)}
    for v in right[3:]:
        if odd[v]: p[idx[0,v]]=1; odd[0]^=1
    base=[(u,v) for u in left for v in right[:3]]
    mask=nonseparating_masks(6,base)[sum(odd[v]<<v for v in range(6))]
    for i,uv in enumerate(base): p[idx[uv]]=mask>>i&1
    j=restore(n0,[(*uv,2) for uv in core],r,p)
    assert j is not None
    for i,k in enumerate(j): capbits[2*i:2*i+2]=[0]*k+[1]*(2-k)
    actual=[0]*n
    for (u,v),t in zip(caps+wires,capbits+wirebits): actual[u]+=t; actual[v]+=t
    R=[(d//2+t)%4 for d,t in zip(deg,actual)]
    assert R[:n0]==[int(v in left) for v in range(n0)]
    assert all(R[v]%2==0 for v in range(n0,n))
    # Expand all caps and wires to literal simple graph edges with labels 1,3.
    nextv=n; literal=[]; weights=[(d+2*t)%8 for d,t in zip(deg,actual)]
    for i,((u,v),t) in enumerate(zip(caps,capbits)):
        x,y,z,w=range(nextv,nextv+4); nextv+=4
        tr=x if i%2==0 else y
        fixed=[(u,x,t),(v,x,t)]; internal=[(x,y),(tr,z),(tr,w),(z,w)]
        for bits in product((0,1),repeat=4):
            es=fixed+[(*uv,k) for uv,k in zip(internal,bits)]
            ss={q:0 for q in (x,y,z,w)}
            for a0,b0,k in es:
                for q in (a0,b0):
                    if q in ss: ss[q]=(ss[q]+1+2*k)%8
            if all((ss[a0] if a0 in ss else weights[a0]) != (ss[b0] if b0 in ss else weights[b0]) for a0,b0,k in es):
                literal+=es; break
        else: raise AssertionError(('cap',i))
    for (u,v),t in zip(wires,wirebits):
        path=[u]+list(range(nextv,nextv+4))+[v]; nextv+=4
        literal += [(x,y,k) for (x,y),k in zip(zip(path,path[1:]),(t,0,1-t,1,t))]
    assert len({tuple(sorted((u,v))) for u,v,k in literal})==len(literal)
    D=[0]*nextv; S=[0]*nextv
    for u,v,k in literal:
        assert u!=v
        D[u]+=1; D[v]+=1; S[u]=(S[u]+1+2*k)%8; S[v]=(S[v]+1+2*k)%8
    assert all(S[u]!=S[v] for u,v,k in literal)
    assert sum(d//2 for d in D)%2==1
    H=[(u,v) for u,v,k in literal if D[u]%2==D[v]%2]
    comps=components(nextv,H); assert all(len(c)%2==0 for c in comps)
    adj=[[] for _ in D]
    for u,v in H: adj[u].append(v); adj[v].append(u)
    c0={}
    for C in comps:
        order=[C[0]]; c0[C[0]]=0
        for v in order:
            for u in adj[v]:
                if u not in c0: c0[u]=1-c0[v]; order.append(u)
                assert c0[u]!=c0[v]
    assert sum(c0.values())%2==0
    return nextv,len(literal)

if __name__=='__main__':
    total=0
    for b in range(3,102,2):
        n,m=family(b); total+=m
    print('50 literal parity-bad elementary-feasible graphs,',total,'proper comparisons')
