"""Independent exact regression for triangle-free exact-distance roots.
Python 3, standard library only. Proof is analytic; this is a finite check.
"""
from itertools import combinations
from functools import lru_cache

def graph(n, edges):
    a = [0]*n
    for u,v in edges:
        a[u] |= 1<<v
        a[v] |= 1<<u
    return a

def bits(x):
    while x:
        b=x&-x
        yield b.bit_length()-1
        x^=b

def square(a):
    return [sum(1<<j for j in range(len(a)) if i!=j and not(a[i]>>j&1) and a[i]&a[j]) for i in range(len(a))]

def components(a, removed=0):
    unseen=((1<<len(a))-1)&~removed
    cs=[]
    while unseen:
        todo=unseen&-unseen; unseen^=todo; c=0
        while todo:
            b=todo&-todo; todo^=b; c|=b
            nxt=a[b.bit_length()-1]&unseen; unseen^=nxt; todo|=nxt
        cs.append(c)
    return cs

def clique(a,c):
    return all((a[i]&c)==(c^(1<<i)) for i in bits(c))

def triangle_free(a):
    return all(not(a[i]&a[j]) for i in range(len(a)) for j in bits(a[i]))

def mincover(a):
    edges=list((i,j) for i in range(len(a)) for j in bits(a[i]) if i<j)
    masks=[]
    for c in range(1<<len(a)):
        if c.bit_count()>=2 and clique(a,c):
            masks.append((sum(1<<e for e,(i,j) in enumerate(edges) if c>>i&1 and c>>j&1),c))
    @lru_cache(None)
    def dp(left):
        if not left: return ()
        low=left&-left
        return min(((c,)+dp(left&~m) for m,c in masks if m&low),key=len)
    return [list(bits(c)) for c in dp((1<<len(edges))-1)]

def target(a,k,u):
    n=len(a); A=n+u
    es=[(i,j) for i in range(n) for j in bits(a[i]) if i<j]
    es += [(i,j) for i in range(n,A) for j in range(i)]
    es += list(combinations(range(A,A+k),2))
    return graph(A+k,es)

def augmented(a,k,r,cover):
    n=len(a); s=max(3,r); N=2*s*n; K=k+s*s*n; U=K-N
    assert U>=r
    es=[(i,j) for i in range(n) for j in bits(a[i]) if i<j]
    allcover=[list(c) for c in cover]
    for i in range(n):
        z=n+i*(2*s-1)
        L=[i]+list(range(z,z+s-1)); R=list(range(z+s-1,z+2*s-1))
        for x in L:
            for y in R:
                es.append((x,y)); allcover.append([x,y])
    assert len(allcover)<=K
    allcover += [[] for _ in range(K-len(allcover))]
    f=graph(N,es)
    G=target(f,K,U)
    H=graph(2*K,[(x,K+j) for j,c in enumerate(allcover) for x in c+list(range(N,K))])
    assert square(H)==G and triangle_free(H)
    assert all(v.bit_count()>=r for v in H)
    assert len(components(G))==2 and all(c.bit_count()==K for c in components(G))
    diam=0
    for x in range(len(H)):
        seen=front=1<<x; dist=0
        while front:
            nxt=0
            for i in bits(front): nxt|=H[i]
            front=nxt&~seen
            if front: dist+=1; seen|=front
        assert seen.bit_count()==len(H)
        diam=max(diam,dist)
    assert diam==4
    count=0
    if n==2 and r<=3:
        for j in range(r):
            for cut in combinations(range(len(H)),j):
                assert len(components(H,sum(1<<x for x in cut)))==1
                count+=1
    return count

def main():
    tf=forced=0
    roots={}
    for n in range(1,7):
        es=list(combinations(range(n),2)); out=set()
        for mask in range(1<<len(es)):
            a=graph(n,[e for j,e in enumerate(es) if mask>>j&1])
            if not triangle_free(a): continue
            tf+=1
            g=square(a); out.add(tuple(g)); cs=components(g)
            if len(cs)==2 and any(c.bit_count()>=2 and clique(g,c) for c in cs):
                forced+=1
                assert len(components(a))==1
                assert all(not(a[i]&c) for c in cs for i in bits(c))
        roots[n]=out
    feasible={}
    for n in range(2,5):
        A=n+1
        for k in range(2,4):
            good=set()
            for m in range(1<<(A*k)):
                rows=[(m>>(i*k))&((1<<k)-1) for i in range(A)]
                if any(not(rows[i]&rows[n]) for i in range(n)): continue
                if any(not any((row>>c&1) and (row>>d&1) for row in rows) for c,d in combinations(range(k),2)): continue
                good.add(tuple(sum(1<<j for j in range(n) if i!=j and rows[i]&rows[j]) for i in range(n)))
            feasible[n,k]=good
    equiv=incidence=negative=aug=deletions=0
    for n in range(2,5):
        es=list(combinations(range(n),2))
        for mask in range(1<<len(es)):
            a=graph(n,[e for j,e in enumerate(es) if mask>>j&1])
            if not all(a): continue
            cover=mincover(a)
            for k in range(2,4):
                assert (tuple(a) in feasible[n,k])==(len(cover)<=k)
                incidence+=1
                negative+=len(cover)>k
                if n+1+k<=6:
                    assert (tuple(target(a,k,1)) in roots[n+1+k])==(len(cover)<=k)
                    equiv+=1
            for r in range(1,5):
                deletions+=augmented(a,len(cover),r,cover)
                aug+=1
    print(f'{tf} triangle-free labeled roots; {forced} forced-bipartite cases; {equiv} full root/ECC decisions; {incidence} exhaustive incidence/ECC decisions ({negative} NO); {aug} balanced high-connectivity constructions; {deletions} exact vertex-deletion checks')

if __name__=='__main__': main()
