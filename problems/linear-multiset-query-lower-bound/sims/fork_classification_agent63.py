#!/usr/bin/env python3
"""Finite diagnostics for the independent review and minimal cancelling gadget theorem.
No finite computation is a premise of the analytic proof."""
from collections import Counter
from itertools import combinations, product

def connected(mask, adj):
    start = mask & -mask
    seen = start
    while True:
        todo = seen
        reach = seen
        while todo:
            bit = todo & -todo
            todo ^= bit
            reach |= adj[bit.bit_length()-1] & mask
        if reach == seen:
            return reach == mask
        seen = reach

def adjacency(n, edges):
    a = [0]*n
    for i,j in edges:
        a[i] |= 1<<j
        a[j] |= 1<<i
    return a

def rooted_sets(adj):
    return [s for s in range(1,1<<len(adj),2) if connected(s,adj)]

def residue(sets, ymask):
    # x^a y^b -> (-1)^b x^(a-b)
    c=Counter()
    for mask in sets:
        b=(mask&ymask).bit_count()
        c[mask.bit_count()-2*b] += (-1)**b
    return {i:v for i,v in c.items() if v}

def canon(adj, ymask):
    from itertools import permutations
    n=len(adj)
    return min((tuple(bool(adj[i]>>j&1) for i,j in combinations((0,)+p,2)),tuple(ymask>>i&1 for i in (0,)+p)) for p in permutations(range(1,n)))

def classify():
    out={-1:Counter(),1:Counter()}
    for n in range(1,6):
        edges=list(combinations(range(n),2))
        for v in range(1<<len(edges)):
            adj=adjacency(n,[e for i,e in enumerate(edges) if v>>i&1])
            if not connected((1<<n)-1,adj): continue
            sets=rooted_sets(adj)
            for label in range(1<<n):
                c=residue(sets,label)
                for sign in (-1,1):
                    if c=={0:sign}:
                        if not out[sign] or n==min(k[0] for k in out[sign]):
                            out[sign][n,canon(adj,label)] += 1
    assert len(out[-1])==2 and all(n==3 for n,_ in out[-1])
    assert len(out[1])==8 and all(n==5 for n,_ in out[1])
    fork=[(0,1),(1,2),(1,3),(3,4)]
    expected=set()
    for extra in ([],[(2,3)]):
        adj=adjacency(5,fork+extra)
        for lab in (0b01100,0b10110,0b10011,0b01001):
            expected.add((5,canon(adj,lab)))
    assert set(out[1])==expected
    print('PASS minimum coloured rooted gadgets: odd 2, even 8 (two shapes x four assignments)')

def graph(p,triangle):
    edges=[(0,1),(1,2),(1,3),(3,4),(0,5),(0,p+3)]+[(i,i+1) for i in range(5,p+3)]
    if triangle: edges.append((2,3))
    return adjacency(p+4,edges)

def moments(p,triangle):
    adj=graph(p,triangle); n=len(adj)
    rows=[[0]*(n+1) for _ in range(n)]
    for mask in range(1,1<<n):
        if connected(mask,adj):
            k=mask.bit_count()
            for i in range(n):
                if mask>>i&1: rows[i][k]+=1
    key=[0]*(n+1); prev=0; observed={}
    for t in range(1<<n):
        label=t^(t>>1)
        if t:
            bit=(label^prev).bit_length()-1
            sign=1 if label>>bit&1 else -1
            key=[a+sign*b for a,b in zip(key,rows[bit])]
        k=tuple(key); fixed=label&31
        assert observed.setdefault(k,fixed)==fixed,(p,triangle,label)
        prev=label
    return 1<<n

def deck_interval(w):
    p=Counter()
    for i in range(len(w)):
        y=0
        for j in range(i,len(w)):
            y+=w[j];p[j-i+1-y,y]+=1
    return p

def polynomial_rooted(adj,lab):
    p=Counter(); e=Counter()
    for mask in range(1,1<<len(adj)):
        if connected(mask,adj):
            b=(mask&lab).bit_count()
            (p if mask&1 else e)[mask.bit_count()-b,b]+=1
    return p,e

def transfer(w,a,e):
    i=deck_interval(w);d=i+e
    t=(len(w)-sum(w),sum(w))
    for (x,y),c in a.items():
        d[x+t[0],y+t[1]]+=c
        for (u,v),k in i.items():
            d[x+t[0]-u,y+t[1]-v]+=c*k
    return d

def subtract(a,b):
    c=a.copy();c.subtract(b);return {k:v for k,v in c.items() if v}

def hard_family():
    fork=[(0,1),(1,2),(1,3),(3,4)]
    a,e=polynomial_rooted(adjacency(5,fork),0b10110)
    at,et=polynomial_rooted(adjacency(5,fork+[(2,3)]),0b10110)
    assert a==at
    count=0
    for r in range(2,82,2):
        h=r//2
        decks=[]
        for d in range(h):
            bits=[(j%2)^(j==d or j==d+1) for j in range(r)]
            w=[v for t in bits for v in (t,1-t)]
            D=transfer(w,a,e);Dt=transfer(w,at,et)
            assert subtract(Dt,D)==subtract(et,e)
            decks.append(D)
            count+=1
        for j in range(h):
            s=2*j+3
            responses=[tuple(D.get((s-y,y),0) for y in range(s+1)) for D in decks]
            block=list(range(max(0,j-2),j+1))
            other=[d for d in range(h) if d not in block]
            assert len({responses[d] for d in block})==len(block)
            if other:
                modal=responses[other[0]]
                assert all(responses[d]==modal for d in other)
                assert all(responses[d]!=modal for d in block)
    print('PASS',count,'literal interval decks, triangle transfer, and full-block isolators')

if __name__=='__main__':
    classify()
    total=sum(moments(p,t) for p in range(4,12) for t in (False,True))
    print('PASS',total,'complete binary first-moment profiles for both shapes, p=4..11')
    hard_family()
