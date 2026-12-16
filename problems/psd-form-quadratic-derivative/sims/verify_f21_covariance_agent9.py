"""Exact Gaussian-integer 3x3 covariance Fourier blocks for F21."""
from itertools import combinations_with_replacement, permutations

def mul(x,y):
    a,b=x; c,d=y
    return (a*c-b*d,a*d+b*c)

def add(x,y):
    return (x[0]+y[0],x[1]+y[1])

def det(M):
    out=(0,0)
    for p in permutations(range(3)):
        sign=(-1)**sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))
        term=(sign,0)
        for i in range(3): term=mul(term,M[i][p[i]])
        out=add(out,term)
    return out

weights=(1,2,4,6,5,3)
z=((1,2),(3,5),(7,11))
x=z+tuple((a,-b) for a,b in z)
blocks=[]
for a in range(7):
    pairs=[(i,j) for i,j in combinations_with_replacement(range(6),2) if (weights[i]+weights[j])%7==a]
    assert len(pairs)==3
    def shift(i,k): return ((i%3+k)%3)+3*(i//3)
    M=[[mul(x[shift(i,k)],x[shift(j,k)]) for k in range(3)] for i,j in pairs]
    blocks.append(det(M))
assert blocks==[(-4865729,0),(151932,24678),(-151932,-24678),(151932,-24678),(151932,24678),(151932,-24678),(-151932,24678)]
assert all(v!=(0,0) for v in blocks)
print('PASS: seven exact nonzero Fourier-block determinants:',blocks)
