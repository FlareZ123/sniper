#!/usr/bin/env python3
"""Unordered-edge extension: local nonmarker direction check, direct line-graph state audit."""
from collections import defaultdict
from fractions import Fraction
from rook_rare_markers import local

def construct(t,extra=0):
    blocks=[];off=0;ratio=Fraction(1)
    for b in range(1,t+1):
        M,target0,p,e0=local(b);mask=(1<<b)-1
        def target(z,M=M,target0=target0,b=b):
            w=target0(z)
            if w is None or z.bit_count()<(1 if b<=3 else 2):return None
            assert z^w not in M
            return w
        e=Fraction(sum(target(z) is not None for z in range(1<<b)),1<<b)
        assert e>=e0-Fraction(b+1,1<<b)
        ratio=p+(1-p-e/2)*ratio
        blocks.append((off,mask,M,target));off+=b
    k=off+extra; n=1<<k
    labels={}
    for w in range(1,n):
        labels[w]=w.bit_length()-1
        for off,mask,M,target in blocks:
            v=(w>>off)&mask
            if v in M:labels[w]=off+M[v]
    spaces=[]
    for z in range(n):
        gens=[]
        for off,mask,M,target in blocks:
            v=(z>>off)&mask
            if v in M:gens=[]
            else:
                w=target(v)
                if w is not None:gens.append((v^w)<<off)
        W={0}
        for d in gens:W|={d^v for v in W}
        assert all(not(d&z) and labels[z^d]==d.bit_length()-1==labels[d] for d in W if d)
        spaces.append(W)
    assert sum(Fraction(1,len(W)) for W in spaces)/n==ratio
    return k,spaces,ratio

def line_colors(k,spaces):
    n=1<<k
    edges=[];colors=[]
    for r in range(n):
        for c in range(r+1,n):
            z=r^c
            a=min(r^d for d in spaces[z]);b=min(c^d for d in spaces[z]);assert a!=b
            edges.append((r,c));colors.append((z,min(a,b)))
    assert len(set(colors))==sum(n//(2*len(W)) for W in spaces[1:])
    return edges,colors

def check_line_stroll(edges,colors):
    groups=defaultdict(list); incidence=defaultdict(set)
    for u,(r,c) in enumerate(edges):
        incidence[r].add(u);incidence[c].add(u);groups[colors[u]].append(u)
    for es in incidence.values():assert len({colors[e] for e in es})==len(es)
    adj=[(incidence[r]|incidence[c])-{u} for u,(r,c) in enumerate(edges)]
    todo={(u,v) for vs in groups.values() for u in vs for v in vs if u!=v}
    states=len(todo);comps=0
    while todo:
        q=[todo.pop()];vert=[set(),set()]
        while q:
            u,v=q.pop();vert[0].update(edges[u]);vert[1].update(edges[v])
            for uu in adj[u]:
                for vv in groups[colors[uu]]:
                    if vv in adj[v] and (uu,vv) in todo:todo.remove((uu,vv));q.append((uu,vv))
        assert not vert[0]&vert[1];comps+=1
    return states,comps

if __name__=='__main__':
    for t,extra in [(1,0),(2,0),(2,2),(3,0),(4,0),(5,0)]:
        k,spaces,ratio=construct(t,extra);n=1<<k;count=sum(n//(2*len(W)) for W in spaces[1:])
        result=None
        if k<=6:
            edges,colors=line_colors(k,spaces);result=check_line_stroll(edges,colors)
        print(t,extra,k,count,ratio,result,flush=True)
