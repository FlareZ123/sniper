from collections import Counter
from math import comb
F = [(0,1),(0,8),(1,2),(1,6),(2,3),(2,5),(3,4),(6,7),(8,9),(8,12),(9,10),(10,11)]
H = [(0,1),(0,6),(0,12),(1,2),(2,3),(2,5),(3,4),(6,7),(6,10),(7,8),(8,9),(10,11)]
def mul(A,B):
    C=Counter()
    for (j,h,d),c in A.items():
        for (k,i,e),b in B.items():
            C[j+k,h+i,d+e]+=c*b
    return C
def shift(A,j,h,d):
    return Counter({(k+j,i+h,e+d):c for (k,i,e),c in A.items()})
def certificate(E):
    adj=[[] for _ in range(13)]
    for v,w in E: adj[v].append(w); adj[w].append(v)
    deg=list(map(len,adj))
    seen=set()
    def visit(v,p):
        assert v not in seen; seen.add(v)
        A=Counter({(0,0,0):1}); B=Counter({(1,0,deg[v]):1})
        for w in adj[v]:
            if w==p: continue
            C,D=visit(w,v)
            A=mul(A,C+D); B=mul(B,C+shift(D,0,1,0))
        return A,B
    A,B=visit(0,-1); assert len(seen)==13
    P=A+B; assert sum(P.values())==8192
    L=Counter((deg[v],tuple(sorted(deg[w] for w in adj[v]))) for v in range(13))
    return P,L
P,L=certificate(F); Q,M=certificate(H)
assert P==Q and L==M
print('PASS: polynomial bins',len(P),'total',sum(P.values()),'local types',len(L))
print(sorted(L.items()))
