#!/usr/bin/env python3
"""Exact small checks for group-sum colourings. No finite search is used in proof."""
from itertools import product, combinations
from math import comb
from collections import Counter

def subsets(h, d):
    s = h // d
    out = [0] * (h + 1)
    for mask in range(1 << h):
        x = 0
        for i in range(h):
            if mask >> i & 1:
                x ^= i // s
        if not x:
            out[mask.bit_count()] += 1
    return out

def formula(h, d, t):
    return (comb(h, t) + ((d-1)*(-1)**(t//2)*comb(h//2,t//2) if t%2==0 else 0))//d

def connected(n, edges):
    seen={0}
    while True:
        new=seen | {u for u,v in edges if v in seen} | {v for u,v in edges if u in seen}
        if new==seen: return len(seen)==n
        seen=new

def signed_bipartition(n, edges):
    sign=[0]*n; sign[0]=1
    for _ in range(n):
        for u,v in edges:
            if sign[u] and sign[v] and sign[u]==sign[v]: return None
            if sign[u]: sign[v]=-sign[u]
            elif sign[v]: sign[u]=-sign[v]
    return sign

def component_blocks(n, edges):
    parent=list(range(n))
    def root(u):
        while parent[u]!=u: u=parent[u]
        return u
    for u,v in edges: parent[root(v)]=root(u)
    blocks={}
    for u in range(n): blocks.setdefault(root(u),[]).append(u)
    return list(blocks.values())

def group_order(x, mods):
    from math import lcm, gcd
    return lcm(*(m//gcd(a,m) for a,m in zip(x,mods)))

def direct_count(n, edges, mods, labels):
    h=len(labels); lookup={a:i for i,a in enumerate(labels)}
    add=[[lookup[tuple((x+y)%m for x,y,m in zip(a,b,mods))] for b in labels] for a in labels]
    answer=0
    for x in product(range(h), repeat=len(edges)):
        w=[0]*n
        for (u,v),a in zip(edges,x):
            w[u]=add[w[u]][a]; w[v]=add[w[v]][a]
        answer+=all(w[u]!=w[v] for u,v in edges)
    return answer

def polynomial_count(n, edges, mods, labels):
    h=len(labels); sign=signed_bipartition(n,edges)
    orders=Counter(group_order(x,mods) for x in labels)
    d=2**sum(m%2==0 for m in mods)
    total=0
    for mask in range(1<<len(edges)):
        blocks=component_blocks(n,[e for i,e in enumerate(edges) if mask>>i&1])
        if sign is None:
            multiplicity=1+(d-1)*all(len(B)%2==0 for B in blocks)
        else:
            multiplicity=sum(c for j,c in orders.items() if all(sum(sign[u] for u in B)%j==0 for B in blocks))
        total+=(-1)**mask.bit_count()*h**len(blocks)*multiplicity
    exponent=len(edges)-n
    return total*h**exponent if exponent>=0 else total//h**(-exponent)

def main():
    pairs=0
    for h in range(1,17):
        for d in (1,2,4,8,16):
            if h%d or (d==1 and h%2==0): continue
            out=subsets(h,d)
            for t,x in enumerate(out):
                assert x==formula(h,d,t),(h,d,t,x)
                pairs+=1
    tests=0
    for n in (3,4):
        all_edges=list(combinations(range(n),2))
        for mask in range(1<<len(all_edges)):
            edges=[e for i,e in enumerate(all_edges) if mask>>i&1]
            if not connected(n,edges): continue
            for mods in ((2,),(3,),(4,),(2,2),(5,),(6,),(8,),(4,2),(2,2,2)):
                labels=list(product(*(range(m) for m in mods)))
                x=direct_count(n,edges,mods,labels)
                y=polynomial_count(n,edges,mods,labels)
                assert x==y,(n,edges,mods,x,y)
                tests+=1
    from math import prod, gcd
    star_tests=0
    for m in range(2,7):
        edges=[(0,j) for j in range(1,m+1)]
        for mods in ((2,),(3,),(4,),(2,2),(5,),(6,),(8,),(4,2),(2,2,2)):
            labels=list(product(*(range(k) for k in mods)))
            h=len(labels)
            x=direct_count(m+1,edges,mods,labels)
            y=(h-1)**m+(-1)**m*(prod(gcd(k,m-1) for k in mods)-1)
            assert x==y,(m,mods,x,y)
            star_tests+=1
    print(f'PASS: {pairs} exact quotient subset-size coefficients; {tests} connected graph/group edge-colouring counts; {star_tests} star counts.')
if __name__=='__main__': main()
