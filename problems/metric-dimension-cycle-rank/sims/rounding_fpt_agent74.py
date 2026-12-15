#!/usr/bin/env python3
"""Exact omission-CSP solver and graph-level regression for #6375."""
from collections import deque
from itertools import combinations, product

BASE = {(0,1),(0,5),(0,17),(1,2),(1,7),(1,9),(2,3),(2,8),
 (3,4),(3,6),(3,11),(3,18),(3,23),(4,5),(4,10),(4,14),
 (5,6),(5,12),(5,24),(7,14),(8,26),(9,10),(11,13),(11,15),
 (12,13),(15,16),(16,17),(17,20),(17,21),(18,19),(19,20),
 (21,22),(22,23),(24,25),(25,26)}
BASE_COTREE={(1,2),(1,7),(1,9),(3,6),(8,26),(11,13),(15,16),(17,20),(17,21)}

def bfs(adj,s):
 d,p,q={s:0},{s:None},deque([s])
 while q:
  v=q.popleft()
  for w in sorted(adj[v]):
   if w not in d:d[w],p[w]=d[v]+1,v;q.append(w)
 return d,p

def connected_without(adj,removed):
 start=1 if removed==0 else 0
 seen,queue={start},deque([start])
 while queue:
  v=queue.popleft()
  for w in adj[v]:
   if w!=removed and w not in seen:seen.add(w);queue.append(w)
 return len(seen)==len(adj)-1

def family(k):
 assert k>=2
 edges,cot=set(BASE),set(BASE_COTREE)
 for t in range(27,27+3*(k-2),3):
  edges.update({(3,t),(t,t+1),(t+1,t+2),(17,t+2)});cot.add((17,t+2))
 n=27+3*(k-2);adj=[set() for _ in range(n)]
 for u,v in edges:adj[u].add(v);adj[v].add(u)
 assert all(connected_without(adj,v) for v in range(n))
 return adj,cot

def build_csp(adj,root,gate,cotree):
 n=len(adj);h,_=bfs(adj,root);assert len(h)==n
 edges={(u,v) for u in range(n) for v in adj[u] if u<v}
 tree=edges-set(cotree);ta=[set() for _ in range(n)]
 for u,v in tree:ta[u].add(v);ta[v].add(u)
 assert len(tree)==n-1 and bfs(ta,root)[0]==h
 ca={v:set() for e in cotree for v in e}
 for u,v in cotree:ca[u].add(v);ca[v].add(u)
 comps=[];unseen=set(ca)
 while unseen:
  stack,comp=[min(unseen)],[]
  unseen.remove(stack[0])
  while stack:
   v=stack.pop();comp.append(v)
   for w in ca[v]&unseen:unseen.remove(w);stack.append(w)
  comps.append(tuple(sorted(comp)))
 free=[]
 for comp in comps:
  ec=sum(u in comp and v in comp for u,v in cotree)
  if root not in comp and gate not in comp and ec==len(comp)-1:free.append(comp)
 free=tuple(sorted(free));owner={v:i for i,comp in enumerate(free) for v in comp}
 fixed=set(ca)-set(owner);dist=[bfs(adj,v)[0] for v in range(n)];clauses=set()
 for x,y in combinations(range(n),2):
  if dist[gate][x]-dist[gate][y]!=h[x]-h[y]:continue
  D={v for v in ca if dist[x][v]-h[x]!=dist[y][v]-h[y]}
  assert D,"cotree-midpoint theorem makes D nonempty"
  if D&fixed:continue
  ids=[owner[v] for v in D]
  if len(set(ids))!=len(ids):continue
  clauses.add(tuple(sorted((owner[v],v) for v in D)))
 return free,tuple(sorted(clauses)),(h,dist,sorted(cotree))

def solve(domains, clauses, all_solutions=False):
    domains = tuple(tuple(d) for d in domains)
    clauses = tuple(tuple(sorted(c.items() if isinstance(c, dict) else c)) for c in clauses)
    k = len(domains)
    assert all(len({i for i, _ in c}) == len(c) and
               all(0 <= i < k and v in domains[i] for i, v in c) for c in clauses)
    degree = [sum(any(i == j for j, _ in c) for c in clauses) for i in range(k)]
    solutions = []

    def propagate(seed):
        assignment = dict(seed)
        while True:
            forbidden = [set() for _ in range(k)]
            for clause in clauses:
                pending, mismatch = [], False
                for i, value in clause:
                    if i in assignment:
                        if assignment[i] != value:
                            mismatch = True
                            break
                    else:
                        pending.append((i, value))
                if mismatch:
                    continue
                if not pending:
                    return None
                if len(pending) == 1:
                    forbidden[pending[0][0]].add(pending[0][1])
            allowed = {i: [v for v in domains[i] if v not in forbidden[i]]
                       for i in range(k) if i not in assignment}
            if any(not values for values in allowed.values()):
                return None
            forced = [(i, values[0]) for i, values in allowed.items() if len(values) == 1]
            if not forced:
                return assignment, allowed
            for i, value in forced:
                assignment[i] = value

    def visit(seed):
        state = propagate(seed)
        if state is None:
            return
        assignment, allowed = state
        if len(assignment) == k:
            solutions.append(tuple(assignment[i] for i in range(k)))
            return
        i = min(allowed, key=lambda j: (len(allowed[j]), -degree[j], j))
        for value in allowed[i]:
            child = dict(assignment)
            child[i] = value
            visit(child)
            if solutions and not all_solutions:
                return

    visit({})
    return solutions if all_solutions else (solutions[0] if solutions else None)

def resolving(adj,root,gate,cotree,holes):
 h=bfs(adj,root)[0];marks=({root,gate}|{v for e in cotree for v in e})-set(holes)
 ds={s:bfs(adj,s)[0] for s in marks if s!=root}
 codes=[tuple(ds[s][x]-h[x] for s in sorted(ds)) for x in range(len(adj))]
 return len(set(codes))==len(adj)

def self_test():
 adj,cot=family(2);domains,clauses,_=build_csp(adj,4,14,cot)
 assert domains==((1,2,7,9),(3,6),(8,26),(11,13),(15,16),(17,20,21))
 expected={
  ((0,2),(1,3),(2,8),(3,11),(4,15),(5,17)),
  ((0,2),(1,3),(2,8),(3,11),(4,15),(5,20)),
  ((0,2),(1,3),(2,8),(3,11),(4,15),(5,21)),
  ((1,3),(5,20)),((1,3),(5,21)),((1,6),(5,17)),
  ((1,6),(5,20)),((1,6),(5,21)),
  ((0,2),(1,3),(2,8),(3,13),(5,17)),
  ((0,2),(1,3),(2,26),(3,11),(4,15),(5,17)),
  ((2,26),),((3,13),),
  ((0,2),(1,3),(2,8),(3,13),(5,20)),
  ((0,2),(1,3),(2,26),(3,11),(4,15),(5,20)),
  ((0,2),(1,3),(2,8),(3,13),(5,21)),
  ((0,2),(1,3),(2,26),(3,11),(4,15),(5,21)),
 }
 assert set(clauses)==expected
 count=1
 for d in domains:count*=len(d)
 c=sum(len(d)-1 for d in domains);assert (count,c)==(192,9) and count<=2**c
 sols=solve(domains,clauses,True)
 assert len(sols)==7 and all(s[1]==3 and s[5]==17 for s in sols)
 for s in sols:assert resolving(adj,4,14,cot,s)
 # Exhaust every ordered BFS-root/gate pair on the first three family members.
 checked_pairs=0
 for k0 in (2,3,4):
  graph,_=family(k0);n0=len(graph)
  edge_set={(u,v) for u in range(n0) for v in graph[u] if u<v}
  for root in range(n0):
   h0,parent0=bfs(graph,root)
   tree0={tuple(sorted((v,p))) for v,p in parent0.items() if p is not None}
   cot0=edge_set-tree0
   for gate in range(n0):
    if gate==root:continue
    ds0,cs0,(hh0,dist0,_)=build_csp(graph,root,gate,cot0);sol0=solve(ds0,cs0)
    assert sol0 is not None and resolving(graph,root,gate,cot0,sol0)
    checked_pairs+=1
 assert checked_pairs==2628
 # A concrete tie counterexample: Python min() picks a forbidden omission.
 graph,_=family(2);n=len(graph);root,gate=1,2
 edge_set={(u,v) for u in range(n) for v in graph[u] if u<v}
 h0,parent0=bfs(graph,root)
 tree0={tuple(sorted((v,p))) for v,p in parent0.items() if p is not None}
 cot0=edge_set-tree0
 domains0,clauses0,(_,dist0,_)=build_csp(graph,root,gate,cot0)
 min_holes=tuple(min(comp,key=lambda v:dist0[gate][v]-h0[v]) for comp in domains0)
 assert min_holes==(3,11,18,22,25) and not resolving(graph,root,gate,cot0,min_holes)
 assert ((3,22),) in clauses0
 exact0=solve(domains0,clauses0,True)
 assert len(exact0)==14 and (3,11,18,23,25) in exact0
 print("PASS: 27-vertex minimum-potential tie counterexample; coordinated minimum choice still resolves")
 for k in (2,3,4,8,16,32,64):
  g,ct=family(k);ds,cs,_=build_csp(g,4,14,ct);s=solve(ds,cs)
  assert s is not None and resolving(g,4,14,ct,s)
  from math import prod
  domain_count=prod(map(len,ds))
  assert list(map(len,ds))==[4,2,2,2,2,k+1]
  assert len(ct)==k+7 and domain_count==64*(k+1)
  assert domain_count<=2**len(ct)
  if k==64:
   assert 2**len(ct)//domain_count>10**17
   print("PASS: k=64 reduces 2^71 endpoint choices to 4160 omission assignments")
 def compositions(n):
  if n==0:yield ();return
  for x in range(1,n+1):
   for rest in compositions(n-x):yield (x,)+rest
 for c0 in range(1,19):
  for es in compositions(c0):
   p=1
   for e in es:p*=e+1
   assert p<=2**c0
 import random
 rng=random.Random(7406375)
 for _ in range(1000):
  ds=tuple(tuple(range(2+rng.randrange(3))) for _ in range(1+rng.randrange(5)));cs=[]
  for _ in range(rng.randrange(9)):
   ids=rng.sample(range(len(ds)),rng.randrange(1,len(ds)+1));cs.append({i:rng.choice(ds[i]) for i in ids})
  brute=[a for a in product(*ds) if not any(all(a[i]==v for i,v in q.items()) for q in cs)]
  assert set(solve(ds,cs,True))==set(brute)
 print("PASS: A61 graph-level CSP: 192 assignments, 16 clauses, 7 DRSs")
 print("PASS: exact CSP resolves all 2628 BFS-root/gate pairs")
 print("PASS: A61 parallel-ear family k=2,3,4,8,16,32,64")
 print("PASS: all component-edge compositions through c=18")
 print("PASS: 1000 deterministic random CSP comparisons")

if __name__=="__main__":self_test()
