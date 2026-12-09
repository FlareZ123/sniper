"""Exact diagnostics for Agent9's two-neighbor and dimer identities."""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
import random

def covers(A, p, active=None):
    """Enumerate (weight, noneligible vertices, dimer pairs) of star covers."""
    n=len(p)
    if active is None: active=(1<<n)-1
    @lru_cache(None)
    def rec(mask):
        if not mask: return [(F(1), frozenset(), ())]
        v=(mask&-mask).bit_length()-1
        verts=[i for i in range(n) if (mask>>i)&1]
        out=[]
        def emit(weight, comp, bad=(), dim=()):
            if not weight: return
            rest=mask
            for i in comp: rest ^= 1<<i
            for w,B,D in rec(rest):
                out.append((weight*w, B|frozenset(bad), dim+D))
        emit(p[v],[v],[v])
        for j in verts:
            if j!=v: emit(A[v][j],[v,j],dim=((v,j),))
        for c in verts:
            ns=[j for j in verts if j!=c and A[c][j]]
            for d in range(2,len(ns)+1):
                for L in combinations(ns,d):
                    if v!=c and v not in L: continue
                    w=F(1)
                    for j in L: w*=A[c][j]
                    emit(w,[c,*L],L)
        return out
    return rec(active)
def W(A,p,active=None): return sum(w for w,_,_ in covers(A,p,active))
def private(A): return [1-sum(row) for row in A]
def matrix(n,E):
    A=[[F(0) for _ in range(n)] for _ in range(n)]
    for i,j,x in E: A[i][j]=A[j][i]=F(x)
    return A
def replace_edge(A,i,j,z):
    B=[row[:] for row in A]; B[i][j]=B[j][i]=z; return B
def prod(seq):
    a=F(1)
    for x in seq:a*=x
    return a
def check(A):
    n=len(A); p=private(A); mask=(1<<n)-1; w=W(A,p)
    assert w>=prod(1-A[i][j]+A[i][j]**2 for i,j in combinations(range(n),2))
    for i in range(n):
        assert w>=W(A,p,mask^(1<<i))
    for i,j in combinations(range(n),2):
        x=A[i][j]; h=x/2 if x else F(0)
        if not h: continue
        rmask=mask^(1<<i)^(1<<j)
        residual=covers(A,p,rmask)
        deriv=sum(wv*(2*x-1+sum(A[i][k]+A[j][k] for k in B)) for wv,B,D in residual)
        B=replace_edge(A,i,j,x-h); C=replace_edge(A,i,j,x+h)
        # Evaluation as polynomial, so a negative private mass is permitted.
        assert W(C,private(C))-W(B,private(B))==2*h*deriv
        assert W(C,private(C))+W(B,private(B))-2*w==2*h*h*W(A,p,rmask)
def extension(A,a,b,z,t):
    n=len(A); B=[row+[F(0)] for row in A]+[[F(0)]*(n+1)]
    B[a][n]=B[n][a]=z
    B[b][n]=B[n][b]=t
    assert min(private(B))>=0
    assert 3*W(B,private(B))>=2*W(A,private(A))
    return W(B,private(B)),W(A,private(A))
def main():
    rng=random.Random(9217)
    A=matrix(3,[(0,1,F(1,2)),(1,2,F(1,2))])
    assert extension(A,0,2,F(1,2),F(1,2))==(F(1,2),F(3,4))
    count=0; ex=0
    for n in range(2,7):
        for _ in range(18):
            E=[(i,j,rng.randrange(5)) for i,j in combinations(range(n),2)]
            A=matrix(n,E); den=max(1,max(map(sum,A))+rng.randrange(4))
            A=[[x/den for x in row] for row in A]
            check(A); count+=1
            p=private(A)
            for a,b in combinations(range(n),2):
                z=min(p[a],F(rng.randrange(9),8)); t=min(p[b],1-z,F(rng.randrange(9),8))
                extension(A,a,b,z,t); ex+=1
    print("PASS:",count,"weighted graphs, derivative/convexity/product/insertion checks;",ex,"two-neighbor extensions; sharp C4.")
if __name__=="__main__":main()
