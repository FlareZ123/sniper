#!/usr/bin/env python3
"""Reproduce the explicit modulus-six constructions. Structural proof in triangular-extension-agent53.md."""
from collections import Counter
from itertools import product
from math import ceil
import argparse

def vector(r, *entries):
    a = [0] * r
    for i, x in entries:
        a[i] = (a[i] + x) % 6
    return tuple(a)

def base_sequence(transformed=True):
    r = 15
    out = []
    def put(c, *entries):
        out.extend([vector(r, *entries)] * c)
    for i in range(3):
        e, f = 4*i, 4*i+3
        put(1, (e,1),(e+1,1),(e+2,1),(f,4))
        put(3, (f,1))
        for j in range(3):
            put(2, (e+j,1))
            put(3, (e+j,1),(f,1))
    put(4, (12,1)); put(4, (13,1))
    put(1, (14,1),(3,-1),(7,-1),(11,-1),(12,-1),(13,-1))
    for i in range(3):
        for j in range(2):
            put(1, (14,1),(4*i+j,-1),(4*i+j+1,1),(4*i+3,-1),
                *([(12+i,3)] if i < 2 else []))
        if i < 2:
            put(2, (14,1),(12+i,2))
    if transformed:
        out = [tuple((x+a[14])%6 if j in (3,7,11) else x
                     for j,x in enumerate(a)) for a in out]
    assert len(out) == 76
    assert Counter(map(sum,out)) == (Counter({1:35,2:27,6:4,7:3,9:2,11:1,12:4}) if transformed
                                     else Counter({1:35,2:27,3:4,7:3,12:2,15:4,26:1}))
    return out

def check_sequence():
    support = Counter()
    for h,z,p1,q1,p2,q2,p3,q3 in product(range(2),range(4),range(3),range(4),range(3),range(4),range(3),range(4)):
        support[((h+p1+q1)%6,(h+p2+q2)%6,(h+p3+q3)%6,(4*h+z+q1+q2+q3)%6)] += 1
    assert support[(0,0,0,0)] == 1
    for eps,a,b in product(range(2),repeat=3):
        assert bool(support[(a,(b-a)%6,-b%6,(eps+a+b)%6)]) == ((a+b<=1) if not eps else (a==b))
    for eps in range(2):
        for c1,c2,c3,d1,d2 in product(range(3),range(3),range(3),range(3),range(3)):
            if any(not (c<=1 if not eps else c!=1) for c in (c1,c2,c3)): continue
            if any((-eps+3*c+2*d)%6==1 for c,d in ((c1,d1),(c2,d2))): continue
            assert eps+c1+c2+c3+d1+d2 != 6

class Graph:
    def __init__(self):
        self.side=[];self.edges=[]
    def vertices(self,n,side=0):
        start=len(self.side);self.side.extend([side]*n);return list(range(start,start+n))
    def edge(self,a,b):
        assert a!=b;self.edges.append(tuple(sorted((a,b))))
    def path(self,pts):
        for a,b in zip(pts,pts[1:]):self.edge(a,b)
    def stats(self,simple=False,bip=False):
        if simple:assert len(set(self.edges))==len(self.edges)
        if bip:assert all(self.side[a]!=self.side[b] for a,b in self.edges)
        return len(self.side),len(self.edges)

def seed(g):
    coord=g.vertices(6);w=g.vertices(1)[0]
    for i in range(6):
        for _ in range(5):
            x=g.vertices(1,1)[0]
            for y in coord+[w]:
                if y!=coord[i]:g.edge(x,y)
    assert g.stats(True,True)==(37,180)

def verify_term(g,start,coord,a,internal):
    deg=Counter(v for e in g.edges[start:] for v in e)
    assert all(deg[v]%6==x for v,x in zip(coord,a))
    assert all(deg[v]==6 for v in internal)
    if internal:
        assert len(g.edges)-start==5*len(internal)+1
    else:assert len(g.edges)-start==1

def triangular(t,bip):
    g=Graph();seed(g)
    S=base_sequence()
    for block in range(t):
        before=g.stats();oldA=[i for i,s in enumerate(g.side) if not s];oldB=[i for i,s in enumerate(g.side) if s]
        old=list(range(len(g.side)));coord=g.vertices(15)
        used=set();count=Counter();newcount=0
        for a in S:
            start=len(g.edges);support=[coord[j] for j,x in enumerate(a) for _ in range(x)]
            d=len(support);m=max(a);inside=[]
            if d==1:
                c=support[0];j=count[c];count[c]+=1
                g.edge(c,(oldB if bip else old)[j])
            elif d==2 and m==1 and not bip and tuple(support) not in used:
                used.add(tuple(support));g.edge(*support)
            elif bip:
                if m==1 and d<=6:
                    x=g.vertices(1,1)[0];inside=[x]
                    for y in support+oldA[:6-d]:g.edge(x,y)
                else:
                    b=max(m,ceil(d/5));assert 2<=b<=6
                    leaves=g.vertices(b,1);center=g.vertices(1,0)[0];inside=leaves+[center]
                    for x in leaves:g.edge(x,center)
                    for y in oldB[:6-b]:g.edge(center,y)
                    rows=[[] for _ in leaves]
                    for j,y in enumerate(support):rows[j%b].append(y)
                    for x,row in zip(leaves,rows):
                        assert len(set(row))==len(row)<=5
                        for y in row+oldA[:5-len(row)]:g.edge(x,y)
            else:
                s=max(m,ceil((d-2)/4),1);inside=g.vertices(s)
                labels=support+old[:4*s+2-d]
                rows=[[] for _ in inside]
                for j,y in enumerate(labels):rows[j%s].append(y)
                if s>1:
                    ends=[x for x,row in zip(inside,rows) if len(row)==5];assert len(ends)==2
                    g.path([ends[0]]+[x for x in inside if x not in ends]+[ends[1]])
                for x,row in zip(inside,rows):
                    assert len(set(row))==len(row)
                    for y in row:g.edge(x,y)
            verify_term(g,start,coord,a,inside);newcount+=len(inside)
        assert newcount==(96 if bip else 73)
        n,e=g.stats(True,bip);assert e-5*n==block+1-5
        assert n-before[0]==(111 if bip else 88)
    return g

def multigraph(t):
    S=base_sequence();f1=vector(15,(12,1));P=S.copy()
    for _ in range(4):P.remove(f1)
    seq=[((0,1),)]*5;r=1;root=0
    for _ in range(t):
        seq.remove(((root,1),))
        ix=list(range(r,r+14));ix.insert(12,root);r+=14
        seq.extend(tuple(sorted((ix[j],x) for j,x in enumerate(a) if x)) for a in P)
        root=ix[13]
    assert len(seq)==71*t+5 and r==14*t+1
    g=Graph();coord=g.vertices(r);w,x,y=g.vertices(3)
    for a,b,m in ((w,x,5),(w,y,5),(x,y,2)):
        for _ in range(m):g.edge(a,b)
    for a in seq:
        start=len(g.edges);labels=[coord[j] for j,x in a for _ in range(x)];d=len(labels);inside=[]
        if d==1:g.edge(labels[0],w)
        elif d==2 and labels[0]!=labels[1]:g.edge(*labels)
        else:
            s=max(1,ceil((d-2)/4));inside=g.vertices(s);g.path(inside)
            labels += [w]*(4*s+2-d)
            pos=0
            for i,v in enumerate(inside):
                k=6-(int(i>0)+int(i+1<s))
                for u in labels[pos:pos+k]:g.edge(v,u)
                pos+=k
            assert pos==len(labels)
        verify_term(g,start,coord,tuple(dict(a).get(j,0) for j in range(r)),inside)
    assert g.stats()==(43*t+4,216*t+17)
    return g

def main():
    p=argparse.ArgumentParser();p.add_argument('kind',choices=['multi','simple','bip']);p.add_argument('t',type=int);p.add_argument('--edges',action='store_true');args=p.parse_args()
    assert args.t>=1;check_sequence()
    g=multigraph(args.t) if args.kind=='multi' else triangular(args.t,args.kind=='bip')
    n,e=g.stats(args.kind!='multi',args.kind=='bip');print(f'{args.kind}: n={n}, e={e}, excess={e-5*n}')
    if args.edges:
        for a,b in g.edges:print(a,b)
if __name__=='__main__':main()
