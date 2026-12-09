#!/usr/bin/env python3
"""Exact independent diagnostics: no staircase formula used in evaluator."""
import itertools, functools
def comps(n,d):
    if n==1:
        yield (d,); return
    for i in range(d+1):
        for t in comps(n-1,d-i):yield (i,)+t
def sub(u,v):return all(a>=b for a,b in zip(u,v))
def rankmod(cols,p):
    piv={}
    for col in cols:
        col={i:v%p for i,v in col.items() if v%p}
        while col:
            i=max(col)
            if i not in piv:
                inv=pow(col[i],-1,p)
                piv[i]={j:v*inv%p for j,v in col.items()}
                break
            v=col[i]
            for j,w in piv[i].items():
                n=(col.get(j,0)-v*w)%p
                if n:col[j]=n
                else:col.pop(j,None)
    return len(piv)
def generators(a,b,c):
    D=a+b+c+3
    J=[(D,0,0),(0,D,0),(a+c+2,b+1,0),(c+1,a+b+2,0),(D-1,0,1),(0,D-c-1,1)]
    return D,{u for u in comps(3,D) if any(sub(u,g) for g in J)}
def evaluate(G,d,p):
    G=tuple(G); m=[max(g[j] for g in G) for j in range(3)]
    @functools.lru_cache(None)
    def isstd(u):return not any(sub(u,g) for g in G)
    def std(u):
        if any(x<0 for x in u):return False
        return isstd(tuple(min(u[j],m[j]) for j in range(3)))
    def advance(u,j):return tuple(u[i]+int(i==j) for i in range(3))
    # Every socle coordinate is strictly below maximum generator exponent.
    s=h=-10000
    for u in itertools.product(*(range(v) for v in m)):
        if std(u) and not any(std(advance(u,j)) for j in range(3)):
            s=max(s,sum(u))
    b=max(0,s-d+1)
    # Generic L can be x+y+z by diagonal coordinate scaling; zero columns are socle.
    for k in range(s-1,d-2,-1):
        src=[u for u in comps(3,k) if std(u)]
        target={u:i for i,u in enumerate(u for u in comps(3,k+1) if std(u))}
        cols=[]
        for u in src:
            col={target[advance(u,j)]:1 for j in range(3) if advance(u,j) in target}
            if col:cols.append(col)
        if rankmod(cols,p)<len(cols):
            h=k;break
    c=max(0,h-d+2)
    # H1(Q) contributes d-1; H3(Q) contributes socle degree s.
    # H2(Q) in multidegree u has dimension components-1 in the graph
    # of minimal generators dividing u, edges where pair lcm strictly divides u.
    # Pair syzygies generate the relation module; lower-degree pair syzygies
    # identify exactly the vertices in these components.
    a=max(0,b)
    pairs={tuple(max(v[i],w[i]) for i in range(3)) for v,w in itertools.combinations(G,2)}
    for u in pairs:
        reg=sum(u)-d-1
        if reg<=a:continue
        div=[g for g in G if sub(u,g)]
        parent=list(range(len(div)))
        def find(i):
            while parent[i]!=i:
                parent[i]=parent[parent[i]];i=parent[i]
            return i
        for j in range(3):
            inds=[i for i,g in enumerate(div) if g[j]<u[j]]
            if inds:
                for i in inds[1:]:parent[find(i)]=find(inds[0])
        if len({find(i) for i in range(len(div))})>1:a=reg
    return a,b,c
if __name__=="__main__":
    n=ng=0
    for a in range(9):
        for b in range(a+1):
            for c in range(b+1):
                D,G=generators(a,b,c)
                for p in (2,101):assert evaluate(G,D,p)==(a,b,c),(a,b,c,p)
                n+=1;ng+=len(G)
    print("PASS",n,ng,"characteristics 2 and 101")
