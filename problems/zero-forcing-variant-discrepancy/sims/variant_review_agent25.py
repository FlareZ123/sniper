"""Independent exact regression and constructive gate verification, Agent25.
Requires Python 3.10+ and networkx only for the Graph Atlas regression.
All tests are deterministic; theorem proofs do not depend on these tests.
"""
from math import isqrt
from functools import lru_cache


def neighbors(n, edges):
    g=[set() for _ in range(n)]
    for u,v in edges:g[u].add(v);g[v].add(u)
    return g


def components(g, S):
    todo=set(S)
    while todo:
        C={todo.pop()};stack=list(C)
        while stack:
            h=g[stack.pop()] & todo
            C.update(h);todo.difference_update(h);stack.extend(h)
        yield C


def targets(g,W,skew):
    if skew:
        return {next(iter(h)) for row in g if len(h:=row&W)==1}
    return {next(iter(h)) for C in components(g,W) for v in set(range(len(g)))-W
            if len(h:=g[v]&C)==1}


def trace(g,S,skew):
    W=set(range(len(g)))-set(S);T=[]
    while W:
        hit=targets(g,W,skew)
        if not hit:return None
        T.append(hit);W-=hit
    return T


def maxima(g,skew):
    n=len(g)
    @lru_cache(None)
    def good(w):
        if not w:return True
        hit=targets(g,{v for v in range(n) if w>>v&1},skew)
        # Simultaneous forcing monotonicity makes any legal first target sufficient.
        return bool(hit) and good(w^(1<<min(hit)))
    M=[w.bit_count() for w in range(1<<n) if good(w) and not any(good(w|1<<i)
         for i in range(n) if not w>>i&1)]
    return n-max(M),n-min(M),min(M)


def pair_prediction(g,skew):
    cs=[C for C in components(g,range(len(g))) if len(C)>1]
    clique=lambda C:all((C-{u})<=g[u] for u in C)
    if not skew and len(cs)==2:return all(clique(C) for C in cs)
    if len(cs)!=1:return False
    C=cs[0];h=[C-{i}-g[i] for i in range(len(g))]
    comps=list(components(h,C))
    if skew:return sum(all((D-{u})<=h[u] for u in D) for D in comps)>=2
    for D in comps:
        if len(D)<2:continue
        A=h[min(D)];B=D-A
        if A and B and all(h[u]==B for u in A) and all(h[u]==A for u in B):return True
    return False


def atlas():
    import networkx as nx
    counts=[0,0];orders=[{},{}];odd_equals=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if not n:continue
        g=neighbors(n,G.edges())
        for j,skew in enumerate((True,False)):
            z,u,d=maxima(g,skew);counts[j]+=1<<n
            b=max(0,n-(3 if skew and n%2 else 4))
            assert u-z<=b and (d==2)==pair_prediction(g,skew)
            orders[j][n]=max(orders[j].get(n,0),u-z)
            if skew and n>=5 and n%2 and u-z==n-3:
                odd_equals+=1
                A=[v for v in range(n) if len(g[v])==n-1];assert len(A)==2
                C=set(range(n))-set(A);D=[v for v in C if not g[v]&C];assert len(D)==1
                H=sorted(C-set(D));h=[{H.index(v) for v in g[u] if v in H} for u in H]
                assert trace(h,[],True) is not None
    for j,skew in enumerate((True,False)):
        assert all(v==max(0,n-(3 if skew and n%2 else 4)) for n,v in orders[j].items())
    print('atlas mask checks',counts,'order maxima',orders,'odd equality graphs',odd_equals)


def finite_witness():
    g=neighbors(7,[(0,1),(0,4),(1,2),(1,4),(2,5),(3,6),(4,5),(5,6)])
    assert trace(g,[],True) is None
    times=[None if (T:=trace(g,[v],True)) is None else len(T) for v in range(7)]
    assert times==[None,2,5,4,3,3,None]
    print('seven-vertex skew witness times',times)


def psd_chain(k,L):
    g=[set() for _ in range(3*k)]
    def edge(a,b):g[a].add(b);g[b].add(a)
    def new():g.append(set());return len(g)-1
    for i in range(k):
        a=3*i;edge(a,a+1);edge(a+1,a+2);edge(a+2,a)
    mids=[]
    for i in range(k-1):
        path=[3*i+2]+[new() for _ in range(L-1)]+[3*i+3]
        for a,b in zip(path,path[1:]):edge(a,b)
        mids.append(path[L//2])
    return g,[0]+[3*i+1 for i in range(k)],[0,3*k-1]+mids


def skew_chain(k,L):
    lengths=[L]*(k-1) if isinstance(L,int) else L
    assert k>=1 and len(lengths)==k-1 and all(v>=3 and v%2 for v in lengths)
    g=[set() for _ in range(9*k)]
    def edge(u,v):g[u].add(v);g[v].add(u)
    def new():g.append(set());return len(g)-1
    for i in range(k):
        a=9*i
        for u,v in [(0,3),(0,5),(0,6),(1,4),(1,6),(2,3),(2,5),(3,4),
                    (7,0),(7,2),(8,4),(8,6)]:edge(a+u,a+v)
    for i,length in enumerate(lengths):
        u=9*i+8
        for _ in range(length-1):v=new();edge(u,v);u=v
        edge(u,9*(i+1)+7)
    h=new();edge(h,7)
    a,b,c=new(),new(),new();edge(9*(k-1)+8,a);edge(a,b);edge(a,c);edge(b,c)
    return g,[9*i+3 for i in range(k)],[9*i for i in range(k)]


def family_tests():
    for k in range(2,9):
        for L in range(2,15):
            g,S,T=psd_chain(k,L);n=len(g)
            assert n==2*k+1+(k-1)*L
            assert len(S)==len(T)==k+1
            assert len(trace(g,S,False))==n-k-1
            assert len(trace(g,T,False))<=(L+1)//2+1
    print('PSD 91 parameter pairs PASS')
    for k in range(1,13):
        for L in range(3,30,2):
            g,S,T=skew_chain(k,L);n=len(g)
            assert n==8*k+5+(k-1)*L
            assert len(list(components(g,range(n))))==1
            for i in range(k):
                W=set(range(9*i,9*i+7));assert all(len(row&W)!=1 for row in g)
            assert len(S)==len(T)==k
            slow=trace(g,S,True);fast=trace(g,T,True)
            assert len(slow)==n-k-1 and sorted(map(len,slow))==[1]*(n-k-2)+[2]
            assert len(fast)<=max(3+(L+1)//2,6)+3
            if L==2*k+1 and k>=6:
                floor_bound=n+1-isqrt(4*n)-(4*n!=isqrt(4*n)**2)
                assert len(slow)-len(fast)>floor_bound
    print('skew 168 parameter pairs PASS')
    for n in range(91,400):
        floor_bound=n+1-isqrt(4*n)-(4*n!=isqrt(4*n)**2)
        candidates=[]
        for k in range(2,(n-2)//11+1):
            if (n-k)%2:continue
            total=(n-9*k-4)//2
            tmax=(total+k-2)//(k-1)
            if n-k-1-max(tmax+4,6)-3>floor_bound:candidates.append((k,total))
        assert candidates,n
        if n%17==0 or n in (91,399):
            k,total=candidates[0];q,r=divmod(total,k-1)
            g,S,T=skew_chain(k,[2*(q+(i<r))+1 for i in range(k-1)])
            assert len(g)==n and len(trace(g,S,True))-len(trace(g,T,True))>floor_bound
    print('all-order arithmetic certificate n=91..399 PASS')


if __name__=='__main__':
    atlas();finite_witness();family_tests()
