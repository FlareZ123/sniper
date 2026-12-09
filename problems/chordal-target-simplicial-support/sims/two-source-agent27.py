#!/usr/bin/env python3
"""Literal move-state search for Agent27 target pebbling review.
No stack-covering theorem or assignment lemma used in the search.
Run Python 3.10+ without dependencies.
"""
from functools import lru_cache
from collections import Counter
from itertools import product
from random import Random

def distances(n,E):
    g=[[] for _ in range(n)]
    for i,j in E:g[i].append(j);g[j].append(i)
    W=[]
    for u in range(n):
        d=[None]*n;d[u]=0;Q=[u]
        for v in Q:
            for w in g[v]:
                if d[w] is None:d[w]=d[v]+1;Q.append(w)
        assert None not in d
        W.append(tuple(2**x for x in d))
    return g,W

def solver(n,E,D):
    g,W=distances(n,E)
    target=sum(D)
    pots=[sum(a*b for a,b in zip(w,D)) for w in W]
    @lru_cache(None)
    def go(C):
        if all(x>=y for x,y in zip(C,D)):return True
        if sum(C)<=target:return False
        if any(sum(a*b for a,b in zip(w,C))<p for w,p in zip(W,pots)):return False
        for i in range(n):
            if C[i]<2:continue
            v=list(C);v[i]-=2
            for j in g[i]:
                v[j]+=1
                if go(tuple(v)):return True
                v[j]-=1
        return False
    return go,W

def conf(n,u,v,x,y):
    C=[0]*n;C[u]=x;C[v]=y;return tuple(C)

def check_witness(n,E,u,v,D,expect):
    go,W=solver(n,E,D);a=[sum(x*y for x,y in zip(w,D)) for w in W];H,M=max(a),max(a[u],a[v]);assert (H,M)==expect
    for x in range(M+1):assert go(conf(n,u,v,x,M-x)),x
    assert not go(conf(n,u,v,M-1,0)) or not go(conf(n,u,v,0,M-1))
    C=[0]*n;C[a.index(H)]=H-1;assert not go(tuple(C))
    print('witness',n,'D',D,'weights',a,'splits',M+1,'search',go.cache_info())

def exact(u,v,D,W,x,y):
    # Endpoints nonadjacent, at distance 2, both eccentricities <= 2.
    d,e=D[u],D[v];L=R=C=F0=F1=0
    for j in range(len(D)):
        if j in (u,v):continue
        a,b=W[u][j],W[v][j]
        if (a,b)==(2,4):L+=D[j]
        elif (a,b)==(4,2):R+=D[j]
        elif (a,b)==(2,2):C+=D[j]
        else:
            assert (a,b)==(4,4)
            if any(W[u][k]==W[v][k]==W[j][k]==2 for k in range(len(D))):F1+=D[j]
            else:F0+=D[j]
    F=F0+F1
    if x<d:return y>=e+4*(d-x)+4*L+2*R+2*C+4*F
    if y<e:return x>=d+4*(e-y)+2*L+4*R+2*C+4*F
    A=(x-d)//2;B=(y-e)//2
    if not (A+B>=L+R+C+2*F and 2*A+B>=2*L+R+C+2*F and A+2*B>=L+2*R+C+2*F):return False
    return A<L or B<R or (A-L)//2+(B-R)//2>=F0

def small_exact():
    # Exhaust every connected graph on 3,4 vertices and every positive
    # target in {1,2}^n. Exact state search versus two-source criterion.
    count=Counter()
    for n in (3,4):
        pairs=[(i,j) for i in range(n) for j in range(i+1,n)]
        for mask in range(1<<len(pairs)):
            E=[e for i,e in enumerate(pairs) if mask>>i&1]
            try:g,W=distances(n,E)
            except AssertionError:continue
            sources=[(u,v) for u,v in pairs if W[u][v]==4 and max(W[u])<=4 and max(W[v])<=4 ]
            if not sources:continue
            for D in product((1,2),repeat=n):
                go,W=solver(n,E,D)
                for u,v in sources:
                    M=max(sum(a*b for a,b in zip(W[u],D)),sum(a*b for a,b in zip(W[v],D)))
                    for x in range(M+1):
                        for y in range(M-x+1):
                            assert go(conf(n,u,v,x,y))==exact(u,v,D,W,x,y),(E,D,u,v,x,y)
                            count['splits']+=1
                    count['source_target_instances']+=1
                count['graph_targets']+=1
    print('exact two-source criterion PASS',dict(count))

def mixed_tests():
    count=Counter();rng=Random(2701620)
    examples=[(4,[(0,1),(1,2),(1,3)],0,2),
              (6,[(0,2),(1,2),(0,3),(3,5),(1,4),(4,5),(3,4),(2,3),(2,4)],0,1),
              (6,[(i,i+1) for i in range(4)]+[(i,5) for i in range(5)],0,4)]
    for n,E,u,v in examples:
        for D in [tuple(1 for _ in range(n)),tuple(int(i==n-1) for i in range(n))]+[tuple(rng.randrange(3) for _ in range(n)) for _ in range(20)]:
            go,W=solver(n,E,D)
            M=max(sum(a*b for a,b in zip(W[u],D)),sum(a*b for a,b in zip(W[v],D)))+1
            for x in range(M+1):
                for y in range(M-x+1):
                    assert go(conf(n,u,v,x,y))==exact(u,v,D,W,x,y),(E,D,u,v,x,y)
                    count['splits']+=1
            count['graph_targets']+=1
    print('mixed/nonmixed and zero-demand cases PASS',dict(count))

if __name__=='__main__':
    check_witness(5,[(i,j) for i in range(5) for j in range(i+1,5) if j-i<=2],0,4,(4,1,1,1,4),(29,28))
    check_witness(6,[(i,i+1) for i in range(4)]+[(i,5) for i in range(5)],0,4,(2,1,1,1,2,1),(23,22))
    small_exact()
    mixed_tests()
