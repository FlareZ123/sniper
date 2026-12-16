"""Small exact boundary-state DP for vertex path separation, edge load <=K.
Direct enumeration of pairings, for testing the state characterization.
Dependencies: networkx, numpy, scipy for the independent MILP tests.
"""
from itertools import product, combinations, combinations_with_replacement
import networkx as nx

def optimum(T,K,cover=False):
    Emax=int(not cover)
    def dp(v,p):
        children=[dp(w,v) for w in T[v] if w!=p]
        ans={}
        for k in range(K+1 if p is not None else 1):
            options=[]
            for table in children:
                rows=[]
                for (a,F,e),c in table.items():
                    for ty in product(range(-2,k), repeat=a):
                        # -2 interchild, -1 terminate, >=0 parent label
                        P=[x for x in ty if x>=0]
                        if len(P)!=len(set(P)):continue
                        used=sum(1<<x for x in P)
                        rows.append((a,F,e,c,ty,used))
                options.append(rows)
            for cfg in product(*options):
                used=0;good=True;e=sum(x[2] for x in cfg)
                if e>Emax:continue
                for row in cfg:
                    if used&row[-1]:good=False;break
                    used|=row[-1]
                if not good:continue
                I=[(i,j) for i,row in enumerate(cfg) for j,t in enumerate(row[4]) if t==-2]
                Z=[(i,j) for i,row in enumerate(cfg) for j,t in enumerate(row[4]) if t==-1]
                if len(I)%2:continue
                q=len(I)//2;z=len(Z)
                mp={(i,j):t for i,row in enumerate(cfg) for j,t in enumerate(row[4]) if t>=0}
                mp.update({stub:k+q+j for j,stub in enumerate(Z)})
                def pair(todo,num):
                    if not todo:
                        seen=set();Fout=set()
                        for i,row in enumerate(cfg):
                            for f in row[1]:
                                s=sum(1<<mp[i,j] for j in range(row[0]) if f>>j&1)
                                if s in seen:return
                                seen.add(s)
                                if s<(1<<k):Fout.add(s)
                        for b in (0,1):
                            h=k+q+z+b;H=(1<<h)-1
                            if H in seen:continue
                            ee=e+int(h==0)
                            if ee>Emax:continue
                            FF=Fout|({H} if h==k and h>0 else set())
                            key=k,frozenset(FF),ee
                            cost=sum(row[3] for row in cfg)+q+z+b
                            if cost<ans.get(key,float('inf')):ans[key]=cost
                        return
                    s=todo[0]
                    for j,t in enumerate(todo[1:],1):
                        if s[0]==t[0]:continue
                        mp[s]=mp[t]=k+num
                        pair(todo[1:j]+todo[j+1:],num+1)
                        del mp[s],mp[t]
                pair(I,0)
        return ans
    if not T:return 0
    return min(dp(next(iter(T)),None).values())

def milp_optimum(T,K,cover=False):
    import numpy as np
    from scipy.optimize import milp,Bounds,LinearConstraint
    nodes=list(T); edges=list(T.edges)
    paths=[nx.shortest_path(T,u,v) for u,v in combinations_with_replacement(nodes,2)]
    sets=list(map(set,paths))
    edge_sets=[set(frozenset((a,b)) for a,b in zip(p,p[1:])) for p in paths]
    A=np.array([[int((u in p)!=(v in p)) for p in sets] for u,v in combinations(nodes,2)],dtype=float)
    if cover:A=np.vstack([A,np.array([[int(u in p) for p in sets] for u in nodes])])
    B=np.array([[int(frozenset(e) in p) for p in edge_sets] for e in edges],dtype=float)
    C=np.vstack([A,B]);l=np.r_[np.ones(len(A)),np.full(len(B),-np.inf)]
    u=np.r_[np.full(len(A),np.inf),np.full(len(B),K)]
    m=len(paths)
    r=milp(np.ones(m),integrality=np.ones(m),bounds=Bounds(0,1),constraints=LinearConstraint(C,l,u),options={'time_limit':10})
    assert r.status==0,r.message
    return round(r.fun)

def check_marked_lemma():
    from functools import lru_cache
    @lru_cache(None)
    def feasible(groups):
        groups=tuple(g for g in groups if g[0]); n=sum(d for d,m in groups)
        if n==0:return True
        if n%2:return False
        d,m=groups[0]; mark=bool(m)
        for i,(e,r) in enumerate(groups[1:],1):
            for t in (0,1):
                if (t and not r) or (not t and e==r) or (t and mark):continue
                arr=list(groups);arr[0]=(d-1,m-int(mark));arr[i]=(e-1,r-t)
                if feasible(tuple(sorted(g for g in arr if g[0]))):return True
        return False
    count=0
    patterns=[(d,m) for d in range(1,5) for m in range(d+1)]
    for h in range(1,7):
        for G in combinations_with_replacement(patterns,h):
            s=sum(d for d,m in G)
            if s>14 or s%2:continue
            q=s//2; pred=max(d for d,m in G)<=q and sum(m for d,m in G)<=q
            assert feasible(G)==pred,(G,pred)
            count+=1
    print(count,'marked-degree multisets checked')

if __name__=='__main__':
    count=0
    for n in range(2,8):
        for T in nx.nonisomorphic_trees(n):
            if max(dict(T.degree()).values())>3:continue
            for k in (0,1,2):
                for cover in (False,True):
                    a=optimum(T,k,cover);b=milp_optimum(T,k,cover)
                    assert a==b,(n,k,cover,a,b)
                    count+=1
    print(count,'boundary DP/MILP comparisons')
    check_marked_lemma()
