#!/usr/bin/env python3
"""Exact invariant-mask diagnostics for Agent72's dominating orbit-component extension.
Standard-library only; no graph package required.
"""
from itertools import product

def adjacency(n, edges):
    a = [0]*n
    for u,v in edges:
        assert u != v
        a[u] |= 1<<v
        a[v] |= 1<<u
    return a

def cart(a,b):
    n,m = len(a),len(b)
    c = [0]*(n*m)
    for i in range(n):
        for j in range(m):
            c[i*m+j] = (b[j] << (i*m)) | sum(1<<(k*m+j) for k in range(n) if (a[i]>>k)&1)
    return c

def cds(a,s):
    if not s:
        return False
    dom=seen=0
    front=s&-s
    while front:
        v=front&-front
        front-=v
        seen|=v
        x=a[v.bit_length()-1]
        dom|=x|v
        front|=x&s&~seen
    return seen==s and dom==(1<<len(a))-1

def layers(sizes):
    out=[]
    k=0
    for s in sizes:
        out.append(list(range(k,k+s)))
        k+=s
    return out

def bipartite_family(sizes):
    t=len(sizes)
    O=layers(sizes+sizes)
    qe=[]
    he=[]
    for i,j in product(range(t),repeat=2):
        a,b=i,t+j
        qe.append((a,b))
        he.extend((u,v) for x,u in enumerate(O[a]) for y,v in enumerate(O[b]) if i!=j or x==y)
    return adjacency(sum(map(len,O)),he), adjacency(2*t,qe), O, [{i,t+i} for i in range(t)]

def cycle_family(sa,sb):
    l=len(sa)
    O=layers(sa+sb)
    qe=[]
    he=[]
    for b in range(2):
        for i in range(l):
            u,v=b*l+i,b*l+(i+1)%l
            qe.append((u,v))
            d=min(len(O[u]),len(O[v]))
            he.extend((x,y) for a,x in enumerate(O[u]) for c,y in enumerate(O[v]) if a%d==c%d)
    for i in range(l):
        for j in (i,(i+1)%l):
            u,v=i,l+j
            qe.append((u,v))
            he.extend(product(O[u],O[v]))
    return adjacency(sum(map(len,O)),he), adjacency(2*l,qe), O, [set(range(l)),set(range(l,2*l))]

def check(g,family,full_facet_only):
    h,q,O,blocks=family
    X,Y=cart(g,h),cart(g,q)
    m,M=len(q),len(h)
    lifts=[sum(1<<(i*M+v) for v in O[j]) for i in range(len(g)) for j in range(m)]
    B=[sum(1<<(i*m+j) for i in range(len(g)) for j in C) for C in blocks]
    s=0
    for i in range(1<<len(Y)):
        if i:
            s ^= lifts[(i&-i).bit_length()-1]
        a=i^(i>>1)
        is_added=(a in B) if full_facet_only else any(not(a&~b) for b in B)
        want=cds(Y,a) and not is_added
        assert cds(X,s)==want,(i,a,want)
    return 1<<len(Y)

def main():
    gs=[adjacency(1,[]),adjacency(2,[(0,1)]),adjacency(3,[(0,1),(1,2)]),adjacency(3,[(0,1),(1,2),(0,2)])]
    a=sum(check(g,bipartite_family([2,4,2]),True) for g in gs)
    b=sum(check(g,cycle_family([2,2,4,4],[8,8,16,16]),False) for g in gs[:2])
    assert (a,b)==(528448,65792)
    print("Private facets:",a,"PASS")
    print("Block simplices:",b,"PASS")
    print("Total:",a+b,"PASS")
if __name__=="__main__":
    main()
