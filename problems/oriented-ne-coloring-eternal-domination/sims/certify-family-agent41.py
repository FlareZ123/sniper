"""Explicit counterexample family and certificate for the (k,2)-NE conjecture.
No external packages required. Python >= 3.8.
"""
from itertools import combinations
from collections import defaultdict, Counter

BASE = (
    ((0,2),(4,5),(2,9),(0,8),(7,8),(6,7),(1,6),(1,5),(3,4),(3,9)),
    ((1,4),(0,8),(2,9),(7,8),(6,7),(0,5),(5,6),(3,4),(3,9),(1,2)),
    ((6,7),(2,3),(2,9),(7,8),(1,8),(1,6),(4,5),(4,5),(0,3),(0,9)),
)

def pair(k,d):
    """Bipartite pair from class i to class i+d (1<=d<k/2)."""
    m=2*k-4
    if d<=3:
        E={(x,y) for x,row in enumerate(BASE[d-1]) for y in row}
        E|={(x,y) for x in range(10,m) for y in (x,10+(x-10+1)%(m-10))}
        return E
    a=10+4*(d-4)
    E={(u,v) for u in (0,1) for v in (a,a+1)}|{(u,v) for u in (a+2,a+3) for v in (0,1)}
    X=[u for u in range(2,m) if u not in (a+2,a+3)]
    Y=[v for v in range(2,m) if v not in (a,a+1)]
    E|={(u,Y[(j+t)%len(Y)]) for j,u in enumerate(X) for t in (0,1)}
    return E

def build(k):
    assert k>=7 and k%2==1
    m=2*k-4
    V={(i,x) for i in range(k) for x in range(m)}
    A=set()
    for d in range(1,(k+1)//2):
        E=pair(k,d)
        assert Counter(u for u,v in E)==Counter({u:2 for u in range(m)})
        assert Counter(v for u,v in E)==Counter({v:2 for v in range(m)})
        for i in range(k):
            j=(i+d)%k
            for u,v in E:
                x,y=(i,u),(j,v)
                if d==2 and (u,v)==(0,1):fwd=False
                elif u==0:fwd=True
                elif v==0:fwd=False
                elif u==1:fwd=False
                elif v==1:fwd=True
                else:fwd=True
                A.add((x,y) if fwd else (y,x))
    assert len(A)==k*(k-1)*m
    assert all((v,u) not in A for u,v in A)
    return V,A

def certify(k, exhaustive=True):
    m=2*k-4
    V,A=build(k)
    S={(i,0) for i in range(k)}; W={(i,1) for i in range(k)}; U=V-S-W
    O=defaultdict(set); I=defaultdict(set); N=defaultdict(set)
    for x,y in A:O[x].add(y); I[y].add(x); N[x].add(y); N[y].add(x)
    for x in V:
        assert Counter(y[0] for y in N[x])==Counter({j:2 for j in range(k) if j!=x[0]})
    for i in range(k):assert ((i,0),((i+1)%k,0)) in A
    assert all(I[x]&S for x in V-S)
    assert all(O[x]&S for x in W)
    assert all(O[x]&W for x in U)
    checks=0
    if exhaustive:
        for a,b in combinations(sorted(V-S),2):
            if not {a,b}&W:continue
            g,v=(a,b) if a in W else (b,a)
            C=S|{g,v}
            for u in V-C:
                M={x:x for x in C}
                if v not in W and u in (O[v]&W):M[v]=u
                else:
                    w=v if v in W else min(O[v]&W)
                    assert w!=u
                    M[v]=w
                    r=min(O[g]&S); q=min(I[u]&S)
                    M[g]=r
                    while r!=q:
                        nxt=((r[0]+1)%k,0)
                        M[r]=nxt; r=nxt
                    M[q]=u
                D=set(M.values())
                assert len(D)==len(C)==k+2 and u in D and S<=D and D&W
                assert all(x==y or (x,y) in A for x,y in M.items())
                checks+=1
    print(f'k={k}, m={m}, n={k*m}, guards<={k+2}, lower={(k*m+2*k-2)//(2*k-1)}, explicit responses={checks}')

if __name__=='__main__':
    for k in (7,9,11,13,21,51):certify(k,k<=9)
