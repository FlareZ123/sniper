"""Deterministic diagnostics for the exact topological-connectivity theorem.
Python standard library; imports the earlier bitmask PSD closure checker.
"""
from itertools import combinations
from random import Random
from psd_rooted_sectors_agent50 import closure, add_edge, bitset
from psd_path_shield_agent50 import reachable


def rank(h, A, E):
    p = list(range(h+1))
    def root(x):
        while p[x] != x:
            x = p[x]
        return x
    r = 0
    for u,v in list(E)+[(u,h) for u in A]:
        u,v=root(u),root(v)
        if u != v:
            p[u]=v; r+=1
    return r


def multipartite(rng):
    parts=[rng.randint(1,3) for _ in range(rng.randint(3,5))]
    h=sum(parts); colors=[i for i,p in enumerate(parts) for _ in range(p)]
    edges=[(u,v) for u,v in combinations(range(h),2) if colors[u]!=colors[v]]
    return h,h-max(parts),edges


def packets(h,X,J,rows,arows):
    """All unspoiled tree packets; rows are nonempty support masks."""
    L=[0]*h
    low=[r for r in rows if r.bit_count()<=2]
    high=[r for r in rows if r.bit_count()>=3]
    for r in low:
        if r.bit_count()==2:
            u=(r&-r).bit_length()-1;v=(r^(r&-r)).bit_length()-1
            add_edge(L,u,v)
    good=[]; bad=[]; todo=X
    while todo:
        P=reachable(L,todo&-todo,todo);todo^=P
        if sum(bool(r&P) for r in low)!=P.bit_count()-1:continue
        R=X^P
        if any((r&R).bit_count()<2 for r in high):continue
        defects=[]
        if any((J[v]&R).bit_count()<2 for v in range(h) if P>>v&1):defects.append('R')
        if any((r&R).bit_count()<2 for r in arows):defects.append('A')
        if not R or reachable(J,R&-R,R)!=R:defects.append('C')
        if defects:bad.append((P,defects))
        else:good.append(P)
    return good,bad


def abstract(rng,N):
    tested=special=0; types=set()
    for t in range(N):
        h,c,E=multipartite(rng); k=c-1
        a=rng.randrange(k); b=k-a
        A=set(rng.sample(range(h),a)); X=set(range(h))-A; Xmask=bitset(X)
        J=[0]*h; ar={v:set() for v in A}; marks=[]; rows=[]
        order=list(E);rng.shuffle(order)
        for u,v in order:
            ends={u,v}&X
            if not ends:continue
            broken=len(rows)<b and rng.random()<.30
            if broken:
                marks.append((u,v))
                if len(ends)==1:rows.append(set(ends))
                elif len(rows)+2<=b and rng.random()<.35:rows.extend([{u},{v}])
                else:rows.append(set(ends))
            elif len(ends)==2:add_edge(J,u,v)
            else:ar[next(iter({u,v}-X))].add(next(iter(ends)))
        while len(rows)<b:rows.append({rng.choice(sorted(X))})
        for row in rows:
            for v in X-row:
                if rng.random()<.12:row.add(v)
        if rank(h,A,marks)>=k:continue
        good,bad=packets(h,Xmask,J,[bitset(r) for r in rows],[bitset(r) for r in ar.values()])
        tested+=1;types.update(d for _,ds in bad for d in ds)
        assert len(good)+len(bad)>=2
        if not good:
            special+=1
            assert b==2 and len(marks)==1 and set(marks[0])<=X
            assert len(bad)==2 and all(P.bit_count()==2 and ds==['R'] for P,ds in bad)
            u,v=marks[0]
            assert all(len(r)==2 and len(r&{u,v})==1 for r in rows)
    return tested,special,','.join(sorted(types))


def analyze(h,c,paths,adj,S):
    k=S.bit_count(); B=closure(adj,S); V=(1<<len(adj))-1
    X=((1<<h)-1)&~B; A=[v for v in range(h) if B>>v&1]
    C=reachable(adj,X&-X,V^B); assert C&X==X
    D=0
    for v in range(len(adj)):
        if B>>v&1 and adj[v]&C:D|=1<<v
    assert all(D>>v&1 for v in A) and D.bit_count()<=k
    marks=[(p[0],p[-1]) for p in paths if any(B>>v&1 for v in p[1:-1])]
    rho=rank(h,A,marks); assert rho<=k
    seeds=[v for v in range(len(adj)) if S>>v&1]
    if any(closure(adj,S^(1<<s))>>s&1 for s in seeds):return 0,0,0,0
    def extends(x):
        return all(not(closure(adj,(S^(1<<s))|(1<<x))>>s&1) for s in seeds)
    assert any(extends(v) for v in range(h) if X>>v&1)
    if rho==k:return 1,1,0,0
    if D.bit_count()<k:return 1,0,0,0
    # Build exactly the proof's sectors by splitting unmarked paths and taking white prefixes.
    sector=[0]*h; assigned=X; J=[0]*h
    for v in range(h):
        if X>>v&1:sector[v]=1<<v
    for p in paths:
        u,v=p[0],p[-1]
        if (X>>u&1) and (X>>v&1) and not any(B>>w&1 for w in p[1:-1]):
            add_edge(J,u,v)
            mid=len(p)//2
            for root,segment in [(u,p[1:mid]),(v,p[mid:-1])]:
                sector[root]|=bitset(segment);assigned|=bitset(segment)
        else:
            for seq in [p,p[::-1]]:
                root=seq[0]
                if not X>>root&1:continue
                for w in seq[1:]:
                    if B>>w&1:break
                    sector[root]|=1<<w;assigned|=1<<w
    while C&~assigned:
        progress=False
        for v in range(h):
            if not sector[v]:continue
            R=0;todo=sector[v]
            while todo:
                w=todo&-todo;todo^=w;R|=adj[w.bit_length()-1]
            R&=C&~assigned
            if R:sector[v]|=R;assigned|=R;progress=True
        assert progress
    def support(w):return bitset(v for v in range(h) if adj[w]&sector[v])
    rows=[support(w) for w in range(h,len(adj)) if D>>w&1]
    ar={w:0 for w in A}
    for p in paths:
        u,v=p[0],p[-1]
        if u in ar and X>>v&1 and not any(B>>w&1 for w in p[1:-1]):ar[u]|=1<<v
        if v in ar and X>>u&1 and not any(B>>w&1 for w in p[1:-1]):ar[v]|=1<<u
    ar=list(ar.values())
    good,bad=packets(h,X,J,rows,ar)
    assert len(good)+len(bad)>=2
    if good:
        assert all(extends(v) for P in good for v in range(h) if P>>v&1)
        return 1,0,1,0
    assert k-len(A)==2 and len(marks)==1 and all(X>>v&1 for v in marks[0])
    assert len(bad)==2 and all(P.bit_count()==2 and ds==['R'] for P,ds in bad)
    assert any(extends(v) for v in range(h) if X>>v&1 and v not in marks[0])
    return 1,0,0,1


def actual(rng,N):
    counts=[0]*4
    for _ in range(N):
        h,c,E=multipartite(rng);n=h;paths=[]
        for u,v in E:
            z=rng.choices([0,1,2,3],[6,3,2,1])[0]
            paths.append([u]+list(range(n,n+z))+[v]);n+=z
        n+=rng.randrange(4);adj=[0]*n
        for p in paths:
            for u,v in zip(p,p[1:]):add_edge(adj,u,v)
        for u,v in combinations(range(n),2):
            if rng.random()<.08:add_edge(adj,u,v)
        k=c-1 if rng.random()<.8 else rng.randrange(c)
        S=bitset(rng.sample(range(n),k))
        counts=[a+b for a,b in zip(counts,analyze(h,c,paths,adj,S))]
    # Exceptional case: one subdivided K4 edge has two blue interior points;
    # each point also meets a different other branch, producing two bad packets.
    h,c=4,3;paths=[[0,4,5,1]]+[[u,v] for u,v in combinations(range(4),2) if (u,v)!=(0,1)]
    adj=[0]*6
    for p in paths:
        for u,v in zip(p,p[1:]):add_edge(adj,u,v)
    add_edge(adj,4,2);add_edge(adj,5,3)
    assert analyze(h,c,paths,adj,(1<<4)|(1<<5))==(1,0,0,1)
    counts=[a+b for a,b in zip(counts,(1,0,0,1))]
    return counts


if __name__=='__main__':
    rng=Random(50168920261204)
    print('abstract rank-deficient instances, exceptions, observed defects:',abstract(rng,80000))
    print('actual irredundant sets, rank saturation, good packets, exception:',actual(rng,12000))
    print('PASS')
