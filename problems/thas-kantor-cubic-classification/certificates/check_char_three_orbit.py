#!/usr/bin/env python3
"""Exact normalized graph orbit over F3, no dependencies."""
from collections import deque
from itertools import product


def enc(v):
    return (v[0]%3)+3*(v[1]%3)+9*(v[2]%3)


def dec(a):
    return (a%3,(a//3)%3,a//9)


V=[dec(a) for a in range(27)]
ADD=[[enc(tuple(x+y for x,y in zip(u,v))) for v in V] for u in V]
NEG=[enc(tuple(-x for x in u)) for u in V]
SUB=[[ADD[a][NEG[b]] for b in range(27)] for a in range(27)]
DOT=[[sum(x*y for x,y in zip(u,v))%3 for v in V] for u in V]
IDENT=[[int(i==j) for j in range(3)] for i in range(3)]


def mv(A,v):
    return enc(tuple(sum(A[i][j]*v[j] for j in range(3)) for i in range(3)))


def congruence(A):
    P=[mv(A,v) for v in V]
    T=[mv(list(zip(*A)),v) for v in V]
    return lambda f: bytes(T[f[p]] for p in P)


def translation(h):
    P=ADD[h]
    return lambda f: bytes(SUB[f[p]][f[h]] for p in P)


def shear(i,j):
    A=[[0]*3 for _ in range(3)]
    A[i][j],A[j][i]=1,-1
    S=[mv(A,v) for v in V]
    return lambda f: bytes(ADD[a][b] for a,b in zip(f,S))


def canonical():
    # mu=2=mu^{-1}, and -mu=-mu^{-1}=1.
    return bytes(enc((x**3+x*y*y+y*z,y**3+x*x*y-x*z,z)) for x,y,z in V)


def main():
    generators=[]
    for i,j in product(range(3),repeat=2):
        if i!=j:
            A=[r[:] for r in IDENT]
            A[i][j]=1
            generators.append(congruence(A))
    A=[r[:] for r in IDENT]; A[0][0]=2
    generators.append(congruence(A))
    generators.extend(translation(h) for h in (1,3,9))
    generators.extend(shear(i,j) for i in range(3) for j in range(i+1,3))
    generators.append(lambda f: bytes(NEG[a] for a in f))
    init=canonical()
    seen={init}; todo=deque([init])
    pairs=[(u,w,SUB[u][w]) for u in range(27) for w in range(u)]
    while todo:
        f=todo.popleft()
        assert f[0]==0
        assert all(DOT[d][SUB[f[u]][f[w]]]!=0 for u,w,d in pairs)
        for g in generators:
            ff=g(f)
            if ff not in seen:
                seen.add(ff); todo.append(ff)
    expected=(3**3-1)*(3**2*(3-1))*3**3
    assert len(seen)==expected==12636
    print('Generators:',len(generators))
    print('Normalized orbit:',len(seen))
    print('All graph functions in orbit:',len(seen)*27)
    print('Every normalized orbit member pair-checked:',len(seen)*len(pairs))

if __name__=='__main__':
    main()
