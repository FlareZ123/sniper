import networkx as nx
from itertools import combinations

def maximum_cover(g):
    par={0:None}; order=[0]
    for v in order:
        for w in g[v]:
            if w!=par[v]: par[w]=v; order.append(w)
    dp={}; take={}
    for v in reversed(order):
        ch=[w for w in g[v] if par[w]==v]
        base=sum(dp[w][0] for w in ch)
        gains=sorted(((1+dp[w][1]-dp[w][0],w) for w in ch),reverse=True)
        for b in (0,1):
            take[v,b]=[w for gain,w in gains[:2-b] if gain>0]
        dp[v]=[base+sum(1+dp[w][1]-dp[w][0] for w in take[v,b]) for b in (0,1)]
    f=nx.Graph();f.add_nodes_from(g); stack=[(0,0)]
    while stack:
        v,b=stack.pop(); chosen=set(take[v,b])
        for w in g[v]:
            if par[w]==v:
                if w in chosen:f.add_edge(v,w)
                stack.append((w,int(w in chosen)))
    return f

def trim(g):
    removed=set()
    for v in g:
        leaves=sorted(w for w in g[v] if g.degree(w)==1)
        removed.update(leaves[2:])
    return g.subgraph(set(g)-removed).copy(),removed

def paths(f):
    pp=[]; idx={}
    for cc in nx.connected_components(f):
        end=next(v for v in cc if f.degree(v)<=1)
        path=[end]
        while True:
            nxt=[w for w in f[path[-1]] if len(path)==1 or w!=path[-2]]
            if not nxt:break
            path.append(nxt[0])
        for v in path:idx[v]=len(pp)
        pp.append(path)
    return pp,idx

def code(g,root,marked):
    def visit(v,p):return (int(v in marked),tuple(sorted(visit(w,v) for w in g[v] if w!=p)))
    return visit(root,None)

def witness(g):
    if len(g)==1:return None,False
    h,rem=trim(g); f=maximum_cover(h)
    interior=all(f.degree(v)==min(2,h.degree(v)) for v in h)
    f.add_nodes_from(rem)
    pp,idx=paths(f)
    if not interior:
        u=next((v for v in h if f.degree(v)<=1 and g.degree(v)>1),None)
        if u is None:
            x,v=next((x,v) for x,v in h.edges if not f.has_edge(x,v) and min(f.degree(x),f.degree(v))<2)
            if f.degree(x)==2:x,v=v,x
            assert f.degree(x)==0 and g.degree(x)==1 and f.degree(v)==2
            w=next(w for w in f[v] if g.degree(w)>1)
            f.add_edge(x,v);f.remove_edge(v,w)
            pp,idx=paths(f);u=w
        chosen={p[0] for p in pp}; i=idx[u]; chosen.discard(pp[i][0]);chosen.add(u)
        cur=u; seen={i}
        while g.degree(cur)>1:
            v=next(v for v in g[cur] if not f.has_edge(cur,v))
            i=idx[v]; assert i not in seen;seen.add(i)
            p=pp[i];assert v not in (p[0],p[-1]);z,w=p[0],p[-1]
            chosen.discard(p[0]);chosen.add(z);cur=w
        return (chosen, (chosen-{u})|{cur}),False
    for p in pp:
        x,y=p[0],p[-1]
        if code(g,x,set())!=code(g,y,set()):
            s={q[0] for q in pp}; return (s,(s-{x})|{y}),True
    return None,True

def forces(g,s):
    b=set(s)
    while True:
        new=set()
        for v in b:
            w=set(g[v])-b
            if len(w)==1:new.update(w)
        if not new:return len(b)==len(g)
        b.update(new)

def check(limit=11):
    count=bad=product=0
    for n in range(1,limit+1):
        trees=[nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)
        for g in trees:
            count+=1
            for k in range(1,n+1):
                ss=[set(x) for x in combinations(g,k) if forces(g,x)]
                if ss:break
            def sig(s):return min(code(g,v,s) for v in g)
            iso=len({sig(s) for s in ss})==1
            out,interior=witness(g)
            assert (out is None)==iso,(g.edges,out,iso)
            if out is not None:
                bad+=1;a,b=out
                assert len(a)==len(b)==k and len(a^b)==2 and forces(g,a) and forces(g,b)
                ca,cb=next(iter(a-b)),next(iter(b-a))
                assert code(g,ca,set())!=code(g,cb,set())
            if interior:
                product+=1;h,rem=trim(g);f=maximum_cover(h);pp,_=paths(f)
                special={v for v in g if sum(g.degree(w)==1 for w in g[v])>=3}
                choices=[]
                for v in special:
                    l=set(w for w in g[v] if g.degree(w)==1);choices.append([l-{w} for w in l])
                for p in pp:
                    if not set(p)&special:
                        if len(p)==1:choices.append([{p[0]}])
                        else:choices.append([{p[0]},{p[-1]}])
                from itertools import product as cart
                actual={frozenset.union(frozenset(),*map(frozenset,parts)) for parts in cart(*choices)}
                assert actual==set(map(frozenset,ss))
        print(n,count,bad,product,flush=True)
    print('PASS',count,bad,product)
if __name__=='__main__':check()
