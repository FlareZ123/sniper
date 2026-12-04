#!/usr/bin/env python3
"""Exact order-eight minimum for Hoffman ratio decrease on taking a core.
Only Python standard library. All search and spectral comparisons are exact.
"""
from itertools import combinations


def graph(n, edges):
    g=[0]*n
    for a,b in edges:
        g[a]|=1<<b;g[b]|=1<<a
    return tuple(g)


def bits(mask):
    while mask:
        x=mask&-mask;yield x.bit_length()-1;mask-=x


def retracts(g, mask):
    """Does G retract onto the induced subgraph on mask?"""
    n=len(g); V=(1<<n)-1
    outside=list(bits(V^mask))
    allowed={}
    for i in outside:
        must=g[i]&mask
        allowed[i]=tuple(j for j in bits(mask) if g[j]&must==must)
        if not allowed[i]:return False
    outside.sort(key=lambda i:len(allowed[i]))
    f={}
    def visit(k):
        if k==len(outside):return True
        i=outside[k]
        for j in allowed[i]:
            if all(not(g[i]>>u&1) or g[j]>>v&1 for u,v in f.items()):
                f[i]=j
                if visit(k+1):return True
                del f[i]
        return False
    return visit(0)


def core(g):
    return not any(retracts(g,m) for m in range(1,(1<<len(g))-1))


def cycle5(g):
    if len(g)!=5 or any(x.bit_count()!=2 for x in g):return False
    # A finite simple 2-regular graph on 5 vertices must be a single 5-cycle.
    return True


def wheel5(g):
    if len(g)!=6:return False
    apex=[i for i,x in enumerate(g) if x.bit_count()==5]
    if len(apex)!=1:return False
    return all(g[i].bit_count()==3 for i in range(6) if i!=apex[0])


def core_classification():
    counts={}
    total=0
    for n in range(1,7):
        es=list(combinations(range(n),2));counts[n]=[0,0,0]
        for mask in range(1<<len(es)):
            total+=1
            g=graph(n,[e for j,e in enumerate(es) if mask>>j&1])
            if not core(g):continue
            if mask==(1<<len(es))-1:counts[n][0]+=1
            elif cycle5(g):counts[n][1]+=1
            elif wheel5(g):counts[n][2]+=1
            else:raise AssertionError(('unclassified core',n,g))
    assert counts=={1:[1,0,0],2:[1,0,0],3:[1,0,0],4:[1,0,0],5:[1,12,0],6:[1,0,72]}
    print('all labeled graphs through order 6:',total,'cores (complete,C5,W5):',counts)


def matrix(g,a,b):
    return [[a if i==j else b*(g[i]>>j&1) for j in range(len(g))] for i in range(len(g))]


def positive_definite(M):
    """Sylvester criterion, fraction-free symmetric elimination."""
    M=[r[:] for r in M];n=len(M);prev=1
    for k in range(n):
        p=M[k][k]
        if p<=0:return False
        for i in range(k+1,n):
            for j in range(k+1,n):
                q,r=divmod(p*M[i][j]-M[i][k]*M[k][j],prev)
                assert r==0
                M[i][j]=q
        prev=p
    return True


def pd_boundary(g,b,scale=100):
    """Smallest integer a with a I + b A positive definite, |b|=scale."""
    lo=0;hi=scale*len(g)+1
    assert not positive_definite(matrix(g,lo,b))
    assert positive_definite(matrix(g,hi,b))
    while hi-lo>1:
        mid=(hi+lo)//2
        if positive_definite(matrix(g,mid,b)):hi=mid
        else:lo=mid
    return hi


def wheel_extensions():
    H=graph(6,[(i,(i+1)%5) for i in range(5)]+[(i,5) for i in range(5)])
    es=[(i,j) for i in range(6) for j in bits(H[i]) if i<j]
    count=0;worst=(0,1,None)
    for image in range(6):
        allowed=H[image];s=allowed
        while s:
            G=graph(7,es+[(i,6) for i in bits(s)])
            u=pd_boundary(G,-100);v=pd_boundary(G,100)-1
            assert v>0 and 10*u<=21*v,(image,s,u,v)
            if u*worst[1]>worst[0]*v:worst=(u,v,(image,s))
            count+=1;s=(s-1)&allowed
    assert count==66
    print('all nonempty one-vertex wheel extensions:',count,'worst rational upper ratio lambda/nu:',worst)


def witness():
    edges=[(0,3),(0,4),(0,6),(1,3),(1,5),(1,6),(2,4),(2,5),(2,6),(3,4),(3,5),(4,5)]
    H=graph(7,edges);G=graph(8,edges+[(1,7),(3,7),(4,7)])
    assert core(H) and retracts(G,127)
    # Strict separation: h(H)<1+(18/5)/(9/4)=13/5,
    # h(G)>1+(39/10)/(23/10)=62/23>13/5.
    assert positive_definite(matrix(H,18,-5))
    # Non-PD establishes nu>=9/4, which is sufficient for strict upper h.
    assert not positive_definite(matrix(H,9,4))
    assert positive_definite(matrix(G,23,10))
    # Non-PD establishes lambda>=39/10; strict upper bound on nu gives strict h.
    assert not positive_definite(matrix(G,39,-10))
    assert 62*5>13*23
    print('eight-vertex witness: retraction, core, rational spectral separation PASS')


if __name__=='__main__':
    core_classification()
    wheel_extensions()
    witness()
