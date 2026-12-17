"""Direct exact-statistic bijections by signed cap lifting, without recursion."""
from dataclasses import dataclass
from collections import Counter
from itertools import combinations
import random
import networkx as nx
from chain_bijection_agent1 import State, stats, pack, unpack, left, swap, check_state, reduction
from twin_bijection_agent1 import twin_stats, twin_left, twin_unpack, twin_pack, is_star


@dataclass
class Lift:
    a: int
    b: int
    patch: State


def sign(X,s,t):
    return (s-X.a+t-X.b+len(X.patch.S)+len(X.patch.T))%2


def transpose(X): return Lift(X.b,X.a,swap(X.patch))


def cap_toggle(X,G,s,t,measure):
    """On a cap-bounded fixed point, cancel a deficient exact statistic."""
    a,b=measure(G)
    assert a<=X.a<=s and b<=X.b<=t and s-X.a in (0,1) and t-X.b in (0,1)
    if a<s: return Lift(2*s-1-X.a,X.b,X.patch)
    if b<t: return Lift(X.a,2*t-1-X.b,X.patch)
    return None


def left_exact(X,s,t,twin=False):
    Y=twin_left(X.patch,X.a,X.b) if twin else left(X.patch,X.a,X.b)
    if Y is not None: return Lift(X.a,X.b,Y)
    if twin:
        G,S,T=twin_unpack(X.patch,X.a,X.b)
        assert nx.is_connected(G) and not S and not T and not is_star(G)
        return cap_toggle(X,G,s,t,twin_stats)
    G,marks=unpack(X.patch,X.b)
    assert not marks
    return cap_toggle(X,G,s,t,stats)


METRICS=Counter()


def exact_swap(G,validate=False):
    s,t=stats(G); n=len(G)
    if n<=2 or s==t: return G.copy()
    X=Lift(s,t,pack(G,{},t)); steps=0
    while True:
        if validate: check_state(X.patch,X.a,X.b,n)
        Y=left_exact(transpose(X),t,s)
        if Y is None:
            Z=transpose(X); H,marks=unpack(Z.patch,Z.b)
            assert not marks and stats(H)==(t,s)
            METRICS['swap_calls']+=1; METRICS['swap_steps']+=steps;METRICS['swap_max']=max(METRICS['swap_max'],steps)
            return H
        Y=transpose(Y)
        if validate: assert sign(X,s,t)!=sign(Y,s,t)
        X=left_exact(Y,s,t); assert X is not None
        if validate: assert sign(X,s,t)!=sign(Y,s,t)
        steps+=2


def exact_twin(G,reverse=False,validate=False):
    assert len(G)>=3 and not is_star(G)
    s,t=twin_stats(G) if reverse else stats(G); n=len(G)
    X=Lift(s,t,twin_pack(G,[],[]) if reverse else pack(G,{},t));steps=0
    while True:
        if validate: check_state(X.patch,X.a,X.b,n)
        Y=left_exact(X,s,t,not reverse)
        if Y is None:
            if reverse:
                H,marks=unpack(X.patch,X.b); assert not marks and stats(H)==(s,t)
            else:
                H,S,T=twin_unpack(X.patch,X.a,X.b); assert not S and not T and twin_stats(H)==(s,t)
            assert not is_star(H)
            METRICS['twin_calls']+=1;METRICS['twin_steps']+=steps;METRICS['twin_max']=max(METRICS['twin_max'],steps)
            return H
        if validate: assert sign(X,s,t)!=sign(Y,s,t)
        X=left_exact(Y,s,t,reverse); assert X is not None
        if validate: assert sign(X,s,t)!=sign(Y,s,t)
        steps+=2


def verify(G,rng):
    s,t=stats(G);H=exact_swap(G,True)
    assert stats(H)==(t,s) and len(H)==len(G) and nx.is_connected(H)
    assert nx.is_isomorphic(G,exact_swap(H,True))
    assert nx.is_isomorphic(reduction(G),reduction(H))
    p=list(G);rng.shuffle(p);L=nx.relabel_nodes(G,dict(zip(G,p)))
    assert nx.is_isomorphic(H,exact_swap(L,True))
    if len(G)>=3 and not is_star(G):
        H=exact_twin(G,False,True)
        assert len(H)==len(G) and twin_stats(H)==stats(G)
        assert nx.is_isomorphic(G,exact_twin(H,True,True))
        assert nx.is_isomorphic(H,exact_twin(L,False,True))
        H=exact_twin(G,True,True)
        assert stats(H)==twin_stats(G)
        assert nx.is_isomorphic(G,exact_twin(H,False,True))


def main():
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--random',type=int,default=200);p.add_argument('--max-order',type=int,default=25)
    args=p.parse_args();rng=random.Random(274371)
    count=0
    for G in nx.graph_atlas_g():
        if G and nx.is_connected(G):verify(G,rng);count+=1
    for _ in range(args.random):
        n=rng.randrange(3,args.max_order+1);G=nx.random_labeled_tree(n,seed=rng.randrange(2**32)); density=rng.choice([.0,.03,.1,.25,.5,.9])
        for u,v in combinations(G,2):
            if rng.random()<density:G.add_edge(u,v)
        verify(G,rng)
    print('atlas connected classes',count,'random connected candidates',args.random,'max order',args.max_order)
    print('metrics',dict(METRICS)); print('PASS: direct exact cap-lift, both directions, relabeling, reduction')

if __name__=='__main__':main()
