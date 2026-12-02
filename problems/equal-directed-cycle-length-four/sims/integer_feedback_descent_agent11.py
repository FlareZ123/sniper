from collections import deque
from itertools import permutations
from random import Random
from positive_subdivision_agent11 import cycles,strong,exact

def bfs_path(n,out,edges,s,t):
    prev={s:None};Q=deque([s])
    while Q and t not in prev:
        u=Q.popleft()
        for i in out[u]:
            v=edges[i][1]
            if v not in prev:prev[v]=i;Q.append(v)
    assert t in prev
    path=[]
    while t!=s:
        i=prev[t];path.append(i);t=edges[i][0]
    return path[::-1]

def shortest(n,out,E,c,s):
    d=[10**9]*n;d[s]=0;Q=deque([s])
    while Q:
        u=Q.popleft()
        for i in out[u]:
            v=E[i][1];a=d[u]+c[i]
            if a<d[v]:
                d[v]=a
                if c[i]:Q.append(v)
                else:Q.appendleft(v)
    return d

def nonnegative_gauge(n,E,c):
    p=[0]*n
    for _ in range(n):
        ch=False
        for i,(u,v) in enumerate(E):
            q=p[u]+c[i]
            if q<p[v]:p[v]=q;ch=True
        if not ch:break
    else:raise AssertionError('negative cycle')
    x=[c[i]+p[u]-p[v] for i,(u,v) in enumerate(E)]
    assert min(x)>=0
    return x

def descent(n,E,B=None,C=None):
    m=len(E);out=[[] for _ in range(n)]
    for i,(u,v) in enumerate(E):out[u].append(i)
    z=[0]*m
    for i,(u,v) in enumerate(E):
        z[i]+=1
        for j in bfs_path(n,out,E,v,u):z[j]+=1
    assert min(z)>=1 and sum(z)<=n*m
    c=[1]*m;steps=0;obj=sum(z)
    while True:
        d=[shortest(n,out,E,c,s) for s in range(n)]
        assert min(c[i]+d[v][u] for i,(u,v) in enumerate(E))>=1
        e=next((i for i,(u,v) in enumerate(E) if c[i]+d[v][u]>1),None)
        if e is None:break
        old=c[:];c[e]-=1
        c=[min(1,w) for w in nonnegative_gauge(n,E,c)]
        val=sum(a*b for a,b in zip(z,c))
        assert val<=obj-z[e];obj=val;steps+=1
        if C is not None:
            assert all(1<=sum(c[i] for i in cy)<=sum(old[i] for i in cy) for cy in C)
            assert any(sum(c[i] for i in cy)<sum(old[i] for i in cy) for cy in C)
    assert steps<=n*m
    if B is None:B=[1]*m
    K=n*max(B);q=[K*c[i]-B[i] for i in range(m)]
    slack=nonnegative_gauge(n,E,q)
    x=[a+b for a,b in zip(B,slack)]
    assert all(B[i]<=x[i]<=K for i in range(m))
    if C is not None:
        assert all(sum(x[i] for i in cy)==K*sum(c[i] for i in cy) for cy in C)
        assert {i for cy in C if sum(x[j] for j in cy)==K for i in cy}==set(range(m))
    return steps,K,c,x

def run():
    rng=Random(11);graphs=[];steps=0;maxsteps=0;cnt=0
    for n in range(2,5):
        A=list(permutations(range(n),2))
        for mask in range(1<<len(A)):
            E=[e for i,e in enumerate(A) if mask>>i&1]
            if strong(n,E):graphs.append((n,E))
    graphs.extend([(1,[(0,0)]),(1,[(0,0),(0,0)]),(2,[(0,1),(0,1),(1,0)]),(3,[(0,1),(1,2),(2,0),(2,0)]),(2,[(0,0),(0,1),(1,0)])])
    for n,E in graphs:
        C=cycles(n,E)
        s,K,c,x=descent(n,E,[rng.randint(1,4) for e in E],C);steps+=s;maxsteps=max(maxsteps,s)
        wt=exact(len(E),C,[0]*len(E),1) is not None
        assert wt==all(sum(c[i] for i in cy)==1 for cy in C)
        cnt+=1
    small=cnt
    for _ in range(1000):
        n=rng.randrange(2,31);E=[(i,(i+1)%n) for i in range(n)]
        p=rng.random()*0.5
        E += [(u,v) for u in range(n) for v in range(n) if u!=v and (u,v) not in E and rng.random()<p]
        if rng.randrange(3)==0:E+=rng.choices(E,k=rng.randrange(1,6))
        s,K,c,x=descent(n,E,[rng.randint(1,10) for e in E]);steps+=s;maxsteps=max(maxsteps,s);cnt+=1
    print(f'PASS {small} exhaustive small strong multigraph/simple cases, {cnt-small} random strong graphs; {steps} strict descent steps; maximum {maxsteps}')
if __name__=='__main__':run()
