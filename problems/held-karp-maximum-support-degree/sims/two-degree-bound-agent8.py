from fractions import Fraction
from itertools import combinations
from math import lcm
import numpy as np
from scipy.optimize import linprog
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path
_spec=spec_from_file_location("two_hub_review_agent8", Path(__file__).with_name("two-hub-review-agent8.py"))
_mod=module_from_spec(_spec); _spec.loader.exec_module(_mod)
rank_mod, witness = _mod.rank_mod, _mod.witness

def fib(t):
    F=[0,1]
    for _ in range(2,t+1):F.append(F[-1]+F[-2])
    D=F[t]; E={}; a=lambda i:2*i-2; b=lambda i:2*i-1
    def add(u,v,w):
        e=tuple(sorted((u,v))); assert e not in E and w>0; E[e]=w
    for i in range(1,t+1):add(a(i),b(i),D)
    for i in range(2,t):add(a(1),b(i),F[t-i])
    add(a(1),b(t),1)
    for i in range(3,t+1):
        add(a(i-1),a(i),F[t-i+1]);add(b(i-2),a(i),D-F[t-i+2])
    add(b(1),a(2),F[t-1]);add(b(t-1),b(t),D-1)
    return 2*t,D,E

def bound_check(n,D,E):
    E=dict(E); V=set(range(n))
    while True:
        adj={v:[] for v in V}
        for (u,v),w in E.items():adj[u].append((v,w));adj[v].append((u,w))
        assert all(sum(w for _,w in L)==2*D for L in adj.values())
        if max(map(len,adj.values()))<3:return False
        v=next((v for v,L in adj.items() if len(L)==2),None)
        if v is None:break
        (u,a),(w,b)=adj[v]; assert a==b==D
        del E[tuple(sorted((u,v)))];del E[tuple(sorted((w,v)))];e=tuple(sorted((u,w)));assert e not in E;E[e]=D;V.remove(v)
    N=len(V);delta=2*N-3-len(E);assert delta>=0
    unit={u for e,w in E.items() if w==D for u in e}
    assert len(unit)==2*sum(w==D for w in E.values())
    tested=0
    for r in V:
        m=len(adj[r]); U=sum(w==D and r not in e for e,w in E.items());a=U+1-m;assert a>=0
        for s in V-{r}:
            d=len(adj[s])
            if d>m:continue
            H=N-m-d;q=len(V-unit-{r,s});ell=d-int(s in unit)
            assert H>=2*delta
            assert D<=2*ell*3**(H-delta+a+q)
            assert D<=2*d*3**(2*N-3*m-d+1)
            tested+=1
    return tested

def random_lp():
    rng=np.random.default_rng(20261202)
    count=0;tested=0;max_D=1
    for n in range(6,11):
        edges=list(combinations(range(n),2)); C=[]
        for mask in range(1,1<<(n-1)):
            C.append([((mask>>u)^(mask>>v))&1 for u,v in edges])
        C=np.array(C,dtype=np.int64);A=np.array([[int(v in e) for e in edges] for v in range(n)],dtype=np.int64)
        for _ in range(80):
            cost=rng.integers(0,4,len(edges))
            sol=linprog(cost,A_ub=-C,b_ub=np.full(len(C),-2),A_eq=A,b_eq=np.full(n,2),bounds=(0,None),method='highs-ds')
            assert sol.success
            f=[Fraction(float(x)).limit_denominator(10000) for x in sol.x]; D=lcm(*(x.denominator for x in f));X=np.array([int(x*D) for x in f],dtype=np.int64)
            assert (X>=0).all() and (X<=D).all() and (A@X==2*D).all() and (C@X>=2*D).all()
            support=X>0;T=C[(C@X)==2*D][:,support]
            assert rank_mod(T.tolist())==sum(support)
            E={e:int(x) for e,x in zip(edges,X) if x};count+=1
            z=bound_check(n,D,E)
            if z:tested+=1;max_D=max(max_D,D)
    return count,tested,max_D

if __name__=='__main__':
    tests=0
    for t in range(3,31):
        tests+=bound_check(*fib(t))
        for n in (2*t+1,2*t+2):
            n,D,E,_=witness(n);tests+=bound_check(n,D,E)
    print('explicit families: 84; ordered hub pair tests:',tests)
    print('random LP: exact vertices, nonintegral reduced cases, max denominator:',random_lp())
