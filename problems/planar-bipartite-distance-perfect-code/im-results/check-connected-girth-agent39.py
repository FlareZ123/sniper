from pathlib import Path
from runpy import run_path
from itertools import product
from collections import deque
base = run_path(str(Path(__file__).with_name("check-reduction-agent39.py")))
construct, codes = base["construct"], base["codes"]

def connected_formula(n, clauses):
    cs=list(clauses); seen=set(); comps=[]
    g=[[] for _ in range(n)]
    for c in cs:
        for a in c:g[a].extend(b for b in c if a!=b)
    for v in range(n):
        if v in seen:continue
        fr=[v];seen.add(v);comp={v}
        while fr:
            a=fr.pop()
            for b in g[a]:
                if b not in seen:seen.add(b);comp.add(b);fr.append(b)
        comps.append(comp)
    ports=[]
    for comp in comps:
        j=next(j for j,c in enumerate(cs) if c[0] in comp)
        c=cs[j];x=c[0];u,v,z=range(n,n+3);n+=3
        cs[j]=(v,)+c[1:]
        cs.extend([(x,u),(u,v),(u,v,z)])
        ports.append(z)
    for z,zz in zip(ports,ports[1:]):
        w=n;n+=1;cs.extend([(z,w),(w,zz)])
    return n,cs

def stretch(n, clauses, t):
    cs=[]
    for clause in clauses:
        c=[]
        for x in clause:
            for _ in range(2*t):
                y=n;n+=1;cs.append((x,y));x=y
            c.append(x)
        cs.append(tuple(c))
    return n,cs

def girth(g):
    ans=float('inf')
    for a in range(len(g)):
        ds={a:0};parent={a:-1};q=deque([a])
        while q:
            x=q.popleft()
            for y in g[x]:
                if y not in ds:ds[y]=ds[x]+1;parent[y]=x;q.append(y)
                elif parent[x]!=y and parent[y]!=x:ans=min(ans,ds[x]+ds[y]+1)
    return ans

for n,cs in [(6,[(0,1,2),(3,4,5)]),(5,[(0,1,2),(1,3,4),(0,3,4)]),(4,[(0,1,2),(0,1,3),(0,2,3),(1,2,3)])]:
    expected={tuple(bits) for bits in product((0,1),repeat=n) if all(sum(bits[i] for i in c)==1 for c in cs)}
    N,C=connected_formula(n,cs)
    assert max(sum(i in c for c in C) for i in range(N))<=3
    for t in (0,1,2):
        NN,CC=stretch(N,C,t)
        for d in (2,3):
            G,tails=construct(NN,CC,d);actual=codes(G,d)
            projections={tuple(int(i in a) for i in range(n)) for a in actual}
            assert projections==expected and len(actual)==len(expected)
            assert max(map(len,G))<=3
            assert girth(G)>=4*(4*t+1)
            visited={0};fr=[0]
            while fr:
                x=fr.pop()
                for y in G[x]-visited:visited.add(y);fr.append(y)
            assert len(visited)==len(G)
            print(n,t,d,len(G),len(actual),girth(G))
