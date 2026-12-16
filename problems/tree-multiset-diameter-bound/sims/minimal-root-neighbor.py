#!/usr/bin/env python3
"""Exact bounded search for root-neighbor omission obstructions.
A rooted branch is encoded as a sorted tuple of indices of distinct valid
smaller branches. For each branch, the depth-indexed Laurent profile T_x is
encoded without carries. Root-neighbor omission moves T_x by -z. A complete
obstruction contains a directed cycle of compatible branches; conversely a
pairwise compatible directed cycle itself is a rooted-tree obstruction.
"""
from collections import defaultdict
from itertools import combinations
import sys,time
BUDGET=int(sys.argv[1]) if len(sys.argv)>1 else 21
MAXN=BUDGET-3  # every branch on a directed cycle has >=3 vertices
BITS=6; OFF=MAXN+2; UNIT=1 << (BITS*(OFF+1)); MASK=(1<<BITS)-1
assert MAXN<64
sizes=[];shapes=[];full=[];by_size=[[] for _ in range(MAXN+1)]
keys=defaultdict(lambda:defaultdict(list));danger=defaultdict(set)

def gen_children(target,start=0):
    if target==0:
        yield ()
        return
    for i in range(start,len(shapes)):
        n=sizes[i]
        if n>target:break
        for rest in gen_children(target-n,i+1):yield (i,)+rest

def sig(t):
    p=[];dep=[];children=[]
    def visit(t,parent,d):
        i=len(p);p.append(parent);dep.append(d);children.append([])
        for s in t:children[i].append(visit(shapes[s],i,d+1))
        return i
    visit(t,-1,1);n=len(p);P=[0]*n
    for i in range(n-1,-1,-1):
        P[i]=(1 << (BITS*(OFF+dep[i])))+sum(P[j] for j in children[i])
    T=[0]*n;ss=[];f=set()
    for i in range(n):
        T[i]=(T[p[i]] if p[i]>=0 else 0)+(P[i]>>(2*BITS*(dep[i]-1)))
        a=(T[i]>>(BITS*(OFF+1)))&MASK
        key=(dep[i],T[i])
        if key in f:return None
        f.add(key);ss.append(((dep[i],T[i]-a*UNIT),a))
    return ss,f

def tree(i):return tuple(tree(j) for j in shapes[i])

def check_cycle(c):
    assert all(c[(i+1)%len(c)] in danger[v] for i,v in enumerate(c))
    assert all(full[u].isdisjoint(full[v]) for u,v in combinations(c,2))
    assert sum(sizes[v] for v in c)<=BUDGET
    print('COUNTEREXAMPLE order',1+sum(sizes[v] for v in c),'branches',[(sizes[v],tree(v)) for v in c],flush=True)

start=time.monotonic()
for n in range(1,MAXN+1):
    candidates=good=ecount=0
    # New shapes are stored during generation. They are too large to occur as
    # children in this same size layer, so iteration bounds are safe.
    for t in gen_children(n-1):
        candidates+=1;sf=sig(t)
        if sf is None:continue
        good+=1; s,f=sf;i=len(shapes);shapes.append(t);sizes.append(n);full.append(f);by_size[n].append(i)
        if n<3:continue  # cannot be on a cycle
        out=set();ins=set()
        for k,a in s:
            vals=keys[k]
            out.update(j for j in vals.get(a-1,()) if sizes[j]+n<=BUDGET)
            ins.update(j for j in vals.get(a+1,()) if sizes[j]+n<=BUDGET)
        for j in out:
            if f.isdisjoint(full[j]):danger[i].add(j);ecount+=1
        for j in ins:
            if f.isdisjoint(full[j]):danger[j].add(i);ecount+=1
        for j in out&ins:
            if j in danger[i] and i in danger[j]:check_cycle([i,j]);sys.exit(0)
        for k,a in s:keys[k][a].append(i)
    print('n',n,'candidates',candidates,'valid',good,'totalvalid',len(shapes),'new compatible directed edges',ecount,'keys',len(keys),'sec',round(time.monotonic()-start,2),flush=True)
print('No compatible two-cycle. Edge count',sum(map(len,danger.values())),flush=True)
import networkx as nx
G=nx.DiGraph([(i,j) for i,js in danger.items() for j in js]);components=[c for c in nx.strongly_connected_components(G) if len(c)>1]
print('nontrivial SCCs',len(components),'sizes',sorted(map(len,components),reverse=True)[:30],flush=True)
# Bounded DFS over pairwise compatible cycles, unique least vertex first.
# Since all weights >=3, length is at most floor(BUDGET/3).
def dfs(path,cost,allowed):
    u=path[-1];s=path[0]
    if s in danger[u] and len(path)>=2:check_cycle(path);return True
    for v in danger[u]:
        if v<=s or v in path or v not in allowed or cost+sizes[v]>BUDGET:continue
        if not all(full[v].isdisjoint(full[w]) for w in path):continue
        if dfs(path+[v],cost+sizes[v],allowed):return True
    return False
for c in components:
    for v in sorted(c):
        if dfs([v],sizes[v],c):sys.exit(0)
print('No compatible directed cycle of total branch size <=',BUDGET,flush=True)
