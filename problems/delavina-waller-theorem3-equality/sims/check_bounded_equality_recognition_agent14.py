"""Diagnostic for bounded-occurrence reduction, relay and stretched graph."""
from itertools import product
from collections import Counter, deque

def split(clauses):
    occurrences={}; out=[]; n=0
    for c in clauses:
        d=[]
        for lit in c:
            n+=1; occurrences.setdefault(abs(lit),[]).append(n)
            d.append(n if lit>0 else -n)
        out.append(tuple(d))
    for copies in occurrences.values():
        if len(copies)>1:
            out.extend((-u,v) for u,v in zip(copies,copies[1:]+copies[:1]))
    assert max(Counter(abs(l) for c in out for l in c).values())<=3
    return n,out

def gadget(n,clauses):
    groups=[(0,1)]; edges=[]
    def pair():
        g=(2*len(groups),2*len(groups)+1);groups.append(g);return g
    relay=[];r,t=0,1
    for _ in range(2*n+len(clauses)):
        a,b=pair();c,d=pair()
        edges.extend([(r,a),(r,b),(t,b),(t,c),(r,d),(t,d)])
        r,t=a,c;relay.append((r,t))
    X=[(pair(),pair()) for _ in range(n)]
    for i,(R,T) in enumerate(X):
        for j in (0,1):
            r,t=relay[2*i+j];edges.extend([(r,R[j]),(t,T[j])])
        edges.extend([(R[0],T[1]),(R[1],T[0])])
    for j,c in enumerate(clauses):
        r,t=relay[2*n+j];path=[r]
        for lit in c:
            o,z=pair();R,T=X[abs(lit)-1];f=int(lit<0)
            edges.extend([(z,R[f]),(z,T[f]),(o,R[1-f]),(o,T[1-f])]);path.append(o)
        path.append(t);edges.extend(zip(path,path[1:]))
    assert all(u//2!=v//2 for u,v in edges)
    assert len({tuple(sorted(e)) for e in edges})==len(edges)
    return groups,edges

def sat_formula(n,clauses):
    return any(all(any(bool(x[abs(l)-1])==(l>0) for l in c) for c in clauses) for x in product((0,1),repeat=n))

def check_coloring(groups,edges):
    adj=[[] for _ in range(2*len(groups))]
    for u,v in edges:adj[u].append(v);adj[v].append(u)
    assert max(2+(i>=2)+len(v) for i,v in enumerate(adj))<=8
    z=[0]*len(adj);z[0]=1;z[1]=2
    states=[(1,0),(2,0),(0,1),(0,2),(1,2),(2,1)]
    def dfs(i):
        if i==len(groups):return True
        u,v=groups[i]
        for a,b in states:
            z[u],z[v]=a,b
            if all(not z[w] or not z[t] or z[w]==z[t] for w in (u,v) for t in adj[w]):
                if dfs(i+1):return True
            z[u]=z[v]=0
        return False
    return dfs(1)

def stretched_graph(groups,edges,ell):
    adj=[set() for _ in range(2*len(groups))]
    def vertex():adj.append(set());return len(adj)-1
    def edge(u,v):adj[u].add(v);adj[v].add(u)
    for u,v in groups:edge(u,v)
    for u in range(2*len(groups)):edge(u,vertex())
    for u,v in edges+groups[1:]:
        w=u
        for _ in range(ell):
            a=vertex();b=vertex();edge(w,a);edge(a,b);edge(b,vertex());w=b
        a=vertex();edge(w,a);edge(a,v)
    return adj

def girth(adj):
    g=len(adj)+1
    for s in range(len(adj)):
        dist={s:0};parent={s:-1};q=deque([s])
        while q:
            u=q.popleft()
            if 2*dist[u]+1>=g:continue
            for v in adj[u]:
                if v not in dist:dist[v]=dist[u]+1;parent[v]=u;q.append(v)
                elif parent[u]!=v and parent[v]!=u:g=min(g,dist[u]+dist[v]+1)
    return g

def check(n,clauses):
    p,cs=split(clauses);groups,edges=gadget(p,cs)
    ans=check_coloring(groups,edges);assert ans==sat_formula(n,clauses)
    return ans,groups,edges

if __name__=="__main__":
    import random
    fixed=[(1,[(1,1,1)]),(1,[(1,1,1),(-1,-1,-1)])]
    for n,cs in fixed:
        ans,groups,edges=check(n,cs);print(n,len(cs),ans)
        if len(cs)==1:
            for ell in (0,1,3):
                adj=stretched_graph(groups,edges,ell);gg=girth(adj)
                assert gg>=2*(ell+1)+1 and max(map(len,adj))<=8
                print("ell",ell,"vertices",len(adj),"girth",gg,"maxdeg",max(map(len,adj)))
    r=random.Random(141608);sat=0
    for _ in range(20):
        n=r.randrange(1,4);q=r.randrange(1,3);lits=[j for j in range(-n,n+1) if j]
        cs=[tuple(r.choice(lits) for _ in range(3)) for _ in range(q)]
        sat+=check(n,cs)[0]
    print("20 seeded cases PASS",sat,"SAT",20-sat,"UNSAT")
