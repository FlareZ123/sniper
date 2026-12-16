import networkx as nx,itertools as it,random,sys
from collections import Counter

def metric(G):return dict(nx.all_pairs_shortest_path_length(G))
def resolves(d,S):
    S=tuple(S)
    return len({tuple(d[x][s] for s in S) for x in d})==len(d)

def canonical(G):
    C=nx.k_core(G,k=2);assert len(C)>=3
    parent={v:None for v in C};ch={v:[] for v in G};order=list(C)
    for v in order:
        for w in G[v]:
            if w not in parent:
                parent[w]=v;ch[v].append(w);order.append(w)
    assert len(order)==len(G)
    path={};S=set();leg={};active=set();base={v:0 for v in C};root={v:v for v in C}
    for v in order:
        for w in ch[v]:root[w]=root[v]
    for v in reversed(order):
        if len(ch[v])==0:path[v]=(0,v)
        elif len(ch[v])==1 and ch[v][0] in path:
            h,w=path[ch[v][0]];path[v]=(h+1,w)
        legs=sorted((path[w][0]+1,path[w][1]) for w in ch[v] if w in path)
        if v in C:leg[v]=legs[0] if legs else (0,v)
        for h,w in legs[1:]:S.add(w);base[root[v]]+=1;active.add(root[v])
    return C,S,active,leg

def reduced(G,brute=False):
    C,S,A,leg=canonical(G);d=metric(C);V=list(C);gd=metric(G)
    for k in range(len(V)+1):
        for T in it.combinations(V,k):
            Q=A|set(T);U=set(T)
            if len(Q)<2:continue
            q=next(iter(Q));groups={}
            for v in V:
                sig=tuple(d[v][s]-d[v][q] for s in Q)
                groups.setdefault(sig,[]).append(v)
            ok=True
            for group in groups.values():
                group.sort(key=lambda v:d[v][q])
                for v,w in zip(group,group[1:]):
                    Lv=0 if v in U else leg[v][0];delta=d[w][q]-d[v][q]
                    if delta<=Lv:ok=False;break
                if not ok:break
            R=S|{leg[v][1] for v in U}
            if resolves(gd,R)!=ok:raise AssertionError(('canonical mismatch',list(G.edges),S,A,leg,T,ok,R))
            if ok:return len(S)+k
    raise AssertionError('no solution')

def brute_dim(G):
    d=metric(G)
    for k in range(1,len(G)+1):
        if any(resolves(d,S) for S in it.combinations(G,k)):return k

def threads(C):
    branch={v for v in C if C.degree(v)!=2}
    if not branch:branch={next(iter(C))}
    seen=set();paths=[]
    for v in branch:
        for w in C[v]:
            e=frozenset((v,w))
            if e in seen:continue
            seen.add(e);P=[v,w]
            while P[-1] not in branch:
                x=next(z for z in C[P[-1]] if z!=P[-2]);seen.add(frozenset((P[-1],x)));P.append(x)
            paths.append(P)
    assert len(seen)==C.number_of_edges()
    return branch,paths

def reps(C,A):
    B,paths=threads(C);R=A&B
    for P in paths:
        L=len(P)-1;t=[i for i in range(1,L) if P[i] in A]
        if not t:continue
        idx=set(t[:2]+t[-2:]);left=[i for i in t if 2*i<=L];right=[i for i in t if 2*i>=L]
        if left:idx.add(left[-1])
        if right:idx.add(right[0])
        R.update(P[i] for i in idx)
    assert R<=A and len(R)<=len(B)+6*len(paths)
    return R

def repcheck(C,A,d=None):
    if not A:return
    if d is None:d=metric(C)
    R=reps(C,A);q=next(iter(R));sig=lambda v,X:tuple(d[v][s]-d[v][q] for s in X)
    full={};red={}
    for v in C:
        a,b=sig(v,R),sig(v,A)
        if a in red:assert red[a]==b,(list(C.edges),A,R,v,full[a])
        else:red[a]=b;full[a]=v

def main():
    count=0;rc=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G) or G.number_of_edges()<len(G):continue
        assert reduced(G)==brute_dim(G),(list(G.edges),reduced(G),brute_dim(G));count+=1
        C=nx.k_core(G,k=2);d=metric(C)
        for k in range(1,len(C)+1):
            for A in it.combinations(C,k):repcheck(C,set(A),d);rc+=1
    print('atlas',count,'representatives',rc,flush=True)
    rng=random.Random(222)
    for j in range(500):
        n=rng.randrange(3,8);G=nx.cycle_graph(n)
        for _ in range(rng.randrange(1,4)):G.add_edge(*rng.sample(list(G),2))
        for _ in range(rng.randrange(1,7)):G.add_edge(len(G),rng.choice(list(G)))
        assert reduced(G)==brute_dim(G),(list(G.edges),reduced(G),brute_dim(G))
    print('decorated brute',500,flush=True)
    from bfs_endpoint_agent2 import build
    total=0
    for j in range(2000):
        C=build(rng,'ears' if j%2 else 'kernel');d=metric(C)
        for _ in range(10):
            A=set(rng.sample(list(C),rng.randrange(1,len(C)+1)));repcheck(C,A,d);total+=1
    print('random representative sets',total,flush=True)
if __name__=='__main__':main()
