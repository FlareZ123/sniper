"""Exact reproducible certificate for a nonflag smooth projective fourfold.
No external packages; arithmetic is rational. Ray indices are zero-based.
Support convention: inequalities <u_i,x> <= h_i (outward normals).
"""
from fractions import Fraction as F
from itertools import combinations
from math import lcm


def solve(A, b):
    n = len(b)
    M = [[F(x) for x in row] + [F(y)] for row, y in zip(A, b)]
    for i in range(n):
        p = next(j for j in range(i,n) if M[j][i])
        M[i], M[p] = M[p], M[i]
        v = M[i][i]
        M[i] = [x/v for x in M[i]]
        for j in range(n):
            if j != i:
                v = M[j][i]
                M[j] = [x-v*y for x,y in zip(M[j],M[i])]
    return [r[-1] for r in M]


def rank(A):
    A = [[F(x) for x in row] for row in A]
    i = 0
    for k in range(len(A[0])):
        p = next((j for j in range(i,len(A)) if A[j][k]),None)
        if p is None: continue
        A[i],A[p] = A[p],A[i]
        v = A[i][k]
        for j in range(i+1,len(A)):
            w = A[j][k]/v
            A[j] = [x-w*y for x,y in zip(A[j],A[i])]
        i += 1
    return i


def dot(a,b): return sum(x*y for x,y in zip(a,b))
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def trans(a): return list(zip(*a))


def vertices(U, facets, h):
    for C in facets:
        A = [U[i] for i in C]
        # Inverse has integral columns: smoothness certificate.
        for j in range(4):
            assert all(x.denominator==1 for x in solve(A,[int(i==j) for i in range(4)]))
        x = solve(A,[h[i] for i in C])
        assert all(dot(u,x)==h[i] if i in C else dot(u,x)<h[i]
                   for i,u in enumerate(U))
        yield x


def build(k,path):
    U = [(1,0,0,0),(0,1,0,0),(-1,-1,k,0),(0,0,1,0),(0,0,0,1),(0,0,-1,-1)]
    # Outward-normal version of product-of-triangles polytope:
    # x1,x2,x3,x4<=0, x3+x4>=-1, x1+x2>=k*x3-(1+abs(k)).
    h = list(map(F,[0,0,1+abs(k),0,0,1]))
    facets = [tuple(a+b) for a in combinations(range(3),2)
              for b in combinations(range(3,6),2)]
    for a,b in path:
        assert any(a in C and b in C for C in facets)
        u = add(U[a],U[b]); s = len(U)
        slack = [h[a]+h[b]-dot(u,x) for x in vertices(U,facets,h)]
        eps = min(v for v in slack if v>0)/2
        U.append(u); h.append(h[a]+h[b]-eps)
        facets = [tuple(sorted(set(C)-{i}|{s})) if i is not None else C
                  for C in facets for i in ((a,b) if a in C and b in C else (None,))]
    list(vertices(U,facets,h))
    L = lcm(*(x.denominator for x in h))
    return U,facets,[int(L*x) for x in h]


def all_faces(facets):
    return {f for C in facets for r in range(len(C)+1) for f in combinations(C,r)}


def missing_cliques(facets):
    F = all_faces(facets); V = sorted({i for C in facets for i in C}); E = {f for f in F if len(f)==2}
    # A minimal nonface has at most dim+2 vertices. Here each maximal cone has <=4.
    return [C for r in range(3,max(map(len,facets))+2) for C in combinations(V,r)
            if C not in F and all(C[:j]+C[j+1:] in F for j in range(r))
            and all(e in E for e in combinations(C,2))]


def cone_coordinates(U,facets,s):
    for C in facets:
        c=solve(trans([U[i] for i in C]),s)
        if all(x>=0 for x in c):
            assert all(x.denominator==1 for x in c)
            return {i:int(x) for i,x in zip(C,c) if x}
    raise AssertionError('not a complete fan')


def main():
    path=[(4,5),(0,5),(1,7),(2,4),(1,9),(0,6),(2,11),(2,3),(0,13)]
    U,facets,h=build(-2,path); n=len(U); E=all_faces(facets)
    assert missing_cliques(facets)==[(0,1,2)]
    assert all(not missing_cliques([tuple(j for j in C if j!=i) for C in facets if i in C]) for i in range(n))
    assert rank([U[i] for i in (0,1,2)])==3
    # Every clique is a cone or this one missing triangle: no dependent clique.
    assert not any(set((0,1,2))<set(C) and all(e in E for e in combinations(C,2))
                   for C in combinations(range(n),4))
    pairs=[e for e in combinations(range(n),2) if e not in E]
    def relation(P):
        s=tuple(sum(U[i][j] for i in P) for j in range(4)); c=cone_coordinates(U,facets,s)
        z=[int(i in P)-c.get(i,0) for i in range(n)]
        assert all(dot(row,z)==0 for row in trans(U))
        return z,dot(z,h)
    rows={e:relation(e) for e in pairs}
    assert all(d>0 for _,d in rows.values())
    order=sorted(pairs,key=lambda e:(rows[e][1],e),reverse=True)
    for e in pairs:
        z,d=rows[e]; i,j=e
        assert z[i]*z[j]==1
        for f in pairs:
            if f==e: continue
            a,b=f; v=z[a]*z[b]
            assert v<=0 and (v==0 or rows[f][1]<d)
    x,_=relation((0,1,2)); assert any(x)
    B=[[a*b for b in x] for a in x]; used=[]
    for i,j in order:
        c=-B[i][j]; assert c>=0
        z,_=rows[i,j]
        if c: used.append(((i,j),c,z))
        B=[[B[a][b]+c*z[a]*z[b] for b in range(n)] for a in range(n)]
    assert all(B[i][j]==0 for i,j in pairs)
    assert all(dot(row,col)==0 for row in trans(U) for col in trans(B))
    assert any(B[i][i]>0 for i in range(n))
    print('rays, maximal cones, nonedges',n,len(facets),len(pairs))
    print('integral support values',h)
    print('initial relation',x)
    print('nonzero cancellation coefficients',[(e,c) for e,c,z in used])
    print('Gram rank',rank(B),'trace',sum(B[i][i] for i in range(n)))
    print('PASS: all clique rays independent, all ray links flag, yet non-TNS')

if __name__=='__main__': main()
