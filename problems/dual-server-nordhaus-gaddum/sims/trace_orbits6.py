#!/usr/bin/env python3
"""Independent trace profile enumeration by disjoint star blocks and
literal all-transversal union-find trees, rather than cut/first representatives.
No external dependency. Expected five counts from A81 frozen manuscript.
"""
from itertools import combinations, permutations, product
from functools import lru_cache
import json, time

@lru_cache(None)
def star_blocks(d,k):
    out=[]
    for block in combinations(range(1,1<<d),k):
        u=0
        for m in block:
            if u&m:break
            u|=m
        else:out.append(block)
    return out

def literal_tree(d, blocks):
    c=len(blocks)
    pairs=[(i,tuple(a for a in range(d) if m>>a&1)) for i,g in enumerate(blocks) for m in g]
    # All choices; eight edges on c+d=9 vertices. Connected iff acyclic.
    for labels in product(*(a for i,a in pairs)):
        par=list(range(c+d))
        def root(x):
            while par[x]!=x:x=par[x]
            return x
        for (i,_),a in zip(pairs,labels):
            x,y=root(i),root(c+a)
            if x==y:return False
            par[x]=y
    return True

def compute(d,shape):
    t0=time.monotonic();full=(1<<d)-1
    opts=[star_blocks(d,k) for k in shape]
    # enumerate all group multisets of required sizes, not label reps.
    pat=[];survivors=set();raw=0;singletons=0
    def dfs(j,sing):
        nonlocal raw,singletons
        if j==len(shape):
            raw+=1
            if sing!=full:return
            singletons+=1
            if literal_tree(d,pat):survivors.add(tuple(pat))
            return
        prev=pat[-1] if j and shape[j]==shape[j-1] else None
        for g in opts[j]:
            if prev is not None and g<prev:continue
            v=sing
            for m in g:
                if m&(m-1)==0:v|=m
            pat.append(g);dfs(j+1,v);pat.pop()
    dfs(0,0)
    # Compute each orbit using explicit label bijections, sorting ONLY equal-size blocks.
    transforms=[]
    for p in permutations(range(d)):
        transforms.append([sum(1<<p[i] for i in range(d) if m>>i&1) for m in range(1<<d)])
    def move(blocks, cv):
        return tuple(sorted((tuple(sorted(cv[m] for m in g)) for g in blocks),key=lambda g:(len(g),g)))
    seen=set();reps=[]
    for a in sorted(survivors):
        if a in seen:continue
        orb={move(a,cv) for cv in transforms}
        assert orb<=survivors
        seen.update(orb);reps.append(min(orb))
    assert seen==survivors
    print(json.dumps({'d':d,'shape':shape,'star_options':list(map(len,opts)),'group_multisets':raw,'singleton_ok':singletons,'tree_ok':len(survivors),'orbits':len(reps),'seconds':round(time.monotonic()-t0,3)}),flush=True)
    return reps

if __name__=='__main__':
    cases=[(5,(1,1,2,4),679),(5,(1,2,2,3),871),(4,(1,1,1,1,4),230),(4,(1,1,1,2,3),1199),(4,(1,1,2,2,2),725)]
    for d,shape,expected in cases:
        reps=compute(d,shape)
        assert len(reps)==expected,(d,shape,len(reps),expected)
    print('All five independent orbit counts PASS')
