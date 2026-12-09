import json,sys,itertools as it,collections as co,time
import networkx as nx
from census import cross

def solve(case):
    D=case['D'];n=len(D);H=case['H'];comps=case['comps'];L=case['long'];
    # Each slot has upper bounds on distance to terminals from its prescribed paths.
    labels=[];paths=[];edges=[tuple(p) for p in H];forbid=[]
    for U,_ in comps:
        k=len(labels);labels.append({a:1 for a in U})
        edges.extend((a,n+k) for a in U)
    for a,b in L:
        ell=D[a][b];P=[]
        for x in range(1,ell):
            P.append(len(labels));labels.append({a:x,b:ell-x})
        paths.append(P);Q=[a]+[n+k for k in P]+[b]
        edges.extend(zip(Q,Q[1:]));forbid.extend(it.combinations(P,2))
    k=len(labels)
    bad=set(tuple(sorted(p)) for p in forbid)
    for i,j in it.combinations(range(k),2):
        if any(D[a][b]>x+y for a,x in labels[i].items() for b,y in labels[j].items()):bad.add((i,j))
    obligations=[]
    for i,p in enumerate(L):
        for j,q in enumerate(L[:i]):
            if cross(p,q):obligations.append(tuple((a,b) for a in paths[i] for b in paths[j] if tuple(sorted((a,b))) not in bad))
        for j,(U,F) in enumerate(comps):
            if any(cross(p,q) for q in it.combinations(U,2)):
                obligations.append(tuple((j,a) for a in paths[i] if tuple(sorted((j,a))) not in bad))
    if any(not q for q in obligations):return False,0,None
    seen=set();nodes=0
    def merge(state,a,b):
        x,y=state[a],state[b]
        if x==y:return state
        if x>y:x,y=y,x
        if any((i,j) in bad or (j,i) in bad for i in range(k) if state[i]==x for j in range(k) if state[j]==y):return None
        return tuple(x if v==y else v for v in state)
    def graph(state):
        g=nx.Graph();g.add_nodes_from(range(n));g.add_nodes_from(n+s for s in set(state))
        rep=lambda a: a if a<n else n+state[a-n]
        for a,b in edges:
            x,y=rep(a),rep(b)
            if x!=y:g.add_edge(x,y)
        return g
    def rec(state):
        nonlocal nodes
        if state in seen:return None
        seen.add(state);nodes+=1
        g=graph(state)
        for a in range(n):
            d=nx.single_source_shortest_path_length(g,a)
            if any(d.get(b,10**9)<D[a][b] for b in range(n)):return None
        # All crossing obligations must be met. Choose minimum branching.
        opts=None
        for O in obligations:
            if any(state[a]==state[b] for a,b in O):continue
            M=set(s for a,b in O if (s:=merge(state,a,b)) is not None)
            if not M:return None
            if opts is None or len(M)<len(opts):opts=M
        if opts is not None:
            for s in sorted(opts):
                res=rec(s)
                if res is not None:return res
            return None
        # Apex planarity; an obstruction must identify two of its internal vertices.
        g.add_edges_from((n+k,a) for a in range(n))
        planar,cert=nx.check_planarity(g,counterexample=True)
        if planar:return state
        internal=[v-n for v in cert if n<=v<n+k]
        for a,b in it.combinations(internal,2):
            s=merge(state,a,b)
            if s is not None:
                res=rec(s)
                if res is not None:return res
        return None
    res=rec(tuple(range(k)))
    return res is not None,nodes,res

if __name__=='__main__':
 for n in range(8,int(sys.argv[1])+1):
    cases=json.load(open(f'/tmp/a78/cases{n}.json'));cnt=co.Counter();t=time.time();no=[];maxnodes=0
    for i,c in enumerate(cases):
        res,nodes,cert=solve(c);cnt[res]+=1;maxnodes=max(maxnodes,nodes)
        if not res:no.append(c)
        if i%50==0:print(n,i,dict(cnt),'maxnodes',maxnodes,'elapsed',round(time.time()-t,2),flush=True)
    print('RESULT',n,dict(cnt),'maxnodes',maxnodes,'elapsed',time.time()-t,flush=True)
    json.dump(no,open(f'/tmp/a78/no{n}.json','w'))
