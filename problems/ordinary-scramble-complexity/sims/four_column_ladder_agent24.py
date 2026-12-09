"""Finite diagnostics for the four-column ladder replacement theorem.
Python 3; NetworkX only needed for exact context comparisons.
The proof in four-column-ladder-agent24.md is unbounded.
"""
from itertools import combinations
from random import Random
from three_pole_switch_agent24 import exact_directed, join
import networkx as nx


def data(m):
    n=2*m;corners=[0,1,n-2,n-1]
    tags=[{x} for x in corners]+[{0,2},{1,3},{n-2,n-4},{n-1,n-3}]
    tags+= [set(range(n))-s for s in tags]
    tmask=[sum(1<<j for j,s in enumerate(tags) if i in s) for i in range(n)]
    adj=[{v^1}|({v-2} if v>=2 else set())|({v+2} if v<n-2 else set()) for v in range(n)]
    return corners,tags,tmask,adj


def sigs(m):
    n=2*m;corners,_,tmask,adj=data(m);corner_set=set(corners)
    out={};checked=0
    for h in range(4):
        for d in combinations(range(n),h):
            rem=set(range(n))-set(d);cs=[];checked+=1
            while rem:
                front=[rem.pop()];c=set(front)
                while front:
                    for v in adj[front.pop()]&rem:
                        rem.remove(v);c.add(v);front.append(v)
                if c&corner_set:
                    mask=0
                    for v in c:mask|=tmask[v]
                    cs.append(mask)
            s=tuple(sorted(cs));out.setdefault(s,h)
    return out,checked


def ladder(m):
    n=2*m;corners,_,_,adj=data(m)
    g=nx.Graph();g.add_nodes_from(range(n));g.add_edges_from((u,v) for u,ns in enumerate(adj) for v in ns)
    return g,corners


def cut_classification(m):
    g,corners=ladder(m);edges=list(g.edges());full=set(g)
    expected={}
    def add(s,c):
        s=frozenset(s if 0 in s else full-s)
        assert len(s)<len(full);expected[s]=c
    for x in g:add({x},g.degree(x))
    for i in range(1,m):add(set(range(2*i)),2)
    for i in range(1,m-1):
        for r in range(2):add(set(range(2*i))|{2*i+r},3)
    for p,q in [(0,2),(1,3),(2*m-2,2*m-4),(2*m-1,2*m-3)]:add({p,q},3)
    # All local cuts of order <=3 arise among unions of components after
    # deleting their cut edges; no scan of 2^(2m) shores is needed.
    found={}
    for k in (1,2,3):
        for deleted in combinations(edges,k):
            h=g.copy();h.remove_edges_from(deleted)
            cs=list(nx.connected_components(h));assert len(cs)<=k+1
            if len(cs)==1:continue
            cs.sort(key=lambda c:0 not in c)
            for i in range(1<<(len(cs)-1)):
                s=set(cs[0]);
                for j,c in enumerate(cs[1:]):
                    if i>>j&1:s|=c
                if s==full:continue
                cap=sum((u in s)!=(v in s) for u,v in edges)
                if cap<=3:found[frozenset(s)]=cap
    assert found==expected,(m,found.keys()-expected.keys(),expected.keys()-found.keys())
    return len(found)


def contexts():
    rng=Random(2401549);out=[]
    for t in range(12):
        k=5+(t%2);a=nx.MultiGraph();a.add_nodes_from(range(k))
        if t%4==0:
            # Disconnected retained side, all components attached via corners.
            a.add_edges_from((u,u+1) for u in range(k-1) if u!=1)
            anchors=[0,1,2,k-1]
        else:
            a.add_edges_from((u,(u+1)%k) for u in range(k))
            for u,v in combinations(range(k),2):
                for _ in range(k if t%4==1 else int(rng.random()<.35)):
                    a.add_edge(u,v)
            anchors=[0,0,1,2] if t%3==0 else rng.sample(range(k),4)
        old,ports=ladder(4);new,newports=ladder(5+(t%3==0))
        g,s=join(old,ports,a,anchors);h,z=join(new,newports,a,anchors)
        assert nx.is_connected(g) and nx.is_connected(h)
        x=exact_directed(g,s,k);y=exact_directed(h,z,k)
        assert x==y,(t,k,anchors,x,y)
        out.append(x)
    return len(out),sum(out),len(out)-sum(out)


def main():
    ref,_=sigs(4);assert len(ref)==56
    count=0
    for m in range(4,17):
        tab,c=sigs(m);assert tab==ref,(m,tab.keys()-ref.keys(),ref.keys()-tab.keys());count+=c
    cuts=sum(cut_classification(m) for m in range(4,13))
    print('PASS: signatures',len(ref),'deletion checks',count,'cuts',cuts,flush=True)
    print('PASS: exact contexts, YES, NO',*contexts(),flush=True)

if __name__=='__main__':main()
