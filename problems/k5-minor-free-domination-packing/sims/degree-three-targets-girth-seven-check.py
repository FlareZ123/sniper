from itertools import product, combinations
from collections import Counter, deque

def distances(adj, v):
    ds={v:0}; q=deque([v])
    while q:
        u=q.popleft()
        for w in adj[u]:
            if w not in ds:
                ds[w]=ds[u]+1; q.append(w)
    return ds

def allpairs(adj):
    return {v:distances(adj,v) for v in adj}

def check():
    counts=Counter()
    patterns=[(4, (), [(0,2),(1,3)]),(4,(0,),[(0,2),(1,3)]),
              (5,(),[(0,2)]),(5,(0,),[(2,4)]),
              (5,(0,1),[(0,3)]),(5,(0,2),[(1,4),(2,4)]),
              (5,(2,3,4),[(1,3),(1,4)]),(5,(1,3,4),[(0,2),(1,3)])]
    for k,O,pairs in patterns:
        O=set(O)
        must={v for v in range(k) if v not in O or (v-1)%k not in O}
        opts=set(range(k))-must
        for ybits in product((0,1),repeat=len(opts)):
            Y={v for v,b in zip(sorted(opts),ybits) if b}
            if any(i in Y and (i+1)%k in Y for i in range(k)):continue
            X0=set(range(k))-Y
            P=[(u,v) for u,v in pairs if u in X0 and v in X0]
            assert P,(k,O,Y)
            if k==4:
                cyc={p:tuple(v for v in range(k) if v not in p) for p in P}
            elif len(O)==0:cyc={(0,2):(1,'s3')}
            elif len(O)==1:cyc={(2,4):(3,0)}
            elif O=={0,1}:cyc={(0,3):(1,4)}
            elif O=={0,2}:cyc={(1,4):(0,2),(2,4):(3,0)}
            elif O=={2,3,4}:cyc={(1,3):(2,4),(1,4):(3,0)}
            else:cyc={(0,2):(4,1),(1,3):(2,4)}
            # Four branch states: neither off vertex a target, only first,
            # only second, both. Extra leaves at Y cycle vertices.
            for states in product(range(4),repeat=len(X0)):
                for yext in product(range(2),repeat=len(Y)):
                    adj={v:set() for v in range(k)}; X=set(X0)
                    def edge(a,b):
                        adj.setdefault(a,set()).add(b);adj.setdefault(b,set()).add(a)
                    for i in range(k):
                        j=(i+1)%k
                        if i in O:edge(i,j)
                        else:edge(i,'s'+str(i));edge('s'+str(i),j)
                    for i,state in zip(sorted(X0),states):
                        a='u'+str(i); b='w'+str(i)
                        edge(i,a);edge(a,b)
                        if state&1:X.add(a)
                        if state&2:X.add(b)
                    for i,state in zip(sorted(Y),yext):
                        if state:
                            for j in range(2):
                                a=f'y{i}.{j}';edge(i,a);X.add(a)
                    ds=allpairs(adj); N2=lambda v:{w for w in X if ds[v].get(w,999)<=2}
                    all_exhaust=True
                    for p in P:
                        a,b=p; assert 3<=ds[a][b]<=4,(k,O,Y,p,ds[a][b])
                        centers=set(cyc[p])|{'u'+str(a),'u'+str(b)}
                        assert len(centers)<=4
                        covered={w for v in centers for w in adj[v]|{v}}
                        assert N2(a)|N2(b)<=covered,(k,O,Y,p,states,yext,(N2(a)|N2(b))-covered)
                        counts['pair']+=1
                        all_exhaust &= (N2(a)|N2(b)==X)
                    counts['cases']+=1
                    if all_exhaust:
                        counts['exhausted']+=1
                        # Paths of length 3/4 guarantee distance >=3 even
                        # in a girth-seven supergraph.
                        if any(all(3<=ds[a][b]<=4 for a,b in combinations(t,2)) for t in combinations(X,3)):
                            counts['robust_triple']+=1;continue
                        # Diagnostic only: this exhaustion uses the local model,
                        # with no external shortcuts. The proof handles shortcuts.
                        assert any(X <= set().union(*(adj[v]|{v} for v in D)) for D in combinations(adj,3)),(k,O,Y,states,yext,X)
                        counts['three_cover']+=1
    assert counts=={'pair':12800,'cases':8704,'exhausted':265,'three_cover':34,'robust_triple':231}
    print(dict(counts))
if __name__=='__main__':check()
