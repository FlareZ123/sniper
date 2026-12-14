#!/usr/bin/env python3
"""Independent exact support enumeration for the finite Erdős candidate.
Different solver (rational Gauss--Jordan) and tree generation (rooted child
multisets with center canonicalization) from the author's Bareiss/leaf-growth.
This verifies finite maxima; the all-order support reduction is an analytic premise.
"""
from independent_witnesses import realize
from itertools import product, permutations
from functools import lru_cache
from pathlib import Path
import json,sys

@lru_cache(None)
def size(t):return 1+sum(map(size,t))

@lru_cache(None)
def rooted(n):
    if n==1:return ((),)
    cats=[t for k in range(1,n) for t in rooted(k)]
    # global catalog is sorted by size, then rooted tree shape.
    cats.sort(key=lambda t:(size(t),t))
    ans=[]
    def walk(left,start,chosen):
        if left==0:
            ans.append(tuple(chosen));return
        for k in range(start,len(cats)):
            t=cats[k];w=size(t)
            if w>left:break
            chosen.append(t);walk(left-w,k,chosen);chosen.pop()
    walk(n-1,0,[])
    return tuple(ans)

def edges_of(t):
    out=[];nextv=0
    def grow(t):
        nonlocal nextv
        x=nextv;nextv+=1
        for u in t:out.append((x,grow(u)))
        return x
    grow(t)
    assert nextv==size(t)
    return tuple(out)

def adjacency(n,edges):
    A=[set() for _ in range(n)]
    for x,y in edges:A[x].add(y);A[y].add(x)
    return A

def center_key(n,edges):
    A=adjacency(n,edges);cur=[set(x) for x in A];remain=set(range(n))
    while len(remain)>2:
        leaves=[x for x in remain if len(cur[x])<=1]
        assert leaves
        remain.difference_update(leaves)
        for x in leaves:
            for y in cur[x]:cur[y].remove(x)
    def rootedcode(x,p):return '('+''.join(sorted(rootedcode(y,x) for y in A[x] if y!=p))+')'
    cc=sorted(remain)
    if len(cc)==1:return 'V'+rootedcode(cc[0],-1)
    a,b=cc
    return 'E'+''.join(sorted([rootedcode(a,b),rootedcode(b,a)]))

@lru_cache(None)
def unrooted(n):
    d={}
    for t in rooted(n):
        e=edges_of(t);d.setdefault(center_key(n,e),e)
    return tuple(d.values())

def color(n,edges):
    A=adjacency(n,edges);c=[None]*n;c[0]=0;todo=[0]
    for x in todo:
        for y in A[x]:
            if c[y] is None:c[y]=c[x]^1;todo.append(y)
            else:assert c[y]!=c[x]
    assert None not in c
    return c

def forest_supports(n):
    for a in range(1,2*n):
        for b in range(a,2*n):
            c=2*n-a-b
            if c<b:break
            for es in product(*(unrooted(x) for x in [a,b,c])):
                cs=[color(x,e) for x,e in zip([a,b,c],es)]
                for flips in product([0,1],repeat=3):
                    if sum(sum(y^f for y in cc) for cc,f in zip(cs,flips))!=n:continue
                    rows=[(1<<n)-1]*n; ri=cj=0
                    for cc,e,f in zip(cs,es,flips):
                        lab=[]
                        for bit in cc:
                            if bit^f:lab.append(cj);cj+=1
                            else:lab.append(ri);ri+=1
                        for x,y in e:
                            if cc[x]^f:x,y=y,x
                            rows[lab[x]]^=1<<lab[y]
                    assert ri==cj==n
                    yield tuple(sorted(rows))

def scan(n,rs):
    best=0;best_rows=None;nonerdos_upper=0;pos=0;seen=set()
    for rows in rs:
        if rows in seen:continue
        seen.add(rows)
        w=realize(rows)
        if w is None:continue
        pos+=1;nonerdos_upper=max(nonerdos_upper,w['d'])
        if w['erdos'] and w['d']>best:best=w['d'];best_rows=rows
    out={'n':n,'supports_considered':len(seen),'positive_additive_supports':pos,
       'max_erdos_lcd':best,'max_positive_additive_lcd':nonerdos_upper,'max_support':best_rows}
    print(json.dumps(out),flush=True);return out

def full_rows(n):
    for rows in product(range(1,1<<n),repeat=n):
        # Full labelled enumeration, not quotienting by row permutations.
        cols=0
        for r in rows:cols|=r
        if cols==(1<<n)-1:yield rows

if __name__=='__main__':
    mode=sys.argv[1] if len(sys.argv)>1 else 'all'
    outs=[]
    if mode in ['all','small']:
        for n in range(1,5):outs.append(scan(n,full_rows(n)))
    if mode in ['all','forest']:
        print('independent rooted counts',[len(rooted(n)) for n in range(1,13)],flush=True)
        print('independent free tree counts',[len(unrooted(n)) for n in range(1,13)],flush=True)
        for n in range(5,8):outs.append(scan(n,forest_supports(n)))
    expected={1:1,2:2,3:5,4:43,5:10226,6:1499473,7:331963304}
    assert all(o['max_erdos_lcd']==expected[o['n']] for o in outs)
    Path(__file__).with_name('independent-enumeration-'+mode+'.json').write_text(json.dumps(outs,indent=2)+'\n')
    print('PASS independent enumeration',mode,flush=True)
