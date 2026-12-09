from itertools import combinations
import random

def quotient(adj, blocks):
    owner={v:i for i,B in enumerate(blocks) for v in B}
    q=[set() for _ in blocks]
    for i,B in enumerate(blocks):
        for v in B:
            q[i].update(owner[w] for w in adj[v] if owner[w]!=i)
    return q

def product(g,h):
    n=len(h)
    return [{j*n+b for j in g[a]}|{a*n+j for j in h[b]} for a in range(len(g)) for b in range(n)]

def cds(a, S):
    if not S:return False
    if set().union(*(a[v]|{v} for v in S))!=set(range(len(a))):return False
    seen={next(iter(S))}; todo=list(seen)
    while todo:
        v=todo.pop()
        for w in (a[v]&S)-seen:seen.add(w);todo.append(w)
    return seen==S

def count_case(h, blocks, nblocks, mblocks, gs, cyclic_symmetry=False):
    q=quotient(h,blocks); k=quotient(h,nblocks); ms=[quotient(h,b) for b in mblocks]
    owner={v:i for i,B in enumerate(blocks) for v in B}
    maps=[[owner[next(iter(B))] for B in bs] for bs in [blocks,nblocks,*mblocks]]
    assert all(len({owner[v] for v in B})==1 for bs in [nblocks,*mblocks] for B in bs)
    count=0
    for g in gs:
        graphs=[product(g,j) for j in [h,k,*ms]]
        hmap=[owner[v] for v in range(len(h))]
        vmaps=[hmap,*maps[1:]]
        truth=[]
        for mask in range(1<<(len(g)*len(q))):
            flags=[]
            for graph,mp in zip(graphs,vmaps):
                S={a*len(mp)+v for a in range(len(g)) for v,i in enumerate(mp) if mask>>(a*len(q)+i)&1}
                flags.append(cds(graph,S))
            assert flags[0]==flags[1]==all(flags[2:]), (mask,flags)
            truth.append(flags[0])
            count+=1
        if cyclic_symmetry:
            m=len(q)
            for mask,flag in enumerate(truth):
                rot=sum(1<<(a*m+(i+1)%m) for a in range(len(g)) for i in range(m) if mask>>(a*m+i)&1)
                assert flag==truth[rot], (mask,rot)
            for rows in range(1<<len(g)):
                full=sum(((1<<m)-1)<<(a*m) for a in range(len(g)) if rows>>a&1)
                assert truth[full]==cds(g,{a for a in range(len(g)) if rows>>a&1})
    return count

def cyclic(p,sizes):
    blocks=[]; total=0
    for s in sizes:blocks.append(set(range(total,total+s)));total+=s
    h=[set() for _ in range(total)]; off=[min(b) for b in blocks]
    for i,s in enumerate(sizes):
        j=(i+1)%len(sizes);d=int(j==0)
        for a in range(s):
            for b in range(sizes[j]):
                if (b-a-d)%min(s,sizes[j])==0:
                    u,v=off[i]+a,off[j]+b;h[u].add(v);h[v].add(u)
    nblocks=[{off[i]+j for j in range(r,s,p)} for i,s in enumerate(sizes) for r in range(p)]
    return h,blocks,nblocks,[nblocks]

def dihedral(seed):
    # (rotation, reflection), multiplication (a,b)(c,d)=(a+(-1)^b c,b+d)
    P=[(a,b) for a in range(4) for b in range(2)]
    def mul(x,y):return ((x[0]+(-1)**x[1]*y[0])%4,(x[1]+y[1])%2)
    def left_orbit(v, subgroup):
        i,x=divmod(v,8)
        return {8*i+P.index(mul(g,P[x])) for g in subgroup}
    def parts(subgroup):
        rest=set(range(24)); out=[]
        while rest:
            B=left_orbit(min(rest),subgroup);out.append(B);rest-=B
        return out
    h=[set() for _ in range(24)]; rng=random.Random(seed)
    for u,v in combinations(range(24),2):
        if rng.random()<0.025:
            i,x=divmod(u,8);j,y=divmod(v,8)
            for g in P:
                a=8*i+P.index(mul(g,P[x]));b=8*j+P.index(mul(g,P[y]));h[a].add(b);h[b].add(a)
    phi=[(0,0),(2,0)]
    maxima=[[g for g in P if (a*g[0]+b*g[1])%2==0] for a,b in [(1,0),(0,1),(1,1)]]
    return h,parts(P),parts(phi),[parts(m) for m in maxima]

gs=[[set()],[{1},{0}],[{1},{0,2},{1}],[{1,2},{0,2},{0,1}]]
counts=[]
for p,s in [(2,[2,4,16,16]),(2,[2,2,4,4,2,2,4,4]),(3,[3,9,9])]:
    c=cyclic(p,s); counts.append(count_case(*c,gs[:2] if len(s)>4 else gs,cyclic_symmetry=True))
# Include both connected and disconnected invariant graphs; lemma needs no ambient connectedness.
for seed in range(12):counts.append(count_case(*dihedral(seed),gs))
print(counts, sum(counts), 'PASS')
