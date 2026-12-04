"""Exact core decomposition and unit-exchange diagnostic for tree skew spectra.
Python + NetworkX 3.x. Usage: python skew_core_agent66.py [maximum_order=16]."""
import itertools
import sys
import networkx as nx


def side_times(g,X,r):
    idx={v:i for i,v in enumerate(X)}
    rows=[sum(1<<idx[u] for u in g[v] if u in idx) for v in g if v not in idx]
    times=set()
    for w in itertools.combinations(range(len(X)),r):
        s=sum(1<<i for i in w);t=0
        while s:
            f=0
            for row in rows:
                x=row&s
                if x and x&(x-1)==0:f|=x
            if not f:break
            s^=f;t+=1
        if s==0:times.add(t)
    return times


def labels(g, X):
    white=set(X);t={};p=0
    rows=[set(g[v]) for v in g if v not in X]
    while white:
        targets=set()
        for row in rows:
            hit=row&white
            if len(hit)==1:targets.update(hit)
        assert targets
        p+=1;t.update((v,p) for v in targets);white-=targets
    return t


def orientations(H,C):
    C=sorted(C,key=lambda y:(len(H[y]),y));m={};used=set()
    def go(i):
        if i==len(C):
            yield tuple(m[y] for y in C);return
        y=C[i]
        for x in H[y]:
            if x not in used:
                used.add(x);m[y]=x
                yield from go(i+1)
                used.remove(x);del m[y]
    return C,list(go(0))


def core_spectrum(H,C,tau):
    if not C:return {0},1,0
    C,matchings=orientations(H,C)
    ix={e:i for i,e in enumerate(C)}
    d={};T={}
    for m in matchings:
        depth={}
        def f(i):
            if i not in depth:
                depth[i]=1+max([f(ix[y]) for y in H[m[i]] if y!=C[i]]+[0])
            return depth[i]
        ds=tuple(f(i) for i in range(len(C)));d[m]=ds
        T[m]=max(tau[e]+ds[i] for i,e in enumerate(C))
    visited={matchings[0]};todo=[matchings[0]];edges=0
    while todo:
        m=todo.pop();white=set(m)
        for i,e in enumerate(C):
            if len(white&set(H[e]))!=1:continue
            for x in H[e]:
                if x==m[i]:continue
                mm=m[:i]+(x,)+m[i+1:]
                assert mm in d and all(d[m][j]==d[mm][j] for j in range(len(C)) if j!=i)
                assert abs(T[m]-T[mm])<=tau[e]+1
                edges+=1
                if mm not in visited:visited.add(mm);todo.append(mm)
    assert len(visited)==len(matchings)
    s=sorted(set(T.values()));a=len(C);D=max(tau.values())
    assert s[-1]-s[0]<=a-1
    assert max([q-p-1 for p,q in zip(s,s[1:])]+[0])<=min(D,max(0,a-2))
    return set(s),len(matchings),edges//2


def side_core(g,X,Y,M):
    A=set(X)-set(M);C=set();todo=list(A)
    while todo:
        x=todo.pop()
        for y in g[x]:
            if y not in C:
                C.add(y);z=M[y]
                if z not in A:A.add(z);todo.append(z)
    assert all(set(g[x])<=C for x in A)
    F=g.subgraph(set(g)-A-C);t=labels(F,set(X)-A)
    r=len(M)//2;fixed=max([0,*t.values()]);S={fixed};stats=[0,0,0];details=[]
    for vertices in nx.connected_components(g.subgraph(A|C)):
        H=g.subgraph(vertices);cc=C&vertices;aa=A&vertices
        assert all(H.degree(y)>=2 for y in cc)
        tau={y:max([0]+[t[x] for x in g[y] if x not in A]) for y in cc}
        assert sum(tau.values())<=r-len(cc)
        s,nm,ne=core_spectrum(H,cc,tau)
        stats[0]+=1;stats[1]+=nm;stats[2]+=ne
        details.append((len(aa)-len(cc),tau,s))
        S={max(x,y) for x in S for y in s}
    return S,stats,details


def run(nmax):
    total=0;overall=[0,0,0];multi=0;nogate=0;largest=0
    for n in range(2,nmax+1):
        count=0
        for g in nx.nonisomorphic_trees(n):
            X,Y=map(set,nx.bipartite.sets(g));M=nx.algorithms.bipartite.maximum_matching(g,top_nodes=X);r=len(M)//2
            a,sa,da=side_core(g,X,Y,M);b,sb,db=side_core(g,Y,X,M)
            assert a==side_times(g,list(X),r) and b==side_times(g,list(Y),r)
            S=sorted({max(x,y) for x in a for y in b});G=max([q-p-1 for p,q in zip(S,S[1:])]+[0]);bound=max(0,(r-3)//2)
            assert G<=bound,(list(g.edges),S,G,bound)
            largest=max(largest,G)
            details=da+db
            if any(d>1 for d,_,_ in details):multi+=1
            if all(not any(tau.values()) for _,tau,_ in details):
                nogate+=1;assert len(S)==S[-1]-S[0]+1
            if all(d==1 for d,_,_ in details):assert S[-1]-S[0]+1-len(S)<=bound
            for i in range(3):overall[i]+=sa[i]+sb[i]
            count+=1
        total+=count;print(n,count,overall,flush=True)
    print('PASS trees',total,'core components / matchings / unit edges',overall,'multi-deficient trees',multi,'no-gate trees',nogate,'largest gap',largest)


if __name__=='__main__':run(int(sys.argv[1]) if len(sys.argv)>1 else 16)
