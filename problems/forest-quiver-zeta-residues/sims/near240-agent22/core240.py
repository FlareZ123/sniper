"""Exact enumeration of the generic A=240 mixed triple core geometries.
Assume all three light masses >= 2.  Coarse-positive tied light named y.
Fine remainder consists of three connected blocks, each mass two and
containing one tied attachment, and there is no internal zero mass.
Core edges are oriented; leaf edges and tied boundary arrows outgoing.
"""
from itertools import product, permutations
from collections import Counter
from math import prod
A=240;M=1089

def subsets2(n,weights,edges):
    s=[(i,) for i,w in enumerate(weights) if w==2]
    s += [tuple(sorted((i,j))) for i,j in edges if weights[i]==weights[j]==1]
    return list(map(frozenset,s))

def component_count(vertices,edges):
    return len(vertices)-sum(i in vertices and j in vertices for i,j in edges)

def get_cuts(weights,edges,slots):
    # Remove core edge, list tail-side vertices. Connector path from x to u.
    n=len(weights);x,y,z,u,v=slots
    res=[];connected=[]
    for i,j in edges:
        C={i};stack=[i]
        while stack:
            h=stack.pop()
            for a,b in edges:
                if (a,b)==(i,j):continue
                if a==h and b not in C:C.add(b);stack.append(b)
                if b==h and a not in C:C.add(a);stack.append(a)
        assert j not in C
        connected.append(C)
        if (x in C)==(u in C):continue
        bit=int(x not in C)
        if bit:C=set(range(n))-C
        mass=sum(weights[k] for k in C)+A*sum(k in C for k in (x,y,z))
        leaves=sum(k in C for k in slots)
        res.append((mass,leaves,bit))
    return tuple(sorted(res)),connected

def canonical(weights,edges,slots):
    # Avoid duplicates from different fine partitions. Tree rooted at x;
    # recursively encode each vertex's mass, terminal slots, children and
    # edge orientation away/towards root.  Distinct slots are labeled.
    def rec(i,p):
        ch=[]
        for a,b in edges:
            if a==i and b!=p:ch.append((1,rec(b,i)))
            if b==i and a!=p:ch.append((0,rec(a,i)))
        return (weights[i],tuple(k for k,t in enumerate(slots) if t==i),tuple(sorted(ch)))
    return rec(slots[0],-1)

def enumerate_cores():
    stats=Counter(); out={};targets=Counter()
    for split in product((0,1),repeat=3):
        # canonical vertices within each fine block: root 0 is tied attachment
        blocks=[];weights=[];owner=[];inside=[]
        for b,s in enumerate(split):
            k=len(weights);blocks.append(tuple(range(k,k+1+s)))
            weights += [1,1] if s else [2]; owner += [b]*(1+s)
            if s:inside.append((k,k+1))
        n=len(weights);x,y,z=(b[0] for b in blocks)
        for center in range(3):
            qedges=[(center,k) for k in range(3) if k!=center]
            for ep in product(*(product(blocks[a],blocks[b]) for a,b in qedges)):
                und=inside+list(ep);deg=Counter(t for e in und for t in e)
                S=subsets2(n,weights,und)
                UV=[(U,V) for U in S for V in S if x in U and y in V and U.isdisjoint(V)]
                if not UV:continue
                for u,v in product(range(n),repeat=2):
                    slots=(x,y,z,u,v)
                    if any(deg[i]+slots.count(i)<2 for i in range(n)):continue
                    # fine bad-zero hull must contain all fine core blocks;
                    # any end of quotient path must carry a light attachment.
                    if any(k not in (owner[y],owner[z],owner[v]) for k in range(3) if k!=center):continue
                    # eligible coarse block assignments and zero-component count
                    co=[]
                    for U,V in UV:
                        if u not in V:continue
                        Z=set(range(n))-(U|V)
                        nz=component_count(Z,und)+1+int(z not in Z)+int(v not in Z)
                        if nz not in (3,5):continue
                        co.append((U,V,Z))
                    if not co:continue
                    for qbits in product((0,1),repeat=2):
                        qe=[(a,b) if d else (b,a) for (a,b),d in zip(ep,qbits)]
                        o=Counter(owner[a] for a,b in qe);o[owner[u]]+=1;o[owner[v]]+=1
                        if any(o[b]%2 for b in range(3)):continue
                        for ibits in product((0,1),repeat=len(inside)):
                            edges=[(a,b) if d else (b,a) for (a,b),d in zip(inside,ibits)]+qe
                            # coarse face positive quotient outdegrees and zero orientation
                            ok=False
                            for U,V,Z in co:
                                if any(a in Z and b not in Z for a,b in edges):continue
                                du=sum(a in U and b not in U for a,b in edges)+int(z in U)+int(v in U)
                                dv=sum(a in V and b not in V for a,b in edges)+int(z in V)+int(v in V)+1
                                if du in (2,4) and dv in (2,4):ok=True;break
                            if not ok:continue
                            cuts,tail=get_cuts(weights,edges,slots)
                            # earlier outward cut to an untied leaf alone impossible
                            if any([k for k,t in enumerate(slots) if t not in C] in ([3],[4]) for C in tail):continue
                            stats['raw']+=1
                            key=canonical(weights,edges,slots)
                            if key in out:continue
                            out[key]=(tuple(weights),tuple(edges),slots,cuts)
                            targets[cuts]+=1;stats['vertices_'+str(n)]+=1
    return stats,out,targets
if __name__=='__main__':
    stats,out,targets=enumerate_cores()
    print(stats,'unique',len(out),'connector lists',len(targets))
    print('target lengths',Counter(len(t) for t in targets))
    for k,v in sorted(targets.items()):print(k,v)
