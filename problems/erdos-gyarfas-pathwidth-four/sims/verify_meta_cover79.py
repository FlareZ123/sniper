#!/usr/bin/env python3
"""Independent exact replay of two finite abelian voltage certificates.
The ladder exclusions are hypotheses, justified by the Cayley group argument
in the accompanying manuscript, not inferred from arbitrary graph covers.
"""
import json
from pathlib import Path
from collections import Counter

def canon(v):
    return tuple(-x for x in v) if next((x for x in v if x),0)<0 else tuple(v)

def lin(B,c,r):
    assert len(B)==len(c)
    assert all(len(v)==r for v in B)
    assert all(type(a) is int for a in c)
    return tuple(sum(a*v[j] for a,v in zip(c,B)) for j in range(r))

def verify_one(item):
    name,edges,chords,forbidden,nodes=item
    r=len(chords); zero=(0,)*r
    tree=[edge for i,edge in enumerate(edges) if i not in chords]
    verts=set(sum(edges,[]))
    seen={min(verts)}
    while True:
        new=seen|{b for a,b in tree if a in seen}|{a for a,b in tree if b in seen}
        if new==seen: break
        seen=new
    assert seen==verts and len(tree)==len(verts)-1
    V=[]
    for i,(a,b) in enumerate(edges):
        w=tuple(int(i==j) for j in chords)
        V.extend([(a,b,w),(b,a,tuple(-x for x in w))])
    if name=='prism':
        assert edges==[[2*i,2*i+1] for i in range(3)]+[[2*i+j,2*((i+1)%3)+j] for i in range(3) for j in (0,1)]
        assert not forbidden
    else:
        assert name=='ladder'
        assert edges==[[2*i,2*i+1] for i in range(4)]+[[2*i+j,2*(i+1)+j] for i in range(3) for j in (0,1)]
        assert chords==[1,2,3] and forbidden==[[0,1,0],[-1,0,1]]
    counts=Counter()
    for i,node in enumerate(nodes):
        B=node[0]
        if len(node)==3:
            _,j,c=node
            assert lin(B,c,r)==tuple(forbidden[j])
            counts['forbidden leaves']+=1
            continue
        _,root,word,net,c,branches=node
        assert len(word) in (4,8,16,32)
        u=root;p=zero;prefix=[]
        for e in word:
            a,b,w=V[e]
            assert u==a
            prefix.append((u,p));u=b;p=tuple(x+y for x,y in zip(p,w))
        assert u==root and p==tuple(net)==lin(B,c,r)
        collisions=[]
        for j,(u,p) in enumerate(prefix):
            for v,q in prefix[j+1:]:
                if u==v:
                    z=canon(tuple(x-y for x,y in zip(q,p)))
                    if z not in collisions: collisions.append(z)
        assert collisions==[tuple(v) for v,_,_ in branches]
        for v,child,coeffs in branches:
            assert 0<=child<i
            target=nodes[child][0]
            assert len(coeffs)==len(target)
            assert all(lin(B+[v],a,r)==tuple(t) for a,t in zip(coeffs,target))
        counts['walks']+=1
        counts['branches']+=len(branches)
        counts[f'length {len(word)}']+=1
    assert not nodes[-1][0]
    print(name,len(nodes),'nodes',dict(counts))
    return counts

if __name__=='__main__':
    data=json.loads(Path(__file__).with_name('meta-cover79-data.json').read_text())
    assert [item[0] for item in data]==['prism','ladder']
    total=Counter()
    for item in data: total.update(verify_one(item))
    print('PASS',sum(len(item[-1]) for item in data),'nodes',dict(total))
