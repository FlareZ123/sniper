#!/usr/bin/env python3
"""Finite exact regression of directed visibility; not a proof of rigidity."""
from collections import defaultdict, Counter
from itertools import product
import argparse
import random

DIR = ((1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1))

def add(a,b): return a[0]+b[0], a[1]+b[1]
def sub(a,b): return a[0]-b[0], a[1]-b[1]
def edge(a,b): return tuple(sorted((a,b)))
def rotate(a): return a[0]-a[1], a[0]
def signed_area(face): return sum(a[0]*b[1]-a[1]*b[0] for a,b in face)

def induced(vertices):
    return {edge(v,add(v,d)) for v in vertices for d in DIR[:3] if add(v,d) in vertices}

def geometry(vertices, edges):
    adj = {v:set() for v in vertices}
    for a,b in edges:
        adj[a].add(b); adj[b].add(a)
    reached={next(iter(vertices))}; todo=list(reached)
    while todo:
        for v in adj[todo.pop()]-reached:
            reached.add(v); todo.append(v)
    if reached!=vertices: return None
    triangles=[]
    for a in vertices:
        c=add(a,(1,1))
        for d in ((1,0),(0,1)):
            b=add(a,d)
            if edge(a,b) in edges and edge(b,c) in edges and edge(a,c) in edges:
                triangles.append((a,b,c))
    if len(triangles)!=len(edges)-len(vertices)+1: return None
    return adj,triangles

def outer(adj, triangles):
    succ={}
    for v,neigh in adj.items():
        ns=sorted(neigh,key=lambda w:DIR.index(sub(w,v)))
        for i,u in enumerate(ns): succ[u,v]=(v,ns[i-1])
    faces=[]
    while succ:
        start=next(iter(succ)); f=[]; e=start
        while True:
            f.append(e); e=succ.pop(e)
            if e==start: break
        faces.append(f)
    assert len(faces)==len(triangles)+1
    f=min(faces,key=signed_area)
    assert all(len(g)==3 and signed_area(g)==1 for g in faces if g is not f)
    walk=[(b,a) for a,b in reversed(f)]
    assert len(walk)+len(triangles)+2==2*len(adj)
    return walk

def runs(walk, mark):
    n=len(walk)
    cuts={i for i in range(n) if sub(*reversed(walk[i]))!=sub(*reversed(walk[i-1]))}
    if mark: cuts.update((j*n//6) for j in range(6))
    cuts=sorted(cuts); assert cuts
    out=[]
    for a,b in zip(cuts,cuts[1:]+[cuts[0]+n]):
        out.append((walk[a][0],walk[(b-1)%n][1],b-a))
    assert sum(l for _,_,l in out)==n
    return out

def cross(a,b,k):
    if not min(a[0],b[0])<=k<max(a[0],b[0]): return None
    dx=b[0]-a[0]; dy=b[1]-a[1]
    assert dy%dx==0
    return 2*a[1]+(2*k+1-2*a[0])*(dy//dx)

def literal_slice(edges,triangles,k):
    parts=[]
    for a,b in edges:
        y=cross(a,b,k)
        if y is not None: parts.append((y,y))
    for t in triangles:
        ys=[y for i in range(3) if (y:=cross(t[i],t[(i+1)%3],k)) is not None]
        if ys: assert len(ys)==2; parts.append((min(ys),max(ys)))
    out=[]
    for lo,hi in sorted(parts):
        if out and lo<=out[-1][1]: out[-1]=(out[-1][0],max(out[-1][1],hi))
        else: out.append((lo,hi))
    return out

def check_orientation(adj,edges,triangles,walk,mark,stats):
    rr=runs(walk,mark); life=defaultdict(list); cover=Counter()
    for k in range(min(v[0] for v in adj),max(v[0] for v in adj)):
        hits=[]
        for i,(a,b,l) in enumerate(rr):
            y=cross(a,b,k)
            if y is not None:
                hits.append((y,int(b[0]<a[0]),i)); cover[i]+=1
        hits.sort(); assert len(hits)%2==0
        pairs=[]
        for (lo,enter,i),(hi,leave,j) in zip(hits[::2],hits[1::2]):
            assert (enter,leave)==(0,1) and i!=j
            life[i,j].append(k); pairs.append((lo,hi))
        assert pairs==literal_slice(edges,triangles,k), (rr,k,pairs,literal_slice(edges,triangles,k))
    for i,(a,b,l) in enumerate(rr): assert cover[i]==abs(b[0]-a[0])
    vg={i:set() for i in range(len(rr))}
    for (i,j),ks in life.items():
        assert ks==list(range(ks[0],ks[-1]+1)), (rr,i,j,ks)
        assert len(ks)<=min(rr[i][2],rr[j][2])
        vg[i].add(j); vg[j].add(i)
        a,b,_=rr[i]; c,d,_=rr[j]
        if a[1]==b[1] and c[1]==d[1] and len(ks)>=2:
            lo,hi=a[1],c[1]; assert lo<=hi
            for x in range(ks[0]+1,ks[-1]+1):
                for y in range(lo,hi+1):
                    v=(x,y)
                    want={add(v,delta) for delta in DIR if lo<=y+delta[1]<=hi}
                    assert adj[v]==want,(v,lo,hi,adj[v],want,rr)
            stats['straight_rectangles']+=1
            if lo==hi: stats['bridge_rectangles']+=1
    # The proof needs 5-degeneracy; the disk construction even predicts 2.
    while vg:
        i=min(vg,key=lambda j:len(vg[j]))
        assert len(vg[i])<=2,(rr,life,vg)
        for j in vg.pop(i): vg[j].remove(i)
    stats['sweeps']+=1; stats['visibility_pairs']+=len(life)

def check(vertices,edges,stats):
    g=geometry(vertices,edges)
    if g is None: return False
    adj,triangles=g; walk=outer(adj,triangles)
    stats['graphs']+=1
    if not triangles: stats['trees']+=1
    if len({edge(*e) for e in walk})<len(walk): stats['graphs_with_bridge']+=1
    for _ in range(3):
        for mark in (False,True): check_orientation(adj,edges,triangles,walk,mark,stats)
        adj={rotate(v):{rotate(w) for w in neigh} for v,neigh in adj.items()}
        edges={edge(rotate(a),rotate(b)) for a,b in edges}
        triangles=[tuple(map(rotate,t)) for t in triangles]
        walk=[(rotate(a),rotate(b)) for a,b in walk]
    return True

def main():
    parser=argparse.ArgumentParser(); parser.add_argument('--size',type=int,default=4); parser.add_argument('--random',type=int,default=1000); args=parser.parse_args()
    stats=Counter(); sites=list(product(range(args.size),repeat=2))
    for bits in range(1,1<<len(sites)):
        if bits.bit_count()<2: continue
        vertices={v for i,v in enumerate(sites) if bits>>i&1}
        check(vertices,induced(vertices),stats)
    rng=random.Random(970215)
    for _ in range(args.random):
        # Random connected growth, then independently remove some edges.
        vertices={(0,0)}
        for i in range(rng.randrange(2,35)):
            vertices.add(add(rng.choice(sorted(vertices)),rng.choice(DIR)))
        edges=induced(vertices)
        edges={e for e in sorted(edges) if rng.random()>0.18}
        if check(vertices,edges,stats): stats['noninduced_random_accepted']+=1
    # Long bridge connected to two filled patches; mixed bridge/nonbridge runs.
    vertices={(x,y) for x in range(4) for y in range(4)} | {(x,0) for x in range(3,14)} | {(x,y) for x in range(13,17) for y in range(-3,1)}
    assert check(vertices,induced(vertices),stats)
    print(dict(sorted(stats.items())))
    print('PASS: exact slice union, interval lifetimes, 2-degeneracy and literal corridor neighbor sets')

if __name__=='__main__': main()
