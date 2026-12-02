import networkx as nx

INF = 10**9

def gamma_t(T):
    root = next(iter(T))
    parent = {root:None}
    order = [root]
    for v in order:
        for w in T[v]:
            if w != parent[v]:
                assert w not in parent
                parent[w] = v
                order.append(w)
    dp = {}
    for v in reversed(order):
        ch = [w for w in T[v] if parent[w] == v]
        table = [[INF, INF], [INF, INF]]
        for x in (0,1):
            best = [min(dp[w][0][x],dp[w][1][x]) for w in ch]
            base = x + sum(best)
            table[x][1] = base
            if ch:
                table[x][0] = base + min(dp[w][1][x]-b for w,b in zip(ch,best))
        dp[v] = table
    return min(dp[root][0][0],dp[root][1][0])

def support(T):
    return {next(iter(T[v])) for v,d in T.degree() if d == 1}

def data(T):
    s = support(T)
    c = nx.number_connected_components(T.subgraph(s))
    t = gamma_t(T)
    f = max(nx.single_source_shortest_path_length(T,next(iter(T))).items(),key=lambda z:z[1])[0]
    d = max(nx.single_source_shortest_path_length(T,f).values())
    return t,c,d

def bound(t,c):
    assert 1 <= c < t
    e = t-c
    return t+1 if c == 1 else min(t+2*(t//2),t+2*e,5*e)-1

def extremizer(t,c):
    assert 1 <= c < t
    e=t-c
    if c == 1:
        T=nx.path_graph(t+2)
        for v in range(2,t): T.add_edge(v,len(T))
        return T
    if c <= e:
        k=t//2
        hs=[2]*k
        hs[0] += t%2
        cs=[0]*k
        cs[0]=cs[-1]=1
        for i in range(1,c-1): cs[i]=1
    else:
        k=e
        cs=[2]*min(c-e,e)+[1]*(e-min(c-e,e))
        hs=[1+a for a in cs]
    d=sum(hs)+2*k-1
    T=nx.path_graph(d+1)
    selected=set()
    position=1
    middles=[]
    for i,(h,sc) in enumerate(zip(hs,cs)):
        vertices=list(range(position,position+h))
        selected.update(vertices)
        if sc==1:
            for v in vertices:
                if v not in (1,d-1): T.add_edge(v,len(T))
        elif sc==2:
            assert h==3
            for v in (vertices[0],vertices[-1]):
                if v not in (1,d-1): T.add_edge(v,len(T))
            middles.append(vertices[1])
        else:
            assert i not in (0,k-1)
        position+=h+2
    for _ in range(max(0,c-2*e)):
        v=len(T); T.add_edge(middles[0],v); T.add_edge(v,v+1);selected.add(v)
    assert len(selected)==t
    assert all(any(w in selected for w in T[v]) for v in T)
    return T

def verify(limit=16):
    count=0; tight=0; equal362=0
    for n in range(3,limit+1):
        for T in nx.nonisomorphic_trees(n):
            t,c,d=data(T);e=t-c;r=(d+1)//2
            assert d<=bound(t,c),(n,t,c,d)
            assert d+1<=5*e and r+1<=3*e
            count+=1
            tight += d==bound(t,c)
            if r+1==3*e:
                assert (e==1 and d in (3,4)) or (e==2 and d==9)
                equal362+=1
    print('tree census',count,'tight',tight,'362 equality',equal362)
    examples=0
    for t in range(2,81):
        for c in range(1,t):
            T=extremizer(t,c)
            assert data(T)==(t,c,bound(t,c)),(t,c,data(T),bound(t,c))
            examples+=1
    print('sharp constructions',examples)

if __name__=='__main__':
    import sys
    verify(int(sys.argv[1]) if len(sys.argv)>1 else 16)
