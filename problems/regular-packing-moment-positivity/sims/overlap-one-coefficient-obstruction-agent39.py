"""Exact gap-coefficient replay, Agent 39. Python standard library only."""
from math import comb, factorial

def coefficient(n):
    return sum(comb(n+1,k+1)*factorial(k-1)*sum(
        factorial(n-l+1)*factorial(n-k+l+1) for l in range(k+1))
        for k in range(1,n+1))

C=[coefficient(n) for n in range(8)]
assert C==[0,4,88,2400,87672,4232448,263312640,20602183680]
v=[-19815974610,1588537608,-30270502,138263]
q=sum(v[i]*v[j]*C[1+i+j] for i in range(4) for j in range(4))
assert q<0
print("C_0..7:",C)
print("exact shifted quadratic form:",q)
