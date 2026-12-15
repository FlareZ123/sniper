#!/usr/bin/env python3
"""Exact regression of the overlapping vertex-path-cover extension.
Imports the frozen standard-library edge-cover oracle and graph utilities.
"""
from collections import Counter
from itertools import combinations
from random import Random
from edgecover84 import graph, connected, geodesics, cover_solver, peel, completion_dp


def vpaths(n,E):
    out=[(1<<v,v,v) for v in range(n)]
    for mask,u,v in geodesics(n,E):
        vm=0
        for i,(x,y) in enumerate(E):
            if mask>>i&1: vm|=(1<<x)|(1<<y)
        out.append((vm,u,v))
    return out


def vc(l,f,h,z,k):
    if k>0: return (max(0,l-k)+1)//2
    if l==0: return 1-z
    return (l+(h if z else f)+1)//2


def vtype(l,f,h,z,w):
    r=max(0,l-w); u=int(l==0 and not z and w==0)
    a=1 if u else (2 if w==0 and (h if z else f) and l%2==0 else r%2)
    return vc(l,f,h,z,w),a,int(a==2),int(r>=2),r,u


def formula(L,F,H,Z,W):
    g,a,t,b,r,u=map(sum,zip(*(vtype(*x) for x in zip(L,F,H,Z,W))))
    assert 2*g-a==r+u
    e=int(a==2 and t==1 and b==1)
    return (r+u+1)//2+e


def dp(L,F,H,Z,W):
    base=sum(vc(*x) for x in zip(L,F,H,Z,W)); best=base
    for p in range(1,base+1):
        inf=base+1; v=[0]+[inf]*(2*p)
        for l,f,h,z,w in zip(L,F,H,Z,W):
            nxt=[inf]*(2*p+1); C=[vc(l,f,h,z,w+d) for d in range(p+1)]
            for i,a in enumerate(v):
                if a>=inf: continue
                for d in range(min(p,2*p-i)+1): nxt[i+d]=min(nxt[i+d],a+C[d])
            v=nxt
        best=min(best,p+v[2*p])
    return best


def test_tree(n,E):
    g=graph(n,E); paths=vpaths(n,E); solve=cover_solver(n,paths); tests=0
    for root in range(n):
        l=sum(len(g[v])==1 for v in range(n) if v!=root); f=int(len(g[root])==1)
        h=int(f and len(g[g[root][0][0]])==2)
        free=[1<<root]+[m for m,u,v in paths if root in (u,v)]
        for z in [0,1]:
            reach={z<<root}
            for k in range(l+2):
                actual=min(solve(m) for m in reach)
                assert actual==vc(l,f,h,z,k),(E,root,k,z,actual,vc(l,f,h,z,k))
                tests+=1; reach={m|p for m in reach for p in free}
    return tests


def reduce_vertex(n,E):
    red=peel(n,E)
    if red is None: return max(1,(sum(len(x)==1 for x in graph(n,E))+1)//2),0
    C,ce,L,F=red; b=len(C); g=graph(n,E); cs=set(C)
    H=[]
    for v in C:
        nbr=[u for u,_ in g[v] if u not in cs]
        H.append(int(len(nbr)==1 and len(g[nbr[0]])==2))
    c=len(ce)-b+1; t=3*c-3 if c>=2 else 1
    paths=[(m,u,v) for m,u,v in vpaths(b,ce) if u!=v]
    cap=min(b,8*t); best=n; seen=0
    def rec(i,mask,w,k):
        nonlocal best,seen
        Z=[(mask>>j)&1 for j in range(b)]
        best=min(best,k+formula(L,F,H,Z,w)); seen+=1
        if k>=min(cap,best-1): return
        # Any vertex-union inclusion-minimal witness has a private vertex for
        # each path. Hence in sorted order every path adds a new vertex.
        for j in range(i,len(paths)):
            p,u,v=paths[j]
            if p&~mask==0: continue
            w[u]+=1; w[v]+=1; rec(j+1,mask|p,w,k+1); w[u]-=1; w[v]-=1
    rec(0,0,[0]*b,0)
    return best,seen


def greedy_union(I):
    # Greedy covers all edges of the possibly disconnected interval union.
    todo={x for l,r in I for x in range(l,r)}; ids=[]
    while todo:
        a=min(todo); i=max((i for i,(l,r) in enumerate(I) if l<=a<r),key=lambda i:(I[i][1],-I[i][0]))
        ids.append(i); l,r=I[i]; todo.difference_update(range(l,r))
    return ids


def compress_union(L,I):
    endpoint=Counter(x for pair in I for x in pair); union=lambda J:{x for l,r in J for x in range(l,r)}
    old=union(I); n=len(I); steps=0
    while True:
        ids=greedy_union(I)
        if len(ids)<=6: return steps
        C=[I[i] for i in ids]
        assert all(x[0]<y[0] and x[1]<y[1] for x,y in zip(C,C[1:]))
        assert all(C[i+2][0]>C[i][1] for i in range(len(C)-2))
        j=next((j for j in range(len(C)-2) if 2*(C[j+2][1]-C[j][0])<=L),None)
        assert j is not None,(L,C)
        (u1,v1),(u2,v2),(u3,v3)=C[j:j+3]; new=[(u1,v3),(u2,u3),(v1,v2)]
        assert all(u<v and 2*(v-u)<=L for u,v in new)
        remove=set(ids[j:j+3]); I=[p for i,p in enumerate(I) if i not in remove]+new
        assert old<=union(I) and Counter(x for pair in I for x in pair)==endpoint and len(I)==n
        assert len(greedy_union(I))<=len(ids)-2; steps+=1


def main():
    rng=Random(84020261215); counts=Counter()
    def check(n,E):
        oracle=cover_solver(n,vpaths(n,E))(0); ans,w=reduce_vertex(n,E)
        assert ans==oracle,(n,E,ans,oracle)
        counts['vertex_graphs']+=1; counts['witness_states']+=w
    for n in range(1,6):
        E=list(combinations(range(n),2))
        for mask in range(1<<len(E)):
            edges=[e for j,e in enumerate(E) if mask>>j&1]
            if not connected(n,edges): continue
            check(n,edges)
            if len(edges)==n-1: counts['tree_vertex_ports']+=test_tree(n,edges)
    for _ in range(150):
        n=rng.randrange(6,10); E=[(i,rng.randrange(i)) for i in range(1,n)]
        counts['tree_vertex_ports']+=test_tree(n,E)
        for _ in range(rng.randrange(1,3)):
            E.append(rng.choice([e for e in combinations(range(n),2) if e not in E and e[::-1] not in E]))
        check(n,E)
    for _ in range(2000):
        n=rng.randrange(1,8); L=[rng.randrange(8) for _ in range(n)]; F=[int(l>0 and rng.randrange(2)) for l in L]
        H=[f*rng.randrange(2) for f in F]; W=[rng.randrange(5) for _ in L]; Z=[int(w>0 or rng.randrange(2)) for w in W]
        a=formula(L,F,H,Z,W); b=dp(L,F,H,Z,W)
        assert a==b,(L,F,H,Z,W,a,b)
        counts['vertex_completion_arrays']+=1
    for _ in range(1000):
        L=rng.randrange(8,101); I=[(x,x+1) for x in range(1,L-1) if rng.random()<.7]
        for _ in range(rng.randrange(6)):
            u=rng.randrange(1,L-1); I.append((u,rng.randrange(u+1,L)))
        counts['union_swaps']+=compress_union(L,I); counts['union_families']+=1
    print(dict(counts)); print('PASS: vertex cover, vertex tree ports, completion, disconnected interval union compression')


if __name__=='__main__': main()
