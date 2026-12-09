"""Exact guarded residual graph and finite score universe.
Adapted from Agent 26's residual formulation, with Agent 4's local order."""
from itertools import combinations, product
from math import comb
HIT=(); DEAD=None
def data(w):
    p=w.split('a'); assert len(p)>=2 and all(set(t)<={'b'} for t in p)
    return len(p[0]),tuple(map(len,p[1:-1])),len(p[-1])
def reduce_pair(g,r,h,s):
    k=0
    while k<min(len(g),len(h)) and g[k]==h[k]: k+=1
    if k<min(len(g),len(h)):return DEAD
    if len(g)==len(h):return HIT
    if k==len(g):return (h[k]-r,h[k+1:],s) if h[k]>=r else DEAD
    return (g[k]-s,g[k+1:],r) if g[k]>=s else DEAD
def residual_graph(words,m):
    D=list(map(data,words)); starts=[]; adj={}; stack=[]
    def add(t):
        if t not in (DEAD,HIT) and t not in adj: adj[t]=[];stack.append(t)
    for i,j in combinations(range(len(words)),2):
        l,g,r=D[i];k,h,s=D[j]
        if (l-k)%m:continue
        t=reduce_pair(g,r,h,s)
        if t is not DEAD:starts.append((i,j,t));add(t)
    while stack:
        u=stack.pop();d,g,s=u
        for i,(l,h,v) in enumerate(D):
            if d<l or (d-l)%m:continue
            t=reduce_pair(h,v,g,s)
            if t is not DEAD:adj[u].append((i,t));add(t)
    return starts,adj
def functional(words,m):
    starts,adj=residual_graph(words,m);seen=set();todo=[t for _,_,t in starts]
    while todo:
        t=todo.pop()
        if t==HIT:return False
        if t in seen:continue
        seen.add(t);todo.extend(v for _,v in adj[t])
    return True
def sp(words):
    seen=set();todo=[]
    for w,v in combinations(words,2):
        if w.startswith(v):todo.append(w[len(v):])
        if v.startswith(w):todo.append(v[len(w):])
    while todo:
        r=todo.pop()
        if not r:return False
        if r in seen:continue
        seen.add(r)
        for v in words:
            if r.startswith(v):todo.append(r[len(v):])
            if v.startswith(r):todo.append(v[len(r):])
    return True
def g(j,s):
    return 0 if s<0 else 3**s if not j else sum(comb(k+j-1,j-1)*3**(s-k) for k in range(s+1))
def score(w,J,S):
    a,b=w.count('a'),w.count('b')
    return g(J-a,S-b) if a<J else 2**(a-J)*g(0,S-b-a+J)
def universe(J,S,Amax=5):
    return [''.join(t) for l in range(2,max(Amax+S,J+S)+1) for t in product('ab',repeat=l) if 1<=t.count('a')<=Amax and 1<=t.count('b')<=S and score(''.join(t),J,S)>0]
