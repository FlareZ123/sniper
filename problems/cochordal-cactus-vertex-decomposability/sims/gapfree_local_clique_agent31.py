"""Exact test of the constructive (2K2, K2+(r-1)K1)-free shelling order."""
from itertools import combinations
import random
import networkx as nx

def bits(x):
    while x:
        l=x&-x;yield l.bit_length()-1;x^=l

def conn(g,s):
    if not s:return False
    reach=s&-s;q=reach
    while q:
        l=q&-q;q^=l;x=l.bit_length()-1
        t=g[x]&s&~reach;q|=t;reach|=t
    return reach==s

def masks(n,r):return [sum(1<<j for j in c) for c in combinations(range(n),r)]

def check_lq(order,n):
    m=len(order);pos={x:i for i,x in enumerate(order)}
    assert len(pos)==m
    incidence=[0]*n
    for i,B in enumerate(order):
        for v in bits(B):incidence[v]|=1<<i
    full=(1<<n)-1
    for i,B in enumerate(order):
        cover=0
        for x in bits(full^B):
            bx=B|(1<<x)
            if any(pos.get(bx^(1<<y),m)<i for y in bits(B)):cover|=incidence[x]
        prefix=(1<<i)-1
        if cover&prefix!=prefix:return False
    return True

def qualifies(h,r):
    for u,v in combinations(range(len(h)),2):
        if h[u]>>v&1:continue
        C=h[u]&h[v]
        if C.bit_count()>=r-1:return False
        if any(C&~(h[x]|(1<<x)) for x in bits(C)):return False
    return True

def diamond(h):
    return any(not(h[u]>>v&1) and (h[u]&h[v]).bit_count()>=2 for u,v in combinations(range(len(h)),2))

def shell_order(g,r):
    C=[B for B in masks(len(g),r) if conn(g,B)]
    def key(B):
        a=B.bit_length()-1;P=B^(1<<a)
        L=sum(1<<v for v in bits(P) if not g[v]&P)
        return (a,L.bit_count(),tuple(bits(P^L)),tuple(bits(L)))
    return sorted(C,key=key)

def random_h(n,r,rng):
    h=[0]*n
    E=list(combinations(range(n),2));rng.shuffle(E)
    if rng.random()<.5:
        j=0
        while j<n:
            k=min(n,j+rng.randrange(1,6))
            for u,v in combinations(range(j,k),2):h[u]|=1<<v;h[v]|=1<<u
            j=k
    for u,v in E:
        if h[u]>>v&1 or rng.random()<.3:continue
        h[u]|=1<<v;h[v]|=1<<u
        if not qualifies(h,r):h[u]^=1<<v;h[v]^=1<<u
    assert qualifies(h,r)
    return h

def run():
    rng=random.Random(3104);cases=0;with_diamond=0;with_claw=0;gens=0;pair_checks=0
    def test(h,r):
        nonlocal cases,with_diamond,with_claw,gens,pair_checks
        if not qualifies(h,r):return
        n=len(h);full=(1<<n)-1
        g=[full^(1<<i)^h[i] for i in range(n)]
        O=shell_order(g,r);assert check_lq(O,n),(h,r)
        cases+=1;with_diamond+=diamond(h);gens+=len(O);pair_checks+=len(O)*(len(O)-1)//2
        for L in masks(n,r):
            if any(g[v]&L for v in bits(L)):continue
            N=full^L
            for v in bits(L):N&=g[v]
            if N:with_claw+=1;break
    for H in nx.graph_atlas_g():
        n=len(H)
        h=[sum(1<<v for v in H[u]) for u in range(n)]
        for r in range(3,n+1):test(h,r)
    for n in range(6,14):
        for r in range(3,min(n,7)+1):
            for _ in range(20):test(random_h(n,r,rng),r)
    print('PASS',cases,'qualifying graph/r cases;',with_diamond,'with induced diamonds;',with_claw,'with induced r-claws;',gens,'generators;',pair_checks,'colon pair obligations')
if __name__=='__main__':run()
