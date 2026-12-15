#!/usr/bin/env python3
"""Finite diagnostics of A11 parity entropy; exact integer geometry only."""
from collections import defaultdict, Counter
from itertools import product
import random

# Elementary triangles in a unit axial square. e1,e2 form angle 60.
def triangles(i,j):
    return (frozenset(((i,j),(i+1,j),(i,j+1))),
            frozenset(((i+1,j+1),(i+1,j),(i,j+1))))

def check_box(X,Y,p,c,enumerate_tilings=False):
    S=X+Y-c
    def inside(v):
        x,y=v
        return 0<=x<=X and 0<=y<=Y and p<=x+y<=S
    def interior(v):
        x,y=v
        return 0<x<X and 0<y<Y and p<x+y<S
    # Centroid inside unit-shaved open region, using triple coordinates.
    def core_triangle(tri):
        x=sum(v[0] for v in tri);y=sum(v[1] for v in tri)
        return 3<x<3*(X-1) and 3<y<3*(Y-1) and 3*(p+1)<x+y<3*(S-1)
    cells={}
    for i,j in product(range(X),range(Y)):
        t=tuple(u for u in triangles(i,j) if all(inside(v) for v in u))
        if t: cells[i,j]=t
    ts=[t for v in cells.values() for t in v]
    core={t for t in ts if core_triangle(t)}
    if not core: return None
    assert X>=3 and Y>=3 and S-p>=3
    full={k for k,v in cells.items() if len(v)==2}
    half={k for k,v in cells.items() if len(v)==1}
    assert all(p<=i+j<=S-2 for i,j in full)
    assert all(i+j in (p-1,S-1) for i,j in half)
    seed={(i,j) for i,j in full if 1<=i<=X-2 and 1<=j<=Y-2}
    assert all(any(t in core for t in cells[k]) for k in seed)
    # Independently saturate full-square propagation along interior shared edges.
    def verts(k): return set.union(*(set(t) for t in cells[k]))
    def neigh(k):
        i,j=k
        return [(i-1,j),(i+1,j),(i,j-1),(i,j+1)]
    forced=seed.copy()
    pending=list(seed)
    while pending:
        k=pending.pop()
        for l in neigh(k):
            if l in full and l not in forced:
                edge=verts(k)&verts(l)
                assert len(edge)==2
                if all(interior(v) for v in edge):
                    forced.add(l);pending.append(l)
    unforced=full-forced
    assert len(unforced)<=4, (X,Y,p,c,unforced)
    uncertain_half=set()
    for k in half:
        for l in neigh(k):
            if l in cells and len(verts(k)&verts(l))==2:
                assert l in full
                if l in unforced: uncertain_half.add(k)
    assert len(uncertain_half)<=4*len(unforced)
    uncertain={t for k in unforced|uncertain_half for t in cells[k]}
    assert len(uncertain)<=24
    if not enumerate_tilings:
        return len(unforced),len(uncertain),0,0

    # Enumerate *all* monomer-dimer tilings (no forced-cell pruning), then
    # retain exactly those whose interior sectors have the parity-contraction
    # patterns and whose core orientation is the chosen axial square.
    ids={t:k for k,t in enumerate(ts)}
    core_ids={ids[t] for t in core}
    n=len(ts)
    neighbors=[[] for _ in ts]
    for i in range(n):
        for j in range(i):
            if len(ts[i]&ts[j])==2:
                neighbors[i].append(j);neighbors[j].append(i)
    # Six rays at 60 degree steps (positive axial basis e1,e2).
    rays=[(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]
    rid={r:i for i,r in enumerate(rays)}
    sector={}
    for i,t in enumerate(ts):
        for v in t:
            ds=[rid[(w[0]-v[0],w[1]-v[1])] for w in t if w!=v]
            assert (ds[0]-ds[1])%6 in (1,5)
            sector[i,v]=ds[0] if (ds[1]-ds[0])%6==1 else ds[1]
    incident=defaultdict(list)
    for (i,v),d in sector.items():
        if interior(v): incident[v].append((d,i))
    for v,l in incident.items(): assert sorted(d for d,i in l)==list(range(6))
    orientation={}
    for i in range(n):
        for j in neighbors[i]:
            if j<i: continue
            shared=tuple(ts[i]&ts[j]); d=(shared[1][0]-shared[0][0],shared[1][1]-shared[0][1]); orientation[i,j]=rid[d]%3
    # A rhombus made by pairing across a diagonal e2-e1 has orientation 2.
    def pairori(i,j): return orientation[min(i,j),max(i,j)]
    partner=[-2]*n
    total=admissible=0
    def verify():
        nonlocal admissible
        for i in core_ids:
            j=partner[i]
            if j<0 or pairori(i,j)!=2: return
        for v,l in incident.items():
            seq=[]
            for d,i in sorted(l):
                j=partner[i]; lab=min(i,j) if j>=0 else i
                if seq and seq[-1][0]==lab: seq[-1][1]+=1
                else: seq.append([lab,1])
            if len(seq)>1 and seq[0][0]==seq[-1][0]:
                seq[0][1]+=seq.pop()[1]
            sizes=[k for i,k in seq]
            if sizes==[2,2,2]: pass
            elif sizes in ([1,2,1,2],[2,1,2,1]):
                ro={pairori(i,partner[i]) for i,k in seq if partner[i]>=0}
                if len(ro)!=1: return
            else: return
        admissible+=1
        for k in forced:
            i,j=map(ids.get,cells[k]);assert partner[i]==j and partner[j]==i
        for k in half-uncertain_half:
            i=ids[cells[k][0]];assert partner[i]==-1
    def dfs(mask):
        nonlocal total
        if not mask:
            total+=1;verify();return
        bit=mask&-mask;i=bit.bit_length()-1
        rest=mask^bit
        partner[i]=-1;dfs(rest)
        for j in neighbors[i]:
            if rest&(1<<j):
                partner[i]=j;partner[j]=i
                dfs(rest^(1<<j))
                partner[j]=-2
        partner[i]=-2
    dfs((1<<n)-1)
    return len(unforced),len(uncertain),total,admissible


def main():
    boxes=wide=total=admissible=0; maxima=[0,0]
    for X,Y in product(range(1,11),repeat=2):
        for p,c in product(range(min(X,Y)+1),repeat=2):
            if 2*X*Y-p*p-c*c<=0: continue
            boxes+=1
            ans=check_box(X,Y,p,c,2*X*Y-p*p-c*c<=18)
            if ans is None: continue
            wide+=1
            maxima=[max(a,b) for a,b in zip(maxima,ans[:2])]
            total+=ans[2];admissible+=ans[3]
    rng=random.Random(6198)
    for _ in range(1200):
        X,Y=rng.randint(3,60),rng.randint(3,60);m=min(X,Y)
        p,c=rng.randrange(m+1),rng.randrange(m+1)
        if 2*X*Y-p*p-c*c<=0:continue
        boxes+=1
        ans=check_box(X,Y,p,c)
        if ans is None:continue
        wide+=1
        maxima=[max(a,b) for a,b in zip(maxima,ans[:2])]
    assert admissible>0
    # Independent exhaustive residue checks for the nonparallel length and
    # same-side bridge obstructions, using no real geometric inequalities.
    for x,y,c,p in product(range(4),repeat=4):
        if (2*x*y-c*c-p*p)%2==0: assert c%2==p%2
    for a,b,p in product(range(4),repeat=3):
        if p%2==0: assert (a*a-b*b-p*p)%4!=2
    for a,b,c in product(range(4),repeat=3):
        assert not ((a*a-b*b)%4 in (1,2) and (b*b-c*c)%4 in (1,2))
    print(f'PASS {boxes} clipped boxes, {wide} with nonempty core; max uncertainty {maxima[0]} squares/{maxima[1]} elementary triangles')
    print(f'PASS {total} exhaustive small monomer-dimer tilings; {admissible} admissible with axial core orientation')
    print('PASS 384 residue triples/quadruples')

if __name__=='__main__':main()
