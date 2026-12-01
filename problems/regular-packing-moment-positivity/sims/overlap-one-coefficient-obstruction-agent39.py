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

# Independent truncated polynomial insertion, and exact negative LDL witnesses.
from fractions import Fraction as F

def coefficients(N,Q):
    # (c)_s/s!, truncated at degree Q
    polys=[[F(1)]+[F(0)]*Q]
    for s in range(1,N+2):
        prev=polys[-1]
        polys.append([((s-1)*prev[r]+(prev[r-1] if r else 0))/s
                      for r in range(Q+1)])
    row=[polys[0][:]]
    out=[row[0][:]]
    for j in range(1,N+1):
        v=[[F(0)]*(Q+1) for _ in range(j+1)]
        for h,x0 in enumerate(row):
            x=[(2*j-h)*x0[r]+(j*x0[r-1] if r else 0) for r in range(Q+1)]
            for k in range(h+2):
                b=polys[h+1-k]
                for r in range(Q+1):
                    v[k][r]+=(k+1)*sum(x[t]*b[r-t] for t in range(r+1))
        row=v
        out.append([sum(x[r] for x in row) for r in range(Q+1)])
    assert all(x.denominator==1 for v in out for x in v)
    return [[int(v[q]) for v in out] for q in range(Q+1)]

def first_nonpositive(seq,k,shift):
    L=[]; D=[]
    for i in range(k):
        row=[]
        for j in range(i):
            row.append((F(seq[i+j+shift])-sum(
                row[t]*L[j][t]*D[t] for t in range(j)))/D[j])
        d=F(seq[2*i+shift])-sum(row[t]**2*D[t] for t in range(i))
        if d<=0:
            return i+1,d
        L.append(row+[F(1)])
        D.append(d)

cs=coefficients(24,5)
assert cs[1][:8]==C
for q,expected in [(1,4),(2,5),(3,6),(4,6),(5,7)]:
    s=2*q-1
    k,pivot=first_nonpositive(cs[q],expected,s)
    assert k==expected and pivot<0
    print("q, shift, first negative leading size:",q,s,k)
