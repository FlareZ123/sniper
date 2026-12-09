"""Independent exhaustive pairing and directed endpoint-pair binary MILP checks."""
import random,itertools,math,sys
from collections import Counter
from directed_tree_separation import *
import networkx as nx
import numpy as np
from scipy.optimize import milp,Bounds,LinearConstraint
rng=random.Random(222022)

def random_family(d):
    F=[];blocks=[1<<i for i in range(d)];F+=blocks
    while len(blocks)>1:
        a=blocks.pop(rng.randrange(len(blocks)));b=blocks.pop(rng.randrange(len(blocks)));blocks.append(a|b);F.append(a|b)
    return frozenset(a for a in F if rng.randrange(2))

def brute_pair(G):
    L=[(i,k) for i,(s,d,F,D) in enumerate(G) if not s for k in range(d)]
    R=[(i,k) for i,(s,d,F,D) in enumerate(G) if s for k in range(d)]
    def mark(a):return 1<<a[1] in G[a[0]][2]
    for P in itertools.permutations(R):
        E=list(zip(L,P))
        if any((mark(a) and mark(b)) or (G[a[0]][3] and G[b[0]][3]) for a,b in E):continue
        labels={a:i for i,edge in enumerate(E) for a in edge};seen=set();ok=True
        for i,(s,d,F,D) in enumerate(G):
            for C in F:
                x=frozenset(labels[i,k] for k in range(d) if C>>k&1)
                if x in seen:ok=False;break
                seen.add(x)
            if not ok:break
        if ok:return True
    return False

def check_pairing(n=3000):
    counts=Counter()
    for t in range(n):
        H=rng.randrange(1,8);G=[];S=[];zs=[]
        for side in range(2):
            z=rng.randrange(H+1);zs.append(z);d=H-z;g=[]
            while d:
                k=rng.randrange(1,d+1);d-=k;g.append((side,k,random_family(k),False))
            g.append((side,z,frozenset(),True));G+=g;st=ZERO
            for s,k,F,D in g:st=add_side(st,profile(k,F))
            S.append(st)
        truth=brute_pair(G);pred=allowed(*S,H,*zs);result=match(G)
        assert truth==pred==(result is not None),(G,truth,pred,result)
        counts[truth]+=1
    print('pairing brute checks',n,counts,flush=True)

def truth(V,A,R,cover,sc,tc,bc,vc,ec,cs,ct,cv,ce,ns):
    G=nx.DiGraph();G.add_nodes_from(V);G.add_edges_from(A);A=list(A);P=[];W=[]
    for a in V:
        for b in nx.descendants(G,a)|{a}:
            if a==b and a in ns:continue
            p=nx.shortest_path(G,a,b);P.append((a,b));W.append(set(p))
    if not P:
        return 0 if len(R)<=int(not cover) else math.inf
    X=[];L=[];U=[]
    def row(x,l,u):X.append(x);L.append(l);U.append(u)
    for a,b in itertools.combinations(R,2):row([int((a in p)!=(b in p)) for p in W],1,math.inf)
    for a in R:
        if cover:row([int(a in p) for p in W],1,math.inf)
    for a in V:
        row([int(u==a) for u,v in P],0,cs[a]);row([int(v==a) for u,v in P],0,ct[a]);row([int(a in p) for p in W],0,cv[a])
    for a,b in A:row([int(a in p and b in p) for p in W],0,ce[a,b])
    C=[(bc[a] if a==b else sc[a]+tc[b])+sum(vc[v] for v in p)+sum(ec[u,v] for u,v in A if u in p and v in p) for (a,b),p in zip(P,W)]
    res=milp(np.array(C,dtype=float),integrality=np.ones(len(P)),bounds=Bounds(0,1),constraints=LinearConstraint(np.array(X),L,U))
    if res.status==2:return math.inf
    assert res.success,res
    return round(res.fun)

def run(T,A,cover,weighted):
    V=list(T);n=len(V);R=set(V) if not weighted else {v for v in V if rng.randrange(4)}
    sc={v:rng.randrange(4) if weighted else 1 for v in V};tc={v:rng.randrange(4) if weighted else 1 for v in V};bc={v:rng.randrange(6) if weighted else 2 for v in V};vc={v:rng.randrange(4) if weighted else 0 for v in V};ec={e:rng.randrange(4) if weighted else 0 for e in A}
    cs={v:rng.randrange(n+1) if weighted else n for v in V};ct={v:rng.randrange(n+1) if weighted else n for v in V};cv={v:rng.randrange(n+1) if weighted else n for v in V};ce={e:rng.randrange(n+1) if weighted else n for e in A};ns={v for v in V if weighted and rng.randrange(5)==0}
    pred,w=optimum(V,A,R,cover,sc,tc,bc,vc,ec,cs,ct,cv,ce,ns)
    real=truth(V,A,R,cover,sc,tc,bc,vc,ec,cs,ct,cv,ce,ns)
    assert real==pred,(T.edges,A,R,cover,real,pred,w,sc,tc,bc,vc,ec,cs,ct,cv,ce,ns)
    # Independently validate the path list and all inequalities.
    if not math.isinf(pred):
        assert len(w)==len(set(w));G=nx.DiGraph();G.add_nodes_from(V);G.add_edges_from(A);W=[set(nx.shortest_path(G,a,b)) for a,b in w]
        sig=[tuple(i for i,p in enumerate(W) if a in p) for a in R];assert len(set(sig))==len(R) and (not cover or all(sig))
        for a in V:
            assert sum(u==a for u,v in w)<=cs[a] and sum(v==a for u,v in w)<=ct[a] and sum(a in p for p in W)<=cv[a]
            assert a not in ns or (a,a) not in w
        for a,b in A:assert sum(a in p and b in p for p in W)<=ce[a,b]
        cost=sum((bc[a] if a==b else sc[a]+tc[b])+sum(vc[v] for v in p)+sum(ec[u,v] for u,v in A if u in p and v in p) for (a,b),p in zip(w,W));assert cost==pred
    return math.isfinite(pred)

def check_tree():
    count=0
    for n in range(1,7):
        trees=[nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)
        for T in trees:
            E=list(T.edges)
            for mask in range(1<<len(E)):
                A=[(b,a) if mask>>i&1 else (a,b) for i,(a,b) in enumerate(E)]
                for cover in (False,True):assert run(T,A,cover,False);count+=1
        print('all orientations through',n,'cases',count,flush=True)
    weighted=Counter()
    for t in range(500):
        n=rng.randrange(1,9);T=nx.from_prufer_sequence([rng.randrange(n) for _ in range(n-2)]) if n>1 else nx.empty_graph(1);A=[(b,a) if rng.randrange(2) else (a,b) for a,b in T.edges]
        weighted[run(T,A,bool(rng.randrange(2)),True)]+=1
        if t%100==99:print('weighted',t+1,weighted,flush=True)
    print('PASS all oriented-tree MILP comparisons',count,weighted,flush=True)

if __name__=='__main__':
    check_pairing();check_tree()
