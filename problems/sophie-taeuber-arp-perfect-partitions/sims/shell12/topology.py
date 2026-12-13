#!/usr/bin/env python3
"""General small outer-accessible core triangulations, 12 children.
H labels 0..h-1, P core labels h..t-1, boundary labels t..11.
Triangulate actual high-valence junctions, enumerate, then delete diagonals.
"""
from itertools import product,combinations,permutations
from collections import Counter,defaultdict
from base import comps,canonical,annuli,map_data,directed,DIRECTIONS
import time,json

def canon_core(walk,inside,h,t):
    # Relabel within the two tile types. Rotation of the walk is free.
    candidates=[]
    for hp in permutations(range(h)):
        for qp in permutations(range(h,t)):
            ren=hp+qp
            ww=tuple(ren[i] for i in walk)
            ff=tuple(sorted(canonical(tuple(ren[i] for i in f)) for f in inside))
            candidates.append((min(ww[i:]+ww[:i] for i in range(len(ww))),ff))
    return min(candidates)

def core_maps(h,q):
    t=h+q;raw=[]
    if t==2:raw.append(((0,1),()))
    if t==3:
        for v in range(t):
            a,b=[i for i in range(t) if i!=v];raw.append(((v,a,v,b),()))
        for cycle in ((0,1,2),(0,2,1)):raw.append((cycle,(cycle,)))
    if t==4:
        # triangle with one pendant edge (the only augmented e=4 core);
        # or triangulated quadrilateral (diamond).
        for leaf in range(t):
            for tri in permutations([i for i in range(t) if i!=leaf]):
                raw.append(((tri[0],leaf,tri[0],tri[1],tri[2]),(tri,)))
        for rest in permutations(range(1,t)):
            a,b,c,d=(0,)+rest
            raw += [((a,b,c,d),((a,b,c),(a,c,d))),((a,b,c,d),((a,b,d),(b,c,d)))]
    if t==5:
        # All pentagon triangulations have two diagonals from one fan vertex.
        for rest in permutations(range(1,t)):
            cycle=(0,)+rest
            for i in range(t):
                cc=cycle[i:]+cycle[:i];raw.append((cc,tuple((cc[0],cc[j],cc[j+1]) for j in range(1,4))))
    return sorted({canon_core(w,f,h,t) for w,f in raw})

def add_ears(t,b,outer,faces,ears):
    if ears==0:
        ren={i:i for i in range(t)}|{v:t+i for i,v in enumerate(outer)}
        yield tuple(sorted(canonical(tuple(ren[v] for v in f)) for f in faces));return
    for i,u in enumerate(outer):
        v=outer[(i+1)%len(outer)];w=max(outer)+1
        yield from add_ears(t,b,outer[:i+1]+[w]+outer[i+1:],faces+[(u,w,v)],ears-1)

def raw_triangulations(h,q,B=12):
    t=h+q;b=B-t;delta=B-h-9
    # A74: c'<=delta after triangulating high-degree faces for t>=3.
    for walk,inside in core_maps(h,q):
        a=3*t-6-(len(walk)+3*len(inside))//2 if t>=3 else 0
        # augmented core has a'<=a_actual and c' <= delta-a_actual <= delta-a'
        maxears=delta-a if t>=3 else B-9
        for ears in range(maxears+1):
            yield from annuli(t,b,walk,inside,ears)
    if t==2 and q==1 and h==1:
        # Disconnected wheels separated by a chord, with optional outer ears.
        # Exactly one T, so inner degree sum either 11 or 12.
        for flat in (None,0,1):
            dH=6+(flat==0);dQ=5+(flat==1);b0=dH+dQ-2;ears=b-b0
            if ears<0:continue
            outer=list(range(t,t+b0));wh=outer[:dH];wq=outer[dH-1:]+outer[:1]
            ff=[]
            for v,ww in enumerate((wh,wq)):
                ff.extend((ww[i],ww[(i+1)%len(ww)],v) for i in range(len(ww)))
            yield from add_ears(t,b,outer,ff,ears)
            # For a two-chord disconnected core the outer-only triangle may
            # be BETWEEN the two wheel disks, rather than a removable ear.
            if ears==1:
                for x in (outer[0],outer[dH-1]):
                    y=outer[dH-1] if x==outer[0] else outer[0]
                    w=max(outer)+1
                    # Insert w after x along the outer cycle; its successor
                    # belongs to one wheel, which must use w in place of x.
                    i=outer.index(x);succ=outer[(i+1)%b0]
                    side=0 if succ in wh and (x,succ)!=(wh[-1],wh[0]) else 1
                    new=[]
                    for f in ff:
                        new.append(tuple(w if v==x and side in f else v for v in f))
                    new.append((x,w,y))
                    yield from add_ears(t,b,outer[:i+1]+[w]+outer[i+1:],new,0)

def merge_one(faces,t,b):
    around=defaultdict(list)
    for i,f in enumerate(faces):
        for j,u in enumerate(f):around[tuple(sorted((u,f[(j+1)%len(f)])))].append(i)
    for e,ij in around.items():
        if len(ij)!=2:continue
        i,j=ij;f,g=faces[i],faces[j]
        if len(set(f+g))!=len(f)+len(g)-2:continue
        if len(f)+len(g)-2>5:continue
        border={}
        for ff in (f,g):
            for k,a in enumerate(ff):
                bb=ff[(k+1)%len(ff)]
                if {a,bb}==set(e):continue
                if a in border:break
                border[a]=bb
        n=len(f)+len(g)-2
        if len(border)!=n:continue
        seq=[min(border)]
        for _ in range(n-1):seq.append(border[seq[-1]])
        if len(set(seq))!=n or border[seq[-1]]!=seq[0]:continue
        # Other nonconsecutive pairs of a face cannot have an adjacency.
        if any(tuple(sorted((seq[k],seq[l]))) in around and set((seq[k],seq[l]))!=set(e)
               for k in range(n) for l in range(k+1,n) if (l-k)%n not in (1,n-1)):continue
        yield tuple(sorted([ff for k,ff in enumerate(faces) if k not in ij]+[tuple(seq)]))

def map_filter(ff,h,q,B):
    t=h+q;b=B-t;md=map_data(ff,t,b)
    if md is None:return
    edges,seqs,js,inc=md;d=sum(len(f)-3 for f in ff);F=q-2*d
    v=sum(len(seqs[u])-(6 if u<h else 5) for u in range(t))
    if F<0 or v>F or any(len(seqs[u])<(6 if u<h else 5) for u in range(t)):return
    if sum(max(0,len(seqs[u])-4) for u in range(t,B))>F-v:return
    # Every boundary tile has at least its two cycle neighbors. Inner splits
    # are counted exactly by degree; outer flats must make c in 0..2.
    return md

def angles(ff,h,q,B,md):
    t=h+q;b=B-t;edges,seqs,js,inc=md
    for ac in product(*(inc[u] for u in range(h,t))):
        af=defaultdict(set)
        for u,j in enumerate(ac,h):af[j].add(u)
        choices=[];good=True
        for j,f in enumerate(ff):
            need=len(af[j])-2*(len(f)-3)
            if not 0<=need<=len(f)-len(af[j]):good=False;break
            if need:choices.append((j,list(combinations([u for u in f if u not in af[j]],need))))
        if not good:continue
        for sel in product(*(ops for j,ops in choices)):
            changes=[(j,u,2) for u,j in enumerate(ac,h)];flats=Counter()
            for (j,ops),vs in zip(choices,sel):
                for u in vs:changes.append((j,u,0));flats[u]+=1
            if any(len(seqs[u])!=(6 if u<h else 5)+flats[u] for u in range(t)):continue
            cs={u:4+flats[u]-len(seqs[u]) for u in range(t,B)}
            if any(not 0<=c<=2 for c in cs.values()) or sum(cs.values())!=6:continue
            yield tuple(changes),cs

def cases(h,q,B=12,report=False):
    t=h+q;b=B-t;stats=Counter();ds=set();ts=set(raw_triangulations(h,q,B));stats['raw_triangulations']=len(ts)
    # Generate all actual maps by deleting exactly d artificial diagonals.
    # Prune triangulations whose core degree cannot accommodate true sides.
    valid=[]
    for ff in ts:
        md=map_data(ff,t,b)
        if md is None:continue
        if any(len(md[1][u])<(6 if u<h else 5) for u in range(t)):continue
        valid.append(ff)
    ts=set(valid);stats['tri_core_degree']=len(ts)
    allmaps=set(ts);level=ts
    for _ in range(q//2):
        level={g for ff in level for g in merge_one(ff,t,b)}
        # degree cannot increase on further deletion
        keep=[]
        for ff in level:
            md=map_data(ff,t,b)
            if md is None:continue
            if any(len(md[1][u])<(6 if u<h else 5) for u in range(t)):continue
            keep.append(ff)
        level=set(keep);allmaps|=level
    stats['allmaps']=len(allmaps)
    for ff in sorted(allmaps):
        md=map_filter(ff,h,q,B)
        if md is None:continue
        stats['degree_maps']+=1
        for changes,cs in angles(ff,h,q,B,md):
            stats['angle_choices']+=1
            cc=directed(ff,t,b,md,changes,cs)
            if cc is None:continue
            cc['h']=h;cc['q']=q;cc['B']=B
            key=tuple(tuple(til) for til in cc['tiles'])
            if key in ds:continue
            ds.add(key);stats['directed_cases']+=1
            yield cc
    if report:print('B,h,q',B,h,q,dict(stats),flush=True)

if __name__=='__main__':
    import sys
    h=int(sys.argv[1]);q=int(sys.argv[2]);B=int(sys.argv[3]) if len(sys.argv)>3 else 12
    cc=list(cases(h,q,B,True));json.dump(cc,open(f'cases_{B}_{h}_{q}.json','w'))
