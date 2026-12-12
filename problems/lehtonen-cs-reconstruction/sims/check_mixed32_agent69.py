"""Exact residual path generator and four-letter boundary for shape (3,2)."""
from itertools import product, permutations
from functools import lru_cache
from collections import defaultdict,deque

@lru_cache(None)
def comps(n,k):
    if k==1:return ((n,),) if n>=0 else ()
    if n<0:return ()
    return tuple((i,)+u for i in range(n+1) for u in comps(n-i,k-1))

def pairings():
    return [((3,3),(2,2)),((3,2),(2,3)),((3,1),(1,3),(2,2)),
            ((2,1),(1,2),(3,3)),((3,2),(2,1),(1,3)),((3,1),(2,3),(1,2)),
            ((3,1),(2,1),(1,3),(1,2))]

CORES=[(2,8,False),(3,8,False),(4,10,False),(5,12,False),(6,14,False),(4,9,True),(5,11,True)]

def valid(c,s,q):
    return all(x>0 for x in c) and all(0<=i<=q and (i==q or c[i]==1) for i in s) and all(s.count(i)==(c[i]==1) for i in range(q))

def bad(c,typ,boundary):
    if not boundary or typ not in (2,4,5):return False
    q=len(c)
    return c==(2,)*(q-1)+(3,) or c==(1,)+(2,)*(q-2)+(4,)

def states(q,T,r,typ,boundary):
    return [(c,s) for c in comps(T,q) if min(c)>0 and tuple(sorted(c))==c and not bad(c,typ,boundary)
            for s in product(range(q+1),repeat=r) if valid(c,s,q)]

def graph(q,T,typ):
    p=pairings()[typ];r=len(p)-2;C=T-5-r
    su=[j for j,(u,v) in enumerate(p) if u==1];tv=[j for j,(u,v) in enumerate(p) if v==1]
    if r==2:tv=[next(j for j,(u,v) in enumerate(p) if v==1 and u==p[h][1]) for h in su]
    g=defaultdict(list);seen=set()
    for xs in product(range(q),repeat=len(p)):
        x=[0]*q;y=[0]*q
        for j,(u,v) in zip(xs,p):x[j]+=u;y[j]+=v
        ss=tuple(xs[j] for j in su);tt=tuple(xs[j] for j in tv)
        key=(tuple(x),tuple(y),ss,tt)
        if key in seen:continue
        seen.add(key)
        lows=[2 if u==v==0 else 0 for u,v in zip(x,y)];free=C-sum(lows)
        if free<0:continue
        x=[u+z for u,z in zip(x,lows)];y=[u+z for u,z in zip(y,lows)]
        for z in comps(free,q):
            u=tuple(s+t for s,t in zip(x,z));v=tuple(s+t for s,t in zip(y,z))
            s=tuple(h if u[h]==1 else q for h in ss);t=tuple(h if v[h]==1 else q for h in tt)
            if not valid(u,s,q) or not valid(v,t,q):continue
            lab=list(xs)+[i for i in range(q) for _ in range(z[i]+lows[i])]
            word=sum(i*q**j for j,i in enumerate(lab))
            left=(False,(u,s));right=(True,(v,t))
            g[left].append((right,word));g[right].append((left,word))
    return g

def path(g,start,target):
    prev={start:None};Q=deque([start])
    while Q:
        v=Q.popleft()
        if v==target:break
        for w,e in g[v]:
            if w not in prev:prev[w]=(v,e);Q.append(w)
    assert target in prev,(start,target)
    out=[];v=target
    while prev[v] is not None:v,e=prev[v];out.append(e)
    return out[::-1]

def residual():
    data=[]
    for q,T,boundary in CORES:
        rows=[]
        for typ,p in enumerate(pairings()):
            g=graph(q,T,typ)
            rows.append([path(g,(False,s),(True,s)) for s in states(q,T,len(p)-2,typ,boundary)])
        data.append(rows)
    paths=[p for core in data for row in core for p in row]
    assert (len(paths),sum(map(len,paths)),max(map(len,paths)))==(211,723,11)
    print("Residual paths:",len(paths),sum(map(len,paths)),max(map(len,paths)))
    return data

def order_boundary():
    k,n=4,9;m=n-5
    contents=list(comps(n,k))
    states=[(c,s) for c in contents for s in permutations([i for i,v in enumerate(c) if v==1])]
    ix={s:i for i,s in enumerate(states)};N=len(states)
    rev=[ix[(c,s[::-1])] for c,s in states];total=identity=reverse=both=0
    assert N==276
    for p0 in pairings():
        r=len(p0)-2;p=p0+((1,1),)*(m-r)
        U=tuple(j for j,(u,v) in enumerate(p) if u==1)
        W=tuple(j for j,(u,v) in enumerate(p) if v==1)
        C=tuple(j for j in U if j in W)
        assert len(U)==len(W)==m
        X=[]
        for lab in product(range(k),repeat=len(p)):
            x=[0]*k;y=[0]*k
            for j,(u,v) in zip(lab,p):x[j]+=u;y[j]+=v
            X.append((lab,tuple(x),tuple(y)))
        assert len(X)==4096
        orders1=[u for u in permutations(U) if tuple(j for j in u if j in C)==C]
        orders2=list(permutations(W))
        A=[[ix[(x,tuple(lab[j] for j in u if x[lab[j]]==1))] for lab,x,y in X] for u in orders1]
        B=[[ix[(y,tuple(lab[j] for j in v if y[lab[j]]==1))] for lab,x,y in X] for v in orders2]
        for a in A:
            for b in B:
                parent=list(range(2*N));rank=[0]*(2*N)
                def find(x):
                    while parent[x]!=x:parent[x]=parent[parent[x]];x=parent[x]
                    return x
                def union(x,y):
                    x=find(x);y=find(y)
                    if x==y:return
                    if rank[x]<rank[y]:x,y=y,x
                    parent[y]=x
                    if rank[x]==rank[y]:rank[x]+=1
                for x,y in zip(a,b):union(x,N+y)
                idok=all(find(z)==find(N+z) for z in range(N))
                revok=all(find(z)==find(N+rev[z]) for z in range(N))
                assert idok or revok,(p0,a,b)
                total+=1
                if idok and revok:both+=1
                elif idok:identity+=1
                else:reverse+=1
    assert (total,identity,reverse,both)==(720,12,12,696)
    print("Order boundary:",N,total,identity,reverse,both)
if __name__=="__main__":
    import sys
    d=residual()
    order_boundary()
    if "--lean-data" in sys.argv:
        print("def coreData : List (List (List (List Nat))) := "+str(d))
