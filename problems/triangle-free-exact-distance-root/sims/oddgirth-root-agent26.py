"""Prescribed odd-girth reduction: independent exact small root search and witnesses."""
from itertools import combinations
from collections import deque
from connected_root_agent26 import graph, edges, square, mincover, exact_solver, distances, bits
from apex_root_agent26 import pad

def target(F,k,r,s,singleton=True):
    n=len(F); p=n
    def group(sz):
        nonlocal p
        a=list(range(p,p+sz));p+=sz;return a
    U,C0,L,R=[group(r) for _ in range(4)]; C1=group(k)
    P=[L]+[group(1 if singleton and i==1 else r) for i in range(1,2*s)]+[R]
    def clique(a):return list(combinations(a,2))
    def join(a,b):return [(x,y) for x in a for y in b]
    E=edges(F)+clique(U)+clique(C0+C1+L)+clique(R)+join(list(range(n)),U)+join(U,R)
    for a in P[1:-1]:E+=clique(a)
    for i in range(2*s-1):E+=join(P[i],P[i+2])
    E+=join(U,P[1])+join(C0,P[-2])
    return graph(p,E),(U,C0,L,R,C1,P)

def witness(F,k,r,s,cover):
    G,(U,C0,L,R,C1,P)=target(F,k,r,s)
    E=[(u,v) for u in U for v in C0+C1+L]+[(a,b) for a in R for b in C0]
    E += [(a,b) for i in range(2*s) for a in P[i] for b in P[i+1]]
    E += [(c,x) for c,Q in zip(C1,cover) for x in Q]
    H=graph(len(G),E);assert square(H)==G
    return G,H,P[1][0]

def oddgirth(H):
    best=2*len(H)+1
    for v in range(len(H)):
        q=deque([(v,0)]); ds={(v,0):0}
        while q:
            x,p=q.popleft();d=ds[x,p]
            if d>=best:continue
            if x==v and p:best=d;break
            for y in bits(H[x]):
                k=(y,1-p)
                if k not in ds:ds[k]=d+1;q.append(k)
    return best

def bipartite(H,delete):
    color={}
    for x in range(len(H)):
        if x==delete or x in color:continue
        color[x]=0;q=[x]
        for v in q:
            for w in bits(H[v]):
                if w==delete:continue
                if w in color:
                    if color[w]==color[v]:return False
                else:color[w]=1-color[v];q.append(w)
    return True

def main():
    decisions=no=forced=construction=deletions=0
    for n in range(2,5):
        es=list(combinations(range(n),2))
        for m in range(1<<len(es)):
            F=graph(n,[e for j,e in enumerate(es) if m>>j&1])
            if not all(F):continue
            cv=mincover(F)
            for s in (2,3,4):
                if s==4 and n>3:continue
                for k in (1,2,3):
                    G,lab=target(F,k,1,s);solve=exact_solver(G);H=solve()
                    assert (H is not None)==(len(cv)<=k)
                    decisions+=1;no+=H is None
                    if H is not None:
                        assert oddgirth(H)==2*s+3
                        if n<=3:
                            C1=lab[4]
                            for x in range(n):
                                for y in range(len(G)):
                                    if x!=y and y not in C1 and not G[x]>>y&1:
                                        assert solve(required=[(x,y)]) is None
                                        forced+=1
            for r in (1,2,3):
                F0=graph(n+2*max(0,2*r-2),edges(F)+[(n+2*i,n+2*i+1) for i in range(max(0,2*r-2))]);Q0=cv+[[n+2*i,n+2*i+1] for i in range(max(0,2*r-2))]
                F1,Q1=pad(F0,Q0,r)
                for s in (2,3,5):
                    G,H,b=witness(F1,len(Q1),r,s,Q1);N=len(G)
                    assert oddgirth(H)==2*s+3 and bipartite(H,b)
                    assert max(distances(G,x)[1] for x in range(N))==s+3
                    assert max(distances(H,x)[1] for x in range(N))==s+3
                    if n==2 and r<=2:
                        for J in (G,H):
                            for j in range(r):
                                for cut in combinations(range(N),j):
                                    mask=sum(1<<x for x in cut);start=next(x for x in range(N) if x not in cut)
                                    assert distances(J,start,mask)[0]==((1<<N)-1)^mask;deletions+=1
                    construction+=1
    F=graph(6,[(0,1),(2,3),(4,5)])
    for s in (2,3):
        for k in (2,3):
            G,lab=target(F,k,2,s);H=exact_solver(G)();assert (H is not None)==(k>=3)
            decisions+=1;no+=H is None
            if H is not None:assert oddgirth(H)==2*s+3
    print(decisions,'exact root/ECC decisions;',no,'NO;',forced,'forced exclusions;',construction,'robust odd-girth constructions;',deletions,'exact deletion checks')
if __name__=='__main__':main()
