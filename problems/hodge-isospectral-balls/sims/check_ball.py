#!/usr/bin/env python3
"""Exact certificates for two Hodge-cospectral PL balls (stdlib only)."""
from itertools import combinations
S = [(0,1,2),(0,1,3),(0,3,4),(2,3,4),(1,2,5),(2,3,5),
     (0,2,6),(0,4,6),(2,4,6),(1,3,7),(1,5,7),(3,5,7)]
D = S[1:]
A = D + [(0,1,8),(0,8,9)]
B = D + [(0,1,8),(1,8,9)]
G = [1,0,3,2,5,4,7,6,8,9]
def faces(facets):
    n = len(facets[0]); return [sorted({tuple(sorted(x)) for f in facets for x in combinations(f,k)}) for k in range(1,n+1)]
def mapped(f,g): return tuple(sorted(g[x] for x in f))
def dual(F): return {(i,j) for i in range(len(F)) for j in range(i+1,len(F)) if len(set(F[i])&set(F[j]))==len(F[0])-1}
def degree(E,v): return sum(v in e for e in E)
def cone(F): return [tuple(sorted(f+(10,))) for f in F]
def transpose(M): return list(map(list,zip(*M)))
def mul(A,B): return [[sum(x*y for x,y in zip(r,c)) for c in zip(*B)] for r in A]
def boundary(F,G):
    idx={f:i for i,f in enumerate(F)}; M=[[0]*len(G) for f in F]
    for j,g in enumerate(G):
        for k in range(len(g)): M[idx[g[:k]+g[k+1:]]][j]=(-1)**k
    return M
def laplacians(F):
    d=faces(F); B=[boundary(d[k],d[k+1]) for k in range(len(d)-1)]; L=[]
    for k,f in enumerate(d):
        n=len(f); M=[[0]*n for _ in range(n)]
        for T in ([mul(transpose(B[k-1]),B[k-1])] if k else [])+([mul(B[k],transpose(B[k]))] if k<len(B) else []):
            M=[[a+b for a,b in zip(r,s)] for r,s in zip(M,T)]
        L.append(M)
    return L
def traces(M):
    n=len(M); T=[[int(i==j) for j in range(n)] for i in range(n)]; out=[]
    for _ in range(n): T=mul(T,M); out.append(sum(T[i][i] for i in range(n)))
    return out
def run():
    assert {mapped(t,G) for t in S}==set(S)
    FA,FB=faces(A),faces(B)
    assert {mapped(e,G) for e in FA[1]}==set(FB[1])
    assert dual(A)==dual(B)
    assert [len(x) for x in FA]==[10,22,13]
    E=faces(D)[1]
    assert {v for v in range(10) if degree(FA[1],v)==2}=={9}
    assert {v for v in range(10) if degree(FB[1],v)==2}=={9}
    assert degree(FA[1],8)==degree(FB[1],8)==3
    assert degree(FA[1],0)==degree(FB[1],1)==7
    bd={e for e in E if sum(set(e)<=set(t) for t in D)==1}
    assert bd=={(0,1),(0,2),(1,2)}
    def adjacent(u,v):return tuple(sorted((u,v))) in E
    assert {v for v in range(8) if degree(E,v)==3 and adjacent(v,0) and adjacent(v,2)}=={6}
    assert not {v for v in range(8) if degree(E,v)==3 and adjacent(v,1) and adjacent(v,2)}
    for F in (A,B):
        E2=faces(cone(F))[1]
        assert {v for v in range(11) if degree(E2,v)==10}=={10}
    for X,Y in [(A,B),(cone(A),cone(B))]:
        f=[len(x) for x in faces(X)]
        for k,(L,R) in enumerate(zip(laplacians(X),laplacians(Y))):
            assert traces(L)==traces(R), (f,k)
            print('equal exact power traces:',f,'degree',k,'size',len(L))
    print('PASS: nonisomorphic disk and genuine PL 3-ball pair, exact all-degree spectra.')
if __name__=='__main__':run()
