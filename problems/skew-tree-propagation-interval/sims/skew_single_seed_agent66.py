"""Independent diagnostic of the delayed-edge formula; NetworkX 3.x.
Usage: python skew_single_seed_agent66.py [maximum_order=16]."""
import itertools
import sys
import networkx as nx


def side_labels(g, columns, seeds):
    """Literal synchronous target-side color rule; None means stalled."""
    white = set(columns) - set(seeds)
    t = {v: 0 for v in seeds}
    p = 0
    rows = [set(g[v]) for v in g if v not in columns]
    while white:
        targets = set()
        for row in rows:
            hit = row & white
            if len(hit) == 1:
                targets.update(hit)
        if not targets:
            return None
        p += 1
        t.update((v, p) for v in targets)
        white -= targets
    return t


def formula(g, X, Y, matching):
    """All singleton times via alternating reachability, gates and rerooting."""
    root, = set(X) - set(matching)
    A = {root}
    C = set()
    todo = [root]
    while todo:
        x = todo.pop()
        for y in g[x]:
            if y not in C:
                C.add(y)
                z = matching[y]
                if z not in A:
                    A.add(z)
                    todo.append(z)
    assert len(A) == len(C) + 1 and all(set(g[x]) <= C for x in A)
    outside = set(g) - A - C
    F = g.subgraph(outside)
    t = side_labels(F, set(X) - A, [])
    other = side_labels(g, set(Y), [])
    assert t is not None and other is not None
    P = max([0, *t.values(), *other.values()])
    H = nx.Graph()
    H.add_nodes_from(A)
    for y in C:
        u, v = set(g[y]) & A
        H.add_edge(u, v, tau=max([0] + [t[z] for z in g[y] if z not in A]))
    assert nx.is_tree(H)
    assert sum(data['tau'] for _, _, data in H.edges(data=True)) <= len(Y) - len(C)
    # Directed messages (height and maximum gated contribution) into a subtree.
    parent = {root: None}
    order = [root]
    for v in order:
        for w in H[v]:
            if w != parent[v]:
                parent[w] = v
                order.append(w)
    messages = {}
    def message(v, w, h, M):
        return h + 1, max(H[v][w]['tau'] + 1 + h, M)
    for v in reversed(order[1:]):
        h = max([0] + [messages[v,w][0] for w in H[v] if w != parent[v]])
        M = max([0] + [messages[v,w][1] for w in H[v] if w != parent[v]])
        messages[parent[v],v] = message(parent[v], v, h, M)
    result = {}
    for v in order:
        adj = list(H[v])
        vals = [messages[v,w] for w in adj]
        # Prefix/suffix coordinatewise maxima, linear in degree.
        prefix = [(0,0)]
        suffix = [(0,0)] * (len(adj)+1)
        for h,M in vals:
            a,b = prefix[-1]
            prefix.append((max(a,h),max(b,M)))
        for i in range(len(adj)-1,-1,-1):
            h,M = vals[i]
            a,b = suffix[i+1]
            suffix[i] = max(a,h),max(b,M)
        result[v] = max(P,*prefix[-1])
        for i,w in enumerate(adj):
            if w == parent[v]:
                continue
            h = max(prefix[i][0],suffix[i+1][0])
            M = max(prefix[i][1],suffix[i+1][1])
            messages[w,v] = message(w,v,h,M)
    return result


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


def run(nmax):
    total=singles=locations=0
    for n in range(2,nmax+1):
        count=single=loc=0
        for g in nx.nonisomorphic_trees(n):
            X,Y=map(set,nx.algorithms.bipartite.sets(g))
            matching=nx.algorithms.bipartite.maximum_matching(g,top_nodes=X)
            r=len(matching)//2
            a,b=side_times(g,list(X),r),side_times(g,list(Y),r)
            assert a and b
            s=sorted({max(x,y) for x in a for y in b})
            gap=s[-1]-s[0]+1-len(s)
            assert gap<=max(0,(r-3)//2),(n,r,s,list(g.edges))
            if n==2*r+1:
                if len(X)<len(Y):X,Y=Y,X
                assert len(X)==r+1 and len(Y)==r
                exact={}
                other=side_labels(g,Y,[])
                for x in g:
                    if x not in X:continue
                    t=side_labels(g,X,[x])
                    if t is not None:
                        exact[x]=max([0,*t.values(),*other.values()])
                pred=formula(g,X,Y,matching)
                assert exact==pred,(list(g.edges),exact,pred)
                assert set(pred.values())==set(s)
                single+=1;loc+=len(pred)
            count+=1
        total+=count;singles+=single;locations+=loc
        print(n,count,single,loc,flush=True)
    print('PASS trees',total,'singleton trees',singles,'singleton seed times',locations)


if __name__=='__main__':
    run(int(sys.argv[1]) if len(sys.argv)>1 else 16)
