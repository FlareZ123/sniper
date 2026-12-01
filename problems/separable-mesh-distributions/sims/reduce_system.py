#!/usr/bin/env python3
from collections import Counter, defaultdict
from itertools import product
import sys
import sympy as sp
import networkx as nx
from mesh_algebraic import system,bounded
from mesh_dp import params

# Reduce the grammar, retaining the positive x-adic branch.
def reduce(mask,theta=0):
    states,rules,initial,output=system(mask,theta)
    # Delete states with no finite tree, by Boolean fixed point.
    positive=set(initial)
    while True:
        d={s for s in states if any(L in positive and R in positive for L,R,w in rules[s])}
        p=positive|d
        if p==positive:break
        positive=p
    states=[s for s in states if s in positive]
    rules={s:[(L,R,w) for L,R,w in rules[s] if L in positive and R in positive] for s in states}
    output=[s for s in output if s in positive]
    # Partition by signatures of equations, allowing identical children to merge.
    q={s:int(initial.get(s,-1))+1 for s in states}
    while True:
        sig={s:(initial.get(s,-1),tuple(sorted(Counter((min(q[L],q[R]),max(q[L],q[R]),w) for L,R,w in rules[s]).items()))) for s in states}
        sigclasses={h:i for i,h in enumerate(sorted(set(sig.values())))}
        q2={s:sigclasses[sig[s]] for s in states}
        if len(set(q.values()))==len(set(q2.values())):q=q2;break
        q=q2
    cstates=defaultdict(list)
    for s,i in q.items():cstates[i].append(s)
    n=len(cstates)
    assert sorted(cstates)==list(range(n))
    x,t=sp.symbols('x t'); z=sp.symbols(f'Y0:{n}')
    eq=[sp.Integer(0)]*n
    for i,ss in cstates.items():
        s=ss[0]
        if s in initial: eq[i]+=x*t**initial[s]
        eq[i]+=sum(z[q[L]]*z[q[R]]*t**w for L,R,w in rules[s])
    out=sum(z[q[s]] for s in output)
    # Remove unreachable state classes.
    dep=nx.DiGraph()
    dep.add_nodes_from(z)
    for i,s in enumerate(z):
        for v in eq[i].free_symbols&set(z):dep.add_edge(s,v)
    reachable=set()
    for v in out.free_symbols&set(z):reachable|={v}|nx.descendants(dep,v)
    dep=dep.subgraph(reachable).copy()
    C=list(nx.strongly_connected_components(dep))
    outdep=nx.condensation(dep,C)
    blocks=[C[i] for i in reversed(list(nx.topological_sort(outdep)))]
    return out,dict(zip(z,eq)),blocks,cstates


def describe(mask,theta=0):
    out,eq,blocks,cstates=reduce(mask,theta)
    x,t=sp.symbols('x t')
    print('mask',mask, 'out=',out,'sizes',tuple(map(len,blocks)))
    for b in blocks:
        print('block',sorted(map(str,b)))
        for v in sorted(b,key=str): print(v,'=',eq[v], cstates[int(str(v)[1:])])

if __name__=='__main__':
 if len(sys.argv)>1:
    describe(int(sys.argv[1]))
 else:
    stat=Counter();nl=Counter(); maxs=[]
    for m in range(512):
        A,B,_=params(m,0)
        if not (bounded(A) or bounded(B)):continue
        out,eq,blocks,cstates=reduce(m)
        nonlinear=tuple(sorted(len(b) for b in blocks if any(sp.Poly(eq[s],*b).total_degree()>1 for s in b)))
        nl[nonlinear]+=1
        stat[tuple(sorted(map(len,blocks)))]+=1
        maxs.append((max(nonlinear,default=0),m))
    print('nonlinear SCC sizes',nl)
    print('all blocks',stat)
    print('largest',sorted(maxs,reverse=True)[:20])
