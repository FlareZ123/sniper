#!/usr/bin/env python3
"""Construct, minimize and test exact deterministic cograph automata."""
from functools import lru_cache
from itertools import product
from collections import Counter
from zir_module_dp_agent6 import EMPTY, SELECTED, combine, zir, mul, addpoly, graph, cotree, random_expr, exact_closure_summary
import random

OPS=((0,0),(2,1))

def close(base, func):
    states=list(base); have=set(states); i=0
    while i<len(states):
        a=states[i]
        for b in states[:i+1]:
            for k in (0,1):
                c=func(k,a,b)
                if c not in have:
                    states.append(c); have.add(c)
        i+=1
    return states


def minimize(states,func,outputs):
    idx={s:i for i,s in enumerate(states)}
    T=[[[idx[func(op,a,b)] for b in states] for a in states] for op in (0,1)]
    labels={o:i for i,o in enumerate(sorted(set(outputs)))}
    colors=[labels[o] for o in outputs]
    while True:
        sigs=[(colors[i],)+tuple(colors[j] for tr in T for j in tr[i])
              for i in range(len(states))]
        ids={s:i for i,s in enumerate(sorted(set(sigs)))}
        nxt=[ids[s] for s in sigs]
        if len(ids)==len(set(colors)):
            colors=nxt; break
        colors=nxt
    k=len(set(colors)); reps=[colors.index(i) for i in range(k)]
    t=[[[colors[tr[a][b]] for b in reps] for a in reps] for tr in T]
    for i,j in product(range(len(states)),repeat=2):
        for tr,u in zip(T,t):
            assert colors[tr[i][j]]==u[colors[i]][colors[j]]
    return colors,t,[outputs[r] for r in reps]


def automaton(joint=True, maximal=True):
    func=lambda k,a,b:combine(OPS[k],(a,b))
    base=close([EMPTY,SELECTED],func)
    assert len(base)==212
    outputs=[(zir(s),zir(s) and s[2]) if joint else (zir(s),) for s in base]
    colors,t,out=minimize(base,func,outputs)
    assert len(out)==(36 if joint else 25)
    if not maximal:
        return colors[:2],t,out
    @lru_cache(maxsize=500000)
    def image(op,s,mask):
        ans=0
        while mask:
            b=mask&-mask; mask^=b
            ans|=1<<t[op][s][b.bit_length()-1]
        return ans
    def aug_combine(op,a,b):
        s,am=a; t0,bm=b
        return (t[op][s][t0],image(op,t0,am)|image(op,s,bm))
    seed0,seed1=colors[:2]
    aug=close([(seed0,1<<seed1),(seed1,0)],aug_combine)
    assert len(aug)==(571 if joint else 114)
    def read_aug(a):
        s,m=a
        maximal=out[s][0] and not any(out[i][0] for i in range(len(out)) if m&(1<<i))
        return out[s]+(maximal,)
    ca,ta,oa=minimize(aug,aug_combine,[read_aug(a) for a in aug])
    assert len(oa)==(102 if joint else 68)
    return ca[:2],ta,oa


def count(expr,auto):
    seeds,T,outputs=auto
    def inner(e):
        if e is None:return {seeds[0]:[1],seeds[1]:[0,1]}
        q,(a,b)=e
        tab={}; op=OPS.index(q)
        for i,p in inner(a).items():
            for j,r in inner(b).items():
                addpoly(tab,T[op][i][j],mul(p,r))
        return tab
    ans={k:Counter() for k in ('zir','dominating_zir','maximal_zir','maximal_dominating_zir')}
    for k,p in inner(expr).items():
        z,d,m=outputs[k]
        for i,x in enumerate(p):
            if not x:continue
            if z:ans['zir'][i]+=x
            if d:ans['dominating_zir'][i]+=x
            if m:ans['maximal_zir'][i]+=x
            if m and d:ans['maximal_dominating_zir'][i]+=x
    return ans


def main():
    import networkx as nx
    auto=automaton()
    automaton(False,True)
    print('reachable base 212; minimized 25/36; augmented 114/571; minimized 68/102 PASS')
    n=0
    for g in nx.graph_atlas_g():
        if not len(g):continue
        adj=tuple(sum(1<<v for v in g.neighbors(u)) for u in range(len(g)))
        try:expr=cotree(adj)
        except ValueError:continue
        assert count(expr,auto)==exact_closure_summary(graph(expr))
        n+=1
    rng=random.Random(926042)
    for i in range(100):
        expr=random_expr(rng,rng.randrange(2,14),2)
        assert count(expr,auto)==exact_closure_summary(graph(expr))
    print(n,'atlas cographs and 100 seeded cographs through order 13 PASS')

if __name__=='__main__':main()
