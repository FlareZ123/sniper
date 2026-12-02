#!/usr/bin/env python3
"""Exhaustive split-coordinate singular-pencil and finite-field bound diagnostics."""
from itertools import product
import sympy as sp

x,y,z,r,s,t=sp.symbols('x y z r s t')
H=sp.Matrix([[0,z+t,y-s],[z-t,0,x+r],[y+s,x-r,0]])
assert sp.expand(H.det()-2*(x*y*z+x*s*t+y*r*t+z*r*s))==0
C0=sp.Matrix([[0,1,-1],[-1,0,1],[1,-1,0]])
assert C0.adjugate()==sp.ones(3)
D=sp.diag(x,y,z)*C0
assert D.adjugate()==sp.ones(3)*sp.diag(y*z,x*z,x*y)
print('PASS: determinant and common-kernel adjugate identities',flush=True)

def census(q):
    p=next(p for p in product(range(q),repeat=3)
           if all((t**3+p[2]*t*t+p[1]*t+p[0])%q for t in range(q)))
    n=q**3;coords=[(a%q,(a//q)%q,a//(q*q)) for a in range(n)]
    def enc(v):return (v[0]%q)+q*(v[1]%q)+q*q*(v[2]%q)
    def add(a,b):return enc(tuple(coords[a][i]+coords[b][i] for i in range(3)))
    def neg(a):return enc(tuple(-x for x in coords[a]))
    def mul0(a,b):
        c=[0]*5
        for i,j in product(range(3),repeat=2):c[i+j]+=coords[a][i]*coords[b][j]
        for k in (4,3):
            for i in range(3):c[k-3+i]-=c[k]*p[i]
        return enc(c)
    mul=[[mul0(a,b) for b in range(n)] for a in range(n)]
    plus=[[add(a,b) for b in range(n)] for a in range(n)]
    minus=[neg(a) for a in range(n)]
    def power(a,k):
        b=1
        while k:
            if k&1:b=mul[b][a]
            k//=2
            if k:a=mul[a][a]
        return b
    frob=[power(a,q) for a in range(n)]
    trip=[(a,frob[a],frob[frob[a]]) for a in range(n)]
    def sm(vals):
        v=0
        for a in vals:v=plus[v][a]
        return v
    tracezero=[a for a in range(1,n) if sm(trip[a])==0]
    u=tracezero[0];v=next(v for v in tracezero if v not in {mul[u][i] for i in range(q)})
    dirs=[(1,0)]+[(i,1) for i in range(q)]
    ls=[trip[plus[mul[u][a]][mul[v][b]]] for a,b in dirs]
    def mat(l,k):
        x,y,z=l;r,s,t=k
        return [[0,plus[z][t],plus[y][minus[s]]],
                [plus[z][minus[t]],0,plus[x][r]],
                [plus[y][s],plus[x][minus[r]],0]]
    def det0(l,k):
        x,y,z=l;r,s,t=k
        return sm((mul[mul[x][y]][z],mul[mul[x][s]][t],
                   mul[mul[y][r]][t],mul[mul[z][r]][s]))==0
    def right(A):return all(sm(row)==0 for row in A)
    def left(A):return all(sm(row)==0 for row in zip(*A))
    counts=[0,0,0];tested=0
    for a,b in product(range(n),repeat=2):
        tested+=1
        if not det0(ls[0],trip[a]):continue
        ks=[trip[plus[mul[a][i]][mul[b][j]]] for i,j in dirs]
        if not all(det0(l,k) for l,k in zip(ls,ks)):continue
        hs=[mat(l,k) for l,k in zip(ls,ks)]
        rc=sum(map(right,hs));lc=sum(map(left,hs))
        if rc==q+1:
            assert lc==0;counts[0]+=1
        elif lc==q+1:
            assert rc==0;counts[1]+=1
        else:
            assert rc==lc==1 and next(i for i,A in enumerate(hs) if right(A))!=next(i for i,A in enumerate(hs) if left(A))
            assert mul[a][v]==mul[b][u]
            counts[2]+=1
    assert counts[:2]==[q*q,q*q]
    print(f'PASS: q={q}, {tested} linear skew pencils, singular classes right/left/linear-linear {counts}',flush=True)

def bounds(q):
    squares={x*x%q for x in range(1,q)}
    for b,c in product(range(q),repeat=2):
        assert sum((u*u+b*u+c)%q in squares for u in range(q))>=(q-3)//2
    nonzero=[v for v in product(range(q),repeat=2) if v!=(0,0)]
    total=sum(sum(z[0]!=x[0] for z in nonzero) for x in nonzero)
    assert total==(q*q-q)*(q*q-2)
    print(f'PASS: q={q}, quadratic-character lower bound and dual capacity incidence',flush=True)

if __name__=='__main__':
    for q in (5,7):census(q)
    for q in (5,7,11,13,17):bounds(q)
