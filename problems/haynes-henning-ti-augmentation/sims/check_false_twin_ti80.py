"""Literal bipartite expansion checks for the three-strategy theorem.
Python 3 standard library only; no graph-library or optimization dependency.
"""
from itertools import combinations_with_replacement

def trans(a, edges):
    edges=list(edges)
    p=0
    while edges:
        deg=[sum((e>>x)&1 for e in edges) for x in range(a)]
        x=max(range(a),key=deg.__getitem__)
        assert deg[x]>=1
        if deg[x]<2:
            for e in edges:
                p|=e&-e
            break
        p|=1<<x
        edges=[e for e in edges if not e>>x&1]
    return p

def construction(a, edges, weights, s):
    full=(1<<a)-1
    l=0
    for e in edges:
        if e.bit_count()==1:
            l|=e
    inner=[e for e in edges if not e&s]
    u=0
    for e in inner:
        u|=e
    w=full^(s|u)
    ls=l&s; lt=l&u
    assert (l&w)==0
    p0=trans(a,[e for e in inner if not e&lt])
    p=s|lt|p0
    return (s|w, ls|w, True),(full,s|u,False),(full,p,False),(w.bit_count()+ls.bit_count(),s.bit_count()+u.bit_count(),p.bit_count(),(2*a+len(edges)+l.bit_count()-(s&~l).bit_count())//6)

def literal(a, edges, weights):
    group=[]
    off=0
    for k in weights:
        group.append(((1<<k)-1)<<off)
        off+=k
    n=off+len(edges)
    adj=[0]*n
    for j,e in enumerate(edges):
        for x,g in enumerate(group):
            if (e>>x)&1:
                adj[off+j]|=g
                for v in range(off):
                    if g>>v&1:
                        adj[v]|=1<<(off+j)
    return group,off,adj

def check(a, edges, weights):
    full=(1<<a)-1
    neigh=[0]*a
    for e in edges:
        for x in range(a):
            if e>>x&1:
                neigh[x]|=e^(1<<x)
    group,off,adj=literal(a,edges,weights)
    assert min(map(int.bit_count,adj))>=3
    count=0
    for s in range(1,full+1):
        if any(s>>x&1 and neigh[x]&s for x in range(a)):
            continue
        if any(not s>>x&1 and not neigh[x]&s for x in range(a)):
            continue
        c1,c2,c3,(A,C,B,upper)=construction(a,edges,weights,s)
        assert min(A,B,C)<=upper<=len(adj)//6
        for (supp,split,include_inner),cost in zip((c1,c2,c3),(A,C,B)):
            J=0
            for x,g in enumerate(group):
                if supp>>x&1:
                    J|=g if not split>>x&1 else g^(g&-g)
            if include_inner:
                for j,e in enumerate(edges):
                    if not e&s:
                        J|=1<<(off+j)
            T=((1<<len(adj))-1)^J
            assert J and T.bit_count()>=2
            assert all(not adj[v]&J for v in range(len(adj)) if J>>v&1)
            D=sum(not adj[v]&J for v in range(len(adj)) if T>>v&1)
            F=sum(not adj[v]&T for v in range(len(adj)) if T>>v&1)
            assert D==cost and F==0, (a,edges,weights,s,supp,split,cost,D,F)
        count+=1
    assert count>0
    return count

def main():
    counts=[]
    for a in range(1,5):
        cases=proofs=0
        for b in range(3,7):
            for edges in combinations_with_replacement(range(1,1<<a),b):
                if any(sum((e>>x)&1 for e in edges)<3 for x in range(a)):
                    continue
                singleton=set(e.bit_length()-1 for e in edges if e.bit_count()==1)
                weights=[3 if x in singleton else 2 for x in range(a)]
                proofs+=check(a,edges,weights)
                cases+=1
        counts.append((a,cases,proofs))
    print(counts)
    assert counts==[(1,4,4),(2,30,59),(3,407,1194),(4,8796,34346)]
    print("PASS: 9237 incidence multisets; 35603 choices; 106809 literal constructions")
if __name__=="__main__":
    main()
