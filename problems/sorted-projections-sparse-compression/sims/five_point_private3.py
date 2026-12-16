"""Exact independent corroboration of all reduced order-5 Latin-square ranks."""
from itertools import permutations
from collections import Counter

N=5
D=[(1,0),(0,1),(1,1),(2,1),(3,1)]

def squares():
    rows=[tuple(range(N))]
    used=[{i} for i in range(N)]
    ps=[list(p for p in permutations(range(N)) if p[0]==r) for r in range(N)]
    def go(r):
        if r==N:
            yield tuple(rows)
            return
        for row in ps[r]:
            if any(row[j] in used[j] for j in range(N)): continue
            rows.append(row)
            for j in range(N): used[j].add(row[j])
            yield from go(r+1)
            for j in range(N): used[j].remove(row[j])
            rows.pop()
    yield from go(1)

def mat(L):
    M=[]
    for i in range(N):
        for j in range(N):
            u,v=D[L[i][j]]
            row=[0]*(4*N)
            row[2*i]=u;row[2*i+1]=v;row[2*(N+j)]=-u;row[2*(N+j)+1]=-v
            M.append(row)
    return M

def rank(M,P):
    A=[[a%P for a in row] for row in M]; r=0
    for c in range(len(A[0])):
        t=next((i for i in range(r,len(A)) if A[i][c]),None)
        if t is None: continue
        A[t],A[r]=A[r],A[t]; a=pow(A[r][c],-1,P); A[r]=[(v*a)%P for v in A[r]]
        for i in range(r+1,len(A)):
            b=A[i][c]
            if b: A[i]=[(u-b*v)%P for u,v in zip(A[i],A[r])]
        r+=1
    return r

if __name__=='__main__':
    Ls=list(squares())
    assert len(Ls)==56
    for P in (2,1000003):
        counts=Counter(rank(mat(L),P) for L in Ls)
        assert counts=={18:56}
        print(P,len(Ls),dict(counts))
    X=[(0,0),(1,1),(2,-3),(3,-2)]
    Y=[(0,1),(2,0),(1,-2),(3,-3)]
    def proj(S,d): return sorted(d[0]*x+d[1]*y for x,y in S)
    assert all(proj(X,d)==proj(Y,d) for d in D[:4])
    assert proj(X,D[4])!=proj(Y,D[4])
