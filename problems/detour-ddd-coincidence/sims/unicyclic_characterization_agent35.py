"""Independent checks of the structural unicyclic coincidence theorem."""
from itertools import product,combinations
from collections import deque
import random

def construct(m,trees):
    adj=[{(i-1)%m,(i+1)%m} for i in range(m)]
    roots=list(range(m));dep=[0]*m;parent=[None]*m;children=[[] for _ in range(m)]
    for i,parents in enumerate(trees):
        V=[i]
        for p in parents:
            v=len(adj);u=V[p];V.append(v);adj.append({u});adj[u].add(v)
            roots.append(i);dep.append(dep[u]+1);parent.append(u);children[u].append(v);children.append([])
    return adj,roots,dep,parent,children

def predicted(m,trees):
    adj,r,dep,par,ch=construct(m,trees)
    H=[max(dep[v] for v in range(len(r)) if r[v]==i) for i in range(m)]
    h=max(H)
    if m==3:return h==0
    if m==5:return h<=1
    if m>=7:return h<=2
    if m==6:return h<=2 and all(H[i]!=2 or H[(i+3)%m]>0 for i in range(m))
    assert m==4
    if any(bool(H[i])!=bool(H[(i+2)%m]) for i in range(m)):return False
    for x,a in enumerate(dep):
        if a<3:continue
        i=r[x];anc=[None]*(a+1);v=x
        for k in range(a,-1,-1):anc[k]=v;v=par[v]
        for b in range(min(max(H[(i-1)%m],H[(i+1)%m]),a-3)+1):
            if (a-b)%2==0:continue
            k=(a-b-1)//2;t=k if (a-k)%2 else k-1
            assert t>=0 and (a-t)%2
            if len(ch[anc[t]])<2:return False
    return True

def matrices(adj):
    n=len(adj);D=[[0]*n for _ in range(n)];d=[[n]*n for _ in range(n)]
    for a in range(n):
        Q=deque([a]);d[a][a]=0
        while Q:
            u=Q.popleft()
            for v in adj[u]:
                if d[a][v]==n:d[a][v]=d[a][u]+1;Q.append(v)
        def dfs(u,S,k):
            D[a][u]=max(D[a][u],k)
            for v in adj[u]:
                if not S>>v&1:dfs(v,S|1<<v,k+1)
        dfs(a,1<<a,0)
    return d,D

def closures(D):
    n=len(D);T=[[sum(1<<w for w in range(n) if D[w][u]==D[w][v] and w not in [u,v]) for v in range(n)] for u in range(n)]
    C={}
    for a,b in combinations(range(n),2):
        S=1<<a|1<<b
        while True:
            V=[u for u in range(n) if S>>u&1];U=S
            for u,v in combinations(V,2):U|=T[u][v]
            if U==S:break
            S=U
        C[a,b]=S
    return C

def check(m,trees):
    d,D=matrices(construct(m,trees)[0]);C=closures(d);E=closures(D)
    actual=C==E;pred=predicted(m,trees)
    assert actual==pred,(m,trees,pred,actual,next(((u,v),C[u,v],E[u,v]) for u,v in C if C[u,v]!=E[u,v]) if not actual else None)
    return actual

if __name__=='__main__':
    import sys
    mode=sys.argv[1] if len(sys.argv)>1 else "paths"
    count=good=0
    if mode=="paths":
        for m in range(3,10):
            for ds in product(range(4) if m<=6 else range(3),repeat=m):
                if sum(ds)>9 or ds!=min(ds[i:]+ds[:i] for i in range(m)):continue
                good+=check(m,tuple(tuple(range(d)) for d in ds));count+=1
    elif mode=="small":
        R=random.Random(350041)
        for m in [3,4,5,6]:
            for z in range(3000 if m==4 else 500):
                trees=[]
                for i in range(m):
                    n=R.randrange(0,10 if m==4 else 6)
                    trees.append(tuple(R.choice([k-1,R.randrange(k)]) for k in range(1,n+1)))
                good+=check(m,tuple(trees));count+=1
            print('cumulative',m,count,good,flush=True)
    elif mode=="large":
        R=random.Random(350042)
        for m in range(7,13):
            for z in range(60):
                trees=[]
                for i in range(m):
                    n=R.randrange(0,5)
                    trees.append(tuple(R.randrange(k) for k in range(1,n+1)))
                good+=check(m,tuple(trees));count+=1
            print('cumulative',m,count,good,flush=True)
    else: raise SystemExit('modes: paths, small, large')
    print('PASS',mode,count,'coincidences',good,flush=True)
