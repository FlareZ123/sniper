#!/usr/bin/env python3
"""Finite dual maps for one inner hexagon, q=1,2,3 inner pentagons,
11 tiles total. H=0. Inner labels 0..q, boundary labels q+1..10.
Faces oriented counterclockwise, outer boundary likewise. Enumerate
only combinatorial candidates; impossible candidates may be retained.
"""
from itertools import product
from collections import Counter, defaultdict
import json
DIRECTIONS=((1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1))

def comps(n,k):
    if k==1:
        yield (n,);return
    for a in range(n+1):
        for b in comps(n-a,k-1):yield (a,)+b

def canonical(f):
    i=f.index(min(f));return f[i:]+f[:i]

def annuli(t,b,walk,inside,ears):
    """Interleave outer advances with exposed core boundary-walk steps.
    Then insert outer-only triangles (ears) on the exterior."""
    for counts in comps(b-ears,len(walk)):
        a=t;outer=list(range(t,t+b-ears));faces=list(inside)
        for j,(u,k) in enumerate(zip(walk,counts)):
            for _ in range(k):
                v=outer[(a-t+1)%len(outer)];faces.append((a,v,u));a=v
            faces.append((walk[(j+1)%len(walk)],u,a))
        assert a==t
        states=[(outer,faces)]
        for _ in range(ears):
            new=[]
            for oo,ff in states:
                for i,u in enumerate(oo):
                    v=oo[(i+1)%len(oo)];w=max(oo)+1
                    new.append((oo[:i+1]+[w]+oo[i+1:],ff+[(u,w,v)]))
            states=new
        for oo,ff in states:
            ren={a:a for a in range(t)}|{a:t+i for i,a in enumerate(oo)}
            yield tuple(sorted(canonical(tuple(ren[x] for x in f)) for f in ff))

def map_data(faces,t,b):
    n=t+b;outer=list(range(t,n));edgecount=Counter();adj=defaultdict(dict);inc=defaultdict(list)
    for j,f in enumerate(faces):
        if len(set(f))!=len(f):return
        for i,u in enumerate(f):
            v,w=f[(i+1)%len(f)],f[(i-1)%len(f)]
            if v in adj[u]:return
            adj[u][v]=(w,j);inc[u].append(j);edgecount[(u,v)]+=1
    edges=sorted({tuple(sorted(e)) for e in edgecount})
    border={(u,outer[(i+1)%b]) for i,u in enumerate(outer)}
    if any(edgecount[e]!=1 or edgecount[e[::-1]]!=0 for e in border):return
    for u,v in edges:
        if (u,v) not in border and (v,u) not in border:
            if edgecount[(u,v)]!=1 or edgecount[(v,u)]!=1:return
    if n-len(edges)+len(faces)!=1:return
    seqs=[];junctions=[]
    for u in range(n):
        if not adj[u]:return
        inner=u<t;start=next(iter(adj[u])) if inner else t+(u-t+1)%b
        stop=start if inner else t+(u-t-1)%b
        seq=[start];js=[]
        while True:
            if seq[-1] not in adj[u]:return
            v,j=adj[u][seq[-1]];js.append(j)
            if inner and v==stop:break
            if v in seq:return
            seq.append(v)
            if not inner and v==stop:break
        if len(js)!=len(adj[u]):return
        if len(seq)!=sum(u in e for e in edges):return
        seqs.append(seq);junctions.append(js)
    return edges,seqs,junctions,inc

def topologies(q):
    t=q+1;b=11-t
    if q==1:
        for ears in (1,2):
            yield from annuli(t,b,(0,1),(),ears)
        # One chord separating a wheel of H (6) from a wheel of Q (5).
        for a in range(b):
            for delta in (5,):
                wheel=[t+(a+i)%b for i in range(delta+1)]
                rest=[t+(a+delta+i)%b for i in range(b-delta+1)]
                ff=[]
                for v,ww in enumerate((wheel,rest)):
                    ff.extend((ww[i],ww[(i+1)%len(ww)],v) for i in range(len(ww)))
                yield tuple(sorted(canonical(f) for f in ff))
    elif q==2:
        # Core triangle, with zero or one exterior chord.
        for ears in (0,1):yield from annuli(t,b,(0,1,2),((0,1,2),),ears)
        # Two core edges, tree walk, no outer chords. H center or leaf.
        for walk in ((0,1,0,2),(1,0,1,2)):
            yield from annuli(t,b,walk,(),0)
    elif q==3:
        # Outer-accessible diamond, H on or off diagonal.
        for inside in (((0,1,2),(0,2,3)),((0,1,3),(1,2,3))):
            yield from annuli(t,b,(0,1,2,3),inside,0)
    else:raise ValueError(q)

def angle_choices(faces,t,b,md):
    edges,seqs,junctions,inc=md
    q=t-1;opts=[]
    quads=[j for j,f in enumerate(faces) if len(f)==4]
    if quads:
        if q!=2 or len(quads)!=1:return
        j=quads[0];f=faces[j]
        if 1 not in f or 2 not in f:return
        options=[((j,1,2),(j,2,2))]
    else:
        # Each interior pentagon has one acute at a T, with one flat
        # sector on a different child (inner or boundary).
        for u in range(1,t):
            opts.append([(j,v) for j in inc[u] for v in faces[j] if v!=u])
        options=(tuple(x for u,(j,v) in enumerate(ops,1) for x in ((j,u,2),(j,v,0)))
                 for ops in product(*opts) if len({j for j,v in ops})==q)
    for changes in options:
        flats=Counter(u for j,u,z in changes if z==0)
        if any(len(seqs[u])!=(6 if u==0 else 5)+flats[u] for u in range(t)):continue
        cs={u:4+flats[u]-len(seqs[u]) for u in range(t,t+b)}
        if any(not 0<=c<=2 for c in cs.values()) or sum(cs.values())!=6:continue
        yield changes,cs

def directed(faces,t,b,md,changes,cs):
    edges,seqs,junctions,inc=md;n=t+b;turn={(j,u):z for j,u,z in changes}
    local=[];vars_=[];keys=list(edges)
    for u in range(n):
        ds=[0]
        for j in junctions[u][:len(seqs[u])-1]:ds.append((ds[-1]+turn.get((j,u),1))%6)
        ks=[tuple(sorted((u,v))) for v in seqs[u]]
        if u<t:
            if (ds[-1]+turn.get((junctions[u][-1],u),1))%6:return
        else:
            for j in range(cs[u]+1):
                ds.append((ds[-1]+(2 if j==0 else 1))%6);key=(u,'out',j);keys.append(key);ks.append(key)
            if (ds[-1]+1)%6:return
        local.append(ds);vars_.append(ks)
    offsets=[None]*n;offsets[0]=0;stack=[0]
    while stack:
        u=stack.pop()
        for i,v in enumerate(seqs[u]):
            j=seqs[v].index(u);off=(offsets[u]+local[u][i]+3-local[v][j])%6
            if offsets[v] is None:offsets[v]=off;stack.append(v)
            elif offsets[v]!=off:return
    if any(o is None for o in offsets):return
    tiles=[[(keys.index(k),(d+offsets[u])%6) for k,d in zip(vars_[u],local[u])] for u in range(n)]
    for u in range(t,n):
        v=t+(u-t+1)%b
        if tiles[u][-1][1]!=tiles[v][len(seqs[v])][1]:return
    return {'q':t-1,'changes':changes,'faces':faces,'edges':edges,'seqs':seqs,'cs':cs,'keys':keys,'tiles':tiles}

def merge_triangles(faces,t):
    """Q,R share the core edge of the unique 4-way junction.
    A diagonal of that face can be a new inner-boundary edge."""
    around=defaultdict(list)
    for i,f in enumerate(faces):
        for j,u in enumerate(f):around[tuple(sorted((u,f[(j+1)%3])))].append(i)
    for (u,v),ij in around.items():
        if u not in (1,2) or v<t or len(ij)!=2:continue
        i,j=ij;f,g=faces[i],faces[j]
        if len(set(f+g))!=4 or not {1,2}<=set(f+g):continue
        if len([w for w in set(f+g) if w<t])!=2:continue
        border={}
        for ff in (f,g):
            for k,a in enumerate(ff):
                bb=ff[(k+1)%3]
                if {a,bb}=={u,v}:continue
                if a in border:break
                border[a]=bb
        if len(border)!=4:continue
        seq=[min(border)]
        for _ in range(3):seq.append(border[seq[-1]])
        if len(set(seq))!=4 or border[seq[-1]]!=seq[0]:continue
        # In a convex subdivision, the other opposite pair cannot
        # also have a positive-length adjacency elsewhere.
        if any(tuple(sorted((seq[k],seq[k+2]))) in around and set((seq[k],seq[k+2]))!={u,v} for k in (0,1)):continue
        yield tuple(sorted([ff for k,ff in enumerate(faces) if k not in ij]+[tuple(seq)]))

def cases(q,report=False):
    t=q+1;b=11-t;ts=set(topologies(q));stats=Counter();ds=set()
    if q==2:
        ts|={g for f in annuli(t,b,(0,1,2),((0,1,2),),0) for g in merge_triangles(f,t)}
    stats['raw_maps']=len(ts)
    for ff in sorted(ts):
        md=map_data(ff,t,b)
        if md is None:continue
        stats['valid_maps']+=1
        # Quick rejection: no core tile can have fewer than its true sides.
        if any(len(md[1][u])<(6 if u==0 else 5) or len(md[1][u])>(6 if u==0 else 5)+q for u in range(t)):continue
        stats['degree_maps']+=1
        for changes,cs in angle_choices(ff,t,b,md):
            stats['angle_choices']+=1
            cc=directed(ff,t,b,md,changes,cs)
            if cc is None:continue
            # Distinct labeled maps can give identical directed constraints.
            key=tuple(tuple(til) for til in cc['tiles'])
            if key in ds:continue
            ds.add(key);stats['directed_cases']+=1
            yield cc
    if report:print('q',q,dict(stats),flush=True)

if __name__=='__main__':
    import sys
    allcases=[]
    for q in map(int,sys.argv[1:] or [1,2,3]):allcases+=list(cases(q,True))
    for i,c in enumerate(allcases):c['id']=i
    json.dump(allcases,open('cases.json','w'))
