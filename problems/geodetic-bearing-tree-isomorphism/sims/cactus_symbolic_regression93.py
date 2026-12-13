from cactus_symbolic93 import *
import random,numpy as np
from scipy.optimize import milp,Bounds,LinearConstraint
rng=random.Random(931214)
N=0
for ell in (0,1,2,3):
    T=topologies(2,ell);C=cases(T)
    # Independently enumerate all permutations of degrees, check canonicalization count.
    def brute(T):
        deg=Counter(v for e in T.edges() for v in e)
        X=tuple(i for i in range(T.n) if deg[i]==3);Y=tuple(i for i in range(T.n) if deg[i]==1)
        return min(tuple(sorted(edge(p[u],p[v]) for u,v in T.edges())) for q,s in product(permutations(X),permutations(Y)) for p in (dict(zip(q+s,X+Y)),))
    assert len({brute(t) for t in T})==len(T)
    for t in T:
        maps=topo_isos(t,t); deg=Counter(v for e in t.edges() for v in e)
        X=tuple(i for i in range(t.n) if deg[i]==3);Y=tuple(i for i in range(t.n) if deg[i]==1)
        brute_maps={tuple(dict(zip(X+Y,q+s))[v] for v in range(t.n)) for q,s in product(permutations(X),permutations(Y)) if tuple(sorted(edge(dict(zip(X+Y,q+s))[u],dict(zip(X+Y,q+s))[v]) for u,v in t.edges()))==t.edges()}
        assert set(maps)==brute_maps
    solved=0;bad=0;sample=0
    for a in C:
        d=len(a.T.edges());E=a.eq;I=a.iq
        F=np.array(E+I,dtype=float);c=F[:,-1];A=F[:,:-1];lo=-c;hi=np.concatenate((-c[:len(E)],np.full(len(I),np.inf)))
        for k in range(12):
            objective=np.array([rng.randint(1,20) for _ in range(d)],float)
            if k>0: objective=np.array([rng.randint(-10,10) for _ in range(d)],float)
            res=milp(objective,integrality=np.ones(d),bounds=Bounds(np.ones(d),np.full(d,20)),constraints=LinearConstraint(A,lo,hi),options={'time_limit':2.0})
            if not res.success:continue
            x=tuple(int(round(y)) for y in res.x)
            assert all(ev(f,x)==0 for f in E) and all(ev(f,x)>=0 for f in I)
            G=expand(a,x)
            assert all(weighted_tree(t,x)==bfs_card(G,r,True) for r,t in enumerate(a.cards)),(ell,a.id,x)
            sample+=1
            if k==0:solved+=1
    N+=sample
    print('leaves',ell,'topologies',len(T),'chambers',len(C),'minimum sample',solved,'exact BFS samples',sample,flush=True)
print('TOTAL',N)
