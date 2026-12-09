#!/usr/bin/env python3
"""Literal weighted half-cones over prime fields, F9, F27.
All arithmetic exact; standard library only. Geometry proof is separate.
"""
from itertools import product, combinations


def tables(p, mod):
    """Monic modulus X^len(mod)+sum mod[i]*X^i, coefficients low first."""
    h = len(mod)
    q = p**h
    digits = [[(n//p**i) % p for i in range(h)] for n in range(q)]
    def pack(v):
        return sum((x % p)*p**i for i, x in enumerate(v))
    A = [[pack([x+y for x, y in zip(a,b)]) for b in digits] for a in digits]
    M = [[0]*q for _ in range(q)]
    for i, a in enumerate(digits):
        for j, b in enumerate(digits):
            c = [0]*(2*h-1)
            for k, x in enumerate(a):
                for l, y in enumerate(b):
                    c[k+l] += x*y
            for k in range(2*h-2,h-1,-1):
                for l, x in enumerate(mod):
                    c[k-h+l] -= c[k]*x
            M[i][j] = pack(c[:h])
    assert all(any(M[i][j]==1 for j in range(1,q)) for i in range(1,q))
    return q,A,M


def check(p, mod):
    q,A,M = tables(p,mod)
    h=(q-1)//2; m=h+1
    S={M[x][x] for x in range(1,q)}
    assert len(S)==h
    rays=[(1,t,M[t][t]) for t in range(q)]+[(0,0,1)]
    f={(0,0,0):m}
    for v in rays:
        for s in S:
            x=tuple(M[s][u] for u in v)
            assert x not in f
            f[x]=1
    assert sum(f.values())==m*q and len(f)==1+(q+1)*h
    assert sum(w*(w-1) for w in f.values())==m*(m-1)
    normals=[(1,a,b) for a,b in product(range(q),repeat=2)]
    normals += [(0,1,a) for a in range(q)]+[(0,0,1)]
    def dot(u,v):
        return A[A[M[u[0]][v[0]]][M[u[1]][v[1]]]][M[u[2]][v[2]]]
    for n in normals:
        counts=[0]*q
        for x,w in f.items():
            counts[dot(n,x)]+=w
        assert len({z%q for z in counts})==1,(q,n,counts)
        b=sum(dot(n,v)==0 for v in rays)
        assert counts[0]==m+h*b
        if b==0: assert all(z==m for z in counts[1:])
        elif b==1: assert set(counts[1:])=={0,q}
        else: assert b==2 and all(z==h for z in counts[1:])
    powers=[[1]*(q-1) for _ in range(q)]
    for x in range(q):
        for d in range(1,q-1): powers[x][d]=M[powers[x][d-1]][x]
    mon=0
    for a in range(q-1):
        for b in range(q-1-a):
            for c in range(q-1-a-b):
                total=0
                for (x,y,z),w in f.items():
                    val=M[M[powers[x][a]][powers[y][b]]][powers[z][c]]
                    total=A[total][M[w%p][val]]
                assert total==0,(q,a,b,c,total)
                mon+=1
    # Every full support line contains two distinct points, so these pair
    # tests are exhaustive (repeated tests of one line are harmless).
    neg=[next(y for y in range(q) if A[x][y]==0) for x in range(q)]
    pairs=0
    for x,y in combinations(f,2):
        d=tuple(A[y[i]][neg[x[i]]] for i in range(3))
        assert any(tuple(A[x[i]][M[t][d[i]]] for i in range(3)) not in f
                   for t in range(q)),(q,x,y)
        pairs+=1
    print(f"q={q}: mass={m*q}, J={m*(m-1)}, normals={len(normals)}, "
          f"moments={mon}, support pairs={pairs} PASS",flush=True)


if __name__=='__main__':
    for p in (3,5,7,11,13,19,23,31): check(p,[0])
    check(3,[1,0])       # X^2+1
    check(3,[1,2,0])     # X^3-X+1
