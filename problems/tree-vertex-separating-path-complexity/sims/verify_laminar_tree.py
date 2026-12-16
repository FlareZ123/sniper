"""Reproduce the laminar matching and tree optimization development checks.
Python 3.10+, networkx, numpy, scipy. Run from this directory.
"""
from functools import lru_cache
from collections import defaultdict
from itertools import product,combinations,combinations_with_replacement
import random
import networkx as nx
import numpy as np
from scipy.optimize import milp,Bounds,LinearConstraint
from laminar_pairing import profile,obstruction,witness,brute,collisions,legal
from tree_polynomial import exceptional,tops,optimum as original
from tree_local_cost import optimum

@lru_cache(None)
def trees(n):
    if n==1:return ('0','1')
    a=[]
    for i in range(1,n//2+1):
        for l in trees(i):
            for r in trees(n-i):
                if i==n-i and l>r:continue
                a.append('('+l+r+')')
    return tuple(a)

def family(s):
    masks=[];stack=[];i=0;D=0
    for c in s:
        if c=='(':stack.append(0)
        elif c==')':
            m=stack.pop();masks.append(m)
            if stack:stack[-1]|=m
        else:
            m=1<<i;i+=1
            if stack:stack[-1]|=m
            if c=='1':D|=m
    return D,tuple(m for m in masks if m!=(1<<i)-1)

def matching_tests():
    R=random.Random(38);counts=defaultdict(int)
    for _ in range(12000):
        g=R.randint(2,6);d=[R.randint(1,5) for j in range(g)]
        if sum(d)%2 or sum(d)>16:continue
        F=[]
        for k in d:
            D,cl=family(R.choice(trees(k)))
            f={1<<j for j in range(k) if D>>j&1}
            f|={a for a in cl if R.random()<0.8}
            if R.random()<0.5:f.add((1<<k)-1)
            F.append(frozenset(f))
        pred=obstruction([profile(k,f) for k,f in zip(d,F)])
        ans=brute(d,F)
        assert (pred is None)==ans,(d,F,pred,ans)
        if ans:
            E=witness(d,F);assert E is not None and not collisions(E,F)
            assert len({s for e in E for s in e})==sum(d)
            assert all(legal(a,b,F) for a,b in E)
        counts[pred]+=1
    print('random matching',dict(counts))
    counts=defaultdict(int)
    for a,b in product(range(2,5),repeat=2):
        for p,q in product(range(1,4),repeat=2):
            if p!=q or 2*(a+b+p)>18:continue
            for flags in product((False,True),repeat=4):
                d=[a+b,a+b]+[1]*(p+q);F=[]
                for m,u,fl in [(a,b,flags[:2]),(b,a,flags[2:])]:
                    D=(1<<m)-1;U=((1<<(m+u))-1)^D
                    F.append(frozenset({1<<i for i in range(m)}|({D} if fl[0] else set())|({U} if fl[1] else set())))
                F += [frozenset({1})]*p+[frozenset()]*q
                pred=obstruction([profile(k,f) for k,f in zip(d,F)])
                if sum(d)<=14:assert (pred is None)==brute(d,F)
                if pred is None:assert not collisions(witness(d,F),F)
                counts[pred]+=1
    print('targeted matching',dict(counts))

def top_tests():
    R=random.Random(93);c=0
    for _ in range(50000):
        H=R.randint(1,15);g=R.randint(2,12);m=[0]*g;u=[0]*g
        for a in range(H):m[R.randrange(g)]+=1;u[R.randrange(g)]+=1
        P=[]
        for a,b in zip(m,u):
            d=a+b;D=(1<<a)-1;U=((1<<d)-1)^D;F={1<<i for i in range(a)}
            for s in (D,U,(1<<d)-1):
                if s.bit_count()>=2 and R.randrange(2):F.add(s)
            P.append(profile(d,F))
        if max(x[0] for x in P)>H:continue
        if sum(x[0]==H and x[2] for x in P)>=2:continue
        tm=tu=()
        for i,p in enumerate(P):tm=tops(tm,(i,p+(0,)),0);tu=tops(tu,(i,p+(0,)),1)
        assert exceptional(H,tm,tu)==(obstruction(P) is not None)
        c+=1
    print('top-two checks',c)

def independent(T,R,cover,ec,sc,wc,vc,cp,ce,cv,solve=optimum):
    paths=list(combinations_with_replacement(T,2));routes=[nx.shortest_path(T,u,v) for u,v in paths]
    sets=list(map(set,routes));es=[set(frozenset((u,v)) for u,v in zip(p,p[1:])) for p in routes]
    C=[];l=[];h=[]
    def add(a,lo,hi):C.append(a);l.append(lo);h.append(hi)
    for u,v in combinations(R,2):add([int((u in S)!=(v in S)) for S in sets],1,np.inf)
    if cover:
        for u in R:add([int(u in S) for S in sets],1,np.inf)
    for u in T:
        add([int(a==u)+int(b==u) for a,b in paths],0,cp[u])
        add([int(u in S) for S in sets],0,cv[u])
    for e in T.edges:
        e=frozenset(e);add([int(e in S) for S in es],0,ce[e])
    obj=[(sc[u] if u==v else ec[u]+ec[v])+sum(vc[w] for w in S)+sum(wc[e] for e in E) for (u,v),S,E in zip(paths,sets,es)]
    r=milp(np.array(obj,dtype=float),integrality=np.ones(len(paths)),bounds=Bounds(0,1),constraints=LinearConstraint(np.array(C,dtype=float),l,h),options={'time_limit':10})
    assert r.status in (0,2),r.message
    a,P=solve(T,R,cover,ec,sc,wc,vc,cp,ce,cv)
    b=round(r.fun) if r.status==0 else float('inf')
    assert a==b,(T.edges,R,cover,a,b,P)
    if a<float('inf'):
        idx=[paths.index(p if p in paths else p[::-1]) for p in P]
        vals=np.array(C)[:,idx].sum(axis=1)
        assert np.all(vals>=l) and np.all(vals<=h)
        assert sum(obj[i] for i in idx)==a
    return a<float('inf')

def tree_tests():
    count=0
    for n in range(1,8):
        for T in ([nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)):
            for c in (False,True):
                ec={v:1 for v in T};sc={v:2 for v in T};vc={v:0 for v in T};wc={frozenset(e):0 for e in T.edges}
                cp={v:2*n for v in T};cv={v:n for v in T};ce={frozenset(e):n for e in T.edges}
                assert independent(T,set(T),c,ec,sc,wc,vc,cp,ce,cv)
                if n<=6:
                    def old(T,R,cover,*args):
                        a,P=original(T,cover);return 2*a,P
                    assert independent(T,set(T),c,ec,sc,wc,vc,cp,ce,cv,old)
                count+=1
    print('unweighted both-variant trees through order seven',count)
    RNG=random.Random(938);cnt=good=0
    for n in range(1,8):
        for _ in range(100):
            T=nx.random_labeled_tree(n,seed=RNG.randrange(2**32)) if n>1 and hasattr(nx,'random_labeled_tree') else (nx.random_tree(n,seed=RNG.randrange(2**32)) if n>1 else nx.empty_graph(1))
            R={v for v in T if RNG.random()<0.8};cover=bool(RNG.randrange(2))
            ec={v:RNG.randrange(4) for v in T};sc={v:RNG.randrange(5) for v in T};vc={v:RNG.randrange(3) for v in T};wc={frozenset(e):RNG.randrange(3) for e in T.edges}
            cp={v:RNG.randrange(2*n+1) if RNG.random()<0.45 else 2*n for v in T};cv={v:RNG.randrange(n+1) if RNG.random()<0.3 else n for v in T};ce={frozenset(e):RNG.randrange(n+1) if RNG.random()<0.4 else n for e in T.edges}
            good+=independent(T,R,cover,ec,sc,wc,vc,cp,ce,cv);cnt+=1
    print('weighted tests',cnt,'feasible',good,'infeasible',cnt-good)

if __name__=='__main__':
    matching_tests();top_tests();tree_tests()
