"""Independent exact certificate verifier: spanning trees plus closed-walk groups.
Only literal base-k slot labellings are accepted as input; no generator state is used.
"""
from collections import defaultdict, deque
from itertools import product
import json, sys

def mul(p,q):
    return tuple(p[i] for i in q)

def inv(p):
    q=[0]*len(p)
    for i,j in enumerate(p): q[j]=i
    return tuple(q)

def canon(x):
    p=tuple(sorted(range(len(x)),key=lambda i:(x[i],i)))
    return tuple(x[i] for i in p),p

def profiles(n,k,lo=0):
    if k==1:
        if n>=lo: yield (n,)
        return
    for a in range(lo,n//k+1):
        for b in profiles(n-a,k-1,a):yield (a,)+b

def decode(k,slots,code):
    if type(code) is not int or code<0:raise ValueError('nonnegative integer code required')
    x=[0]*k;y=[0]*k
    for a,b in slots:
        code,r=divmod(code,k);x[r]+=a;y[r]+=b
    if code:raise ValueError('out-of-range code')
    return tuple(x),tuple(y)

def group_closure(k,gens):
    """Finite subgroup by complete forward Cayley closure, using tuple permutations."""
    identity=tuple(range(k));H={identity};G=[]
    for g in gens:
        if g in H:continue
        G.append(g);queue=deque(H)
        while queue:
            h=queue.popleft()
            for s in G:
                z=mul(h,s)
                if z not in H:H.add(z);queue.append(z)
    return H

def verify(k,mat,codes):
    if not 2<=k<=7:raise ValueError('unsupported k')
    if len(mat)!=16 or any(type(n) is not int or n<0 for n in mat):raise ValueError('bad matrix')
    rows=[sum(mat[4*i:4*i+4]) for i in range(4)]
    cols=[sum(mat[i::4]) for i in range(4)]
    if rows!=cols:raise ValueError('unbalanced weights')
    slots=[(j//4+1,j%4+1) for j,n in enumerate(mat) for _ in range(n)]
    n=sum(a for a,b in slots);identity=tuple(range(k))
    graph=defaultdict(list)
    for code in codes:
        x,y=decode(k,slots,code);u,p=canon(x);v,q=canon(y)
        u=(0,u);v=(1,v);h=mul(inv(p),q)
        graph[u].append((v,h));graph[v].append((u,inv(h)))
    allp=list(profiles(n,k));root={};pot={};H={}
    for x in allp:
        for side in range(2):
            v=(side,x)
            if v in root:continue
            root[v]=v;pot[v]=identity;queue=deque([v]);gens=[]
            while queue:
                u=queue.popleft();t=pot[u];z=u[1]
                for i in range(k-1):
                    if z[i]==z[i+1]:
                        s=list(identity);s[i],s[i+1]=s[i+1],s[i]
                        gens.append(mul(mul(t,tuple(s)),inv(t)))
                for w,h in graph[u]:
                    a=mul(t,h)
                    if w not in root:
                        root[w]=v;pot[w]=a;queue.append(w)
                    elif root[w]!=v:raise AssertionError('component traversal inconsistency')
                    else:gens.append(mul(a,inv(pot[w])))
            H[v]=group_closure(k,gens)
    for x in allp:
        u=(0,x);v=(1,x)
        if root[u]!=root[v] or mul(pot[u],inv(pot[v])) not in H[root[u]]:return False
    return True

def brute(k,mat):
    """Literal labelled-graph comparison for tiny instances (no group quotient)."""
    slots=[(j//4+1,j%4+1) for j,n in enumerate(mat) for _ in range(n)]
    n=sum(a for a,b in slots);adj=defaultdict(set)
    for labels in product(range(k),repeat=len(slots)):
        x=[0]*k;y=[0]*k
        for (a,b),i in zip(slots,labels):x[i]+=a;y[i]+=b
        u=(0,tuple(x));v=(1,tuple(y));adj[u].add(v);adj[v].add(u)
    comp={}
    for u in adj:
        if u in comp:continue
        comp[u]=u;todo=[u]
        for v in todo:
            for w in adj[v]:
                if w not in comp:comp[w]=u;todo.append(w)
    # all ordered weak compositions via a separate recursion
    def ordered(N,K):
        if K==1:yield (N,);return
        for a in range(N+1):
            for b in ordered(N-a,K-1):yield (a,)+b
    return all((0,x) in comp and (1,x) in comp and comp[(0,x)]==comp[(1,x)] for x in ordered(n,k))

if __name__=='__main__':
    k=int(sys.argv[1])
    for line in sys.stdin:
        m=list(map(int,line.split()));assert len(m)>=17
        mat=m[:16];count=m[16];codes=m[17:];assert count==len(codes)
        print('true' if verify(k,mat,codes) else 'false',flush=True)
