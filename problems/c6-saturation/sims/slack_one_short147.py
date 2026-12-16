from itertools import product
from collections import Counter

# B path, edges of length three except one of length two, with two incidence groups.
# Group i has mark 2*i, optionally mark 2*i+1 if one B has both ports.
# W=0, r=0, H=b-2. At every full-path B leaf, a single mark must be leafless.

def paths5(adj, x, y):
    def dfs(v,seen,d):
        if d == 0: return v == y
        if v == y: return False
        return any(dfs(w,seen|{w},d-1) for w in adj[v] if w not in seen)
    return dfs(x,{x},5)

def cycle6(adj):
    def dfs(s,v,seen,d):
        if d==5: return s in adj[v]
        return any(dfs(s,w,seen|{w},d+1) for w in adj[v] if w>s and w not in seen)
    return any(dfs(s,s,{s},0) for s in adj)

def bipartite(adj):
    color={}
    for s in adj:
        if s in color: continue
        color[s]=0; todo=[s]
        while todo:
            v=todo.pop()
            for w in adj[v]:
                if w not in color: color[w]=1-color[v];todo.append(w)
                elif color[w]==color[v]:return False
    return True

def make_local(b,short,ports):
    adj={i:set() for i in range(b)}
    def edge(x,y):
        adj.setdefault(x,set()).add(y);adj.setdefault(y,set()).add(x)
    far=[];v=b
    for i in range(b-1):
        if i==short:
            edge(i,v);edge(v,i+1);far.append(v);v+=1
        else:
            edge(i,v);edge(v,v+1);edge(v+1,i+1);far.extend([v,v+1]);v+=2
    marks={a:v+j for j,a in enumerate(sorted(set().union(*ports)))}
    for i,P in enumerate(ports):
        for a in P:edge(i,marks[a])
    return adj,far,marks

opts=[frozenset(s) for s in [(0,),(1,),(0,1),(2,),(3,),(2,3)]]
counts=Counter(); survivors=[]
for b in range(2,7):
 for short in range(b-1):
  if short+1>3 or b-short-1>3:continue
  for ports in product(opts,repeat=b):
    counts['all']+=1
    groups=[min(P)//2 for P in ports]
    if groups[short]==groups[short+1]:continue
    if set(groups)!={0,1}:continue
    # Exactly one double in a two-mark incidence group, otherwise only one used mark.
    valid=True; charged=set()
    for g in range(2):
      members=[i for i in range(b) if groups[i]==g]
      doubles=[i for i in members if len(ports[i])==2]
      if len(doubles)>1:valid=False;break
      if doubles:charged.update(ports[doubles[0]])
      elif set().union(*(ports[i] for i in members))!={2*g}:valid=False;break
    if not valid:continue
    if any(len(ports[i])==1 and bool(ports[i]&charged) for i in [0,b-1]):continue
    # Clean component overlap facts (optional necessary tests, implement literally).
    for lo,hi in [(0,short),(short+1,b-1)]:
      for i in range(lo,hi-1):
        A,B,C=ports[i:i+3]
        if not (A&C and ((A&B) or (B&C))):valid=False
      if hi==lo+1 and not (ports[lo]&ports[hi]):
        outer=lo if hi==short else hi
        otherroot=short+1 if hi==short else short
        if not ports[outer]&ports[otherroot]:valid=False
    if not valid:continue
    counts['ports']+=1
    adj,far,marks=make_local(b,short,ports)
    if bipartite(adj):counts['bipartite']+=1;continue
    counts['nonL']+=1
    if cycle6(adj):counts['localC6']+=1;continue
    failed=next(((x,y) for i,x in enumerate(far) for y in far[i+1:] if y not in adj[x] and not paths5(adj,x,y)),None)
    if failed:counts['missingFar5']+=1;continue
    counts['passFar']+=1
    survivors.append((b,short,tuple(tuple(sorted(P)) for P in ports),far))
print(dict(counts));print('survivors:',len(survivors));print(*survivors[:50],sep='\n')
