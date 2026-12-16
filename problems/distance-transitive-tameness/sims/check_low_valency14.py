"""Exact all-pair witness verification for residual low-valency graphs.
No external libraries. Vertices ordered and tagged on each side of matchings.
"""
from collections import Counter, deque
from itertools import permutations


def perkel():
    V = [(i,j) for i in range(3) for j in range(19)]
    N = {v:set() for v in V}
    for i,j in V:
        for k in range(19):
            if pow((k-j)%19,3,19)==pow(2,6*i,19):
                w=((i+1)%3,k)
                N[i,j].add(w); N[w].add((i,j))
    return N


def paley(p):
    R={x*x%p for x in range(1,p)}
    return {x:{(x+r)%p for r in R} for x in range(p)}


def bfs(N,x):
    D={x:0}; q=deque([x])
    while q:
        v=q.popleft()
        for w in N[v]:
            if w not in D:
                D[w]=D[v]+1; q.append(w)
    return D


def check(N,b,c):
    V=sorted(N); k=b[0]; h=len(b); b=b+[0]; c=[0]+c
    assert all(len(N[v])==k and v not in N[v] and all(v in N[w] for w in N[v]) for v in V)
    D={x:bfs(N,x) for x in V}
    assert all(len(D[x])==len(V) and max(D[x].values())==h for x in V)
    counts=Counter()
    def layer(A,B,l):
        A=tuple(u for u in sorted(A) if any(D[u][v]==l for v in B))
        B=tuple(v for v in sorted(B) if any(D[u][v]==l for u in A))
        assert len(A)==len(B)
        p=next((p for p in permutations(B) if all(D[u][v]==l for u,v in zip(A,p))),None)
        assert p is not None, (x,y,l,A,B)
        return set(A),set(B)
    for x in V:
        for y in V:
            d=D[x][y]
            if d==0: continue
            assert tuple(sum(D[x][w]==d+i for w in N[y]) for i in (-1,0,1))==(c[d],k-b[d]-c[d],b[d])
            M={u for u in N[x] if D[y][u]==d}; T={v for v in N[y] if D[x][v]==d}
            P={u for u in N[x] if D[y][u]==d+1}; Q={v for v in N[y] if D[x][v]==d+1}
            A,B=layer(M,T,d-1); C,E=layer(P,Q,d); F,G=layer(P-C,Q-E,d+1)
            counts[d,len(A),len(C),len(F)]+=1
    assert sum(counts.values())==len(V)*(len(V)-1)
    return sorted(counts.items())


if __name__=='__main__':
    print('Perkel',check(perkel(),[6,5,2],[1,1,3]))
    for p in (13,17):
        k=(p-1)//2; m=(p-1)//4
        print('Paley',p,check(paley(p),[k,m],[1,m]))
