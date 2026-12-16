#!/usr/bin/env python3
"""Exact certificate for the shape-dependent root-only maturity frontier.
Compile frontier_dp12.cpp with c++ -O3 -std=c++17 -o frontier_dp12.
Run this script with Python 3 (standard library only). All acceptance tests are exact.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
import subprocess
C=10**6; G=10**12; B=999999
LEAF=(); BUD=(LEAF,)
@lru_cache(None)
def size(t):return 1+sum(map(size,t))
def add_orbits(tree):
    yield tuple(sorted((*tree,LEAF))),len(tree)
    for child in sorted(set(tree)):
        i=tree.index(child)
        for new,c in add_orbits(child):
            yield tuple(sorted((*tree[:i],*tree[i+1:],new))),c
@lru_cache(None)
def routes(tree):
    d=defaultdict(lambda:[0,0])
    for new,c in add_orbits(tree):d[new][0]+=1;d[new][1]+=c
    return {k:tuple(v) for k,v in sorted(d.items())}
def params(t):return tuple(sum(v[i] for v in routes(t).values()) for i in range(2))
@lru_cache(None)
def shapes(n):
    if n==1:return (LEAF,)
    return tuple(sorted({s for t in shapes(n-1) for s in routes(t)}))
def rate(pair,A):return pair[0]*A+pair[1]*C
def prob(tree,new,A):return F(rate(routes(tree)[new],A),rate(params(tree),A))
def dags(Q):
    E=[];D=[];targets=[]
    for t in sorted(Q,key=lambda t:(size(t),t)):
        S=set(routes(t))-Q
        if S:
            anc={t}
            for k in range(size(t)-1,1,-1):
                anc|={s for s in Q if size(s)==k and any(z in anc for z in routes(s))}
            dag=sorted(anc,key=lambda t:(size(t),t))
            assert dag[0]==BUD and dag[-1]==t
            E.append(t);D.append(dag);targets.append(sorted(S))
    return E,D,targets

def rundag(dag,types,K,L,A):
    queries=[(len(t)+1,t.count(LEAF),tuple(t.count(s) for s in dag)) for t in types]
    groups=defaultdict(list)
    for query in sorted(set(queries)):groups[sum(query[2])].append(query)
    inp=[];order=[]
    for w0,qq in sorted(groups.items()):
        inp.append(' '.join(map(str,[K+w0,len(dag),len(qq),A,B,C,G])))
        for i,t in enumerate(dag):
            v=[rate(params(t),A),rate(params(t),L),rate(params(t),A)]
            for new in dag[i+1:]:
                pair=routes(t).get(new,(0,0));v.extend((rate(pair,L),rate(pair,A)))
            inp.append(' '.join(map(str,v)))
        for d,j,w in qq:inp.append(' '.join(map(str,(K,d,j,*w))));order.append((d,j,w))
    exe=str(Path(__file__).with_name('frontier_dp12'))
    raw=subprocess.run([exe],input='\n'.join(inp)+'\n',text=True,check=True,capture_output=True).stdout.splitlines()
    assert len(raw)==len(order)
    vals={q:F(int(x),G) for q,x in zip(order,raw)}
    return [vals[q] for q in queries]

def check(K,L,A,numerators,extra):
    Q=set(t for n in range(2,6) for t in shapes(n))|{shapes(6)[i] for i in extra}
    E,D,T=dags(Q);types=sorted(set(u for ts in T for u in ts))
    assert all(c==LEAF or c in Q for u in types for c in u)
    assert len(numerators)==len(types)
    v=[F(z,10**10) for z in numerators];assert all(z>0 for z in v)
    V=list(zip(*(rundag(dag,types,K,L,A) for dag in D)))
    weights=dict(zip(types,v));val=dict(weights)
    for t in sorted(Q,key=lambda t:(size(t),t),reverse=True):
        means=[sum(prob(t,u,z)*val[u] for u in routes(t)) for z in [L,A]]
        val[t]=F(rate(params(t),A),rate(params(t),A)+B)*max(means)
    rv=[max(sum(prob(t,u,z)*weights[u] for u in ts) for z in [L,A]) for t,ts in zip(E,T)]
    err=F(A,B)*F(A,A+B)**K*val[BUD]
    margins=[vi-sum(x*y for x,y in zip(row,rv))-err for vi,row in zip(v,V)]
    assert min(margins)>0,(K,L,A)
    print('PASS',K,L,A,'active',len(Q),'terminal servers',len(E),'types',len(types),'slack>',float(min(margins)),'tail',float(err),flush=True)

CASES=[
(16,1203500,1204000,[2856061653,5228073333,5227010801,5622169674,7223743978,6747141689,5556510852,7814600063,7390035381,8976495890,7238846100,8908514221,4721772041,7081901287,7362657546,8963517374,8212857250,6584170294,8839325952,8413785212,10000000000]),
(16,1204000,1204300,[2857285033,5229721429,5228657749,5623889685,7225304028,6749110173,5558195274,7816178068,7391575223,8977557522,7240743750,8910251786,4723214690,7083322354,7364042102,8964415145,8214201964,6585495486,8840110298,8414590354,10000000000]),
(17,1204300,1204500,[2858111289,5230863867,5229799012,5625084565,7226400595,6750480543,5559354533,7817292095,7392639885,8978309014,7242062266,8911474060,4724177179,7084292466,7364986628,8965044151,8215129489,6586370345,8840645333,8415120626,10000000000]),
]
if __name__=='__main__':
    assert [len(shapes(n)) for n in range(1,8)]==[1,1,2,4,9,20,48]
    assert shapes(6)[0]==(LEAF,)*5
    for K,L,A,v in CASES:check(K,L,A,v,[0])
