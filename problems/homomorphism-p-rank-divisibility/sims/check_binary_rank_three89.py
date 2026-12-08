#!/usr/bin/env python3
"""Literal central-product multiplication and elementary-subgroup census."""
from itertools import product
from math import prod

E = list(product(range(8), range(2), range(2), range(2)))
idx = {x:i for i,x in enumerate(E)}

def mul(x,y):
    a,s,b,t=x; c,u,d,v=y
    B=(b+(-1)**t*d)%4
    A=(a+(-1)**s*c+4*(B//2))%8
    return A,s^u,B%2,t^v

T=[[idx[mul(x,y)] for y in E] for x in E]
n=len(E)
assert n==64 and all(T[0][i]==T[i][0]==i for i in range(n))
assert all(len(set(row))==n for row in T)
assert all(T[T[i][j]][k]==T[i][T[j][k]] for i,j,k in product(range(n),repeat=3))
I=[i for i in range(n) if T[i][i]==0]
assert len(I)==32
pairs=sum(T[i][j]==T[j][i] for i,j in product(I,repeat=2))
assert pairs==472
levels=[{frozenset([0])}]
while levels[-1]:
    nxt=set()
    for S in levels[-1]:
        for x in I:
            if x not in S and all(T[x][y]==T[y][x] for y in S):
                nxt.add(S|frozenset(T[x][y] for y in S))
    if not nxt: break
    levels.append(nxt)
N=[len(level) for level in levels]
assert N==[1,31,63,12]
for d in range(1,21):
    m=2**d
    h=sum(N[j]*prod(m-2**i for i in range(j)) for j in range(len(N)))
    assert h==m*(12*m*m-21*m+10)
    if d>=2: assert (h&-h)==2**(d+1)
print('associativity',n**3,'checks; involutions incl. identity',len(I),
      'commuting ordered pairs',pairs,'elementary census',N,'20 source ranks PASS')
