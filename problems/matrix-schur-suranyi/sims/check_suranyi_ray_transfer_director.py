"""Exact rational diagnostics for ray transfer; standard library only."""
from fractions import Fraction as F
from itertools import product
from random import Random
from math import prod

def mul(A,B):
    n=len(A)
    return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(n)) for j in range(n)) for i in range(n))
def eye(n): return tuple(tuple(int(i==j) for j in range(n)) for i in range(n))
def tr(A): return sum(A[i][i] for i in range(len(A)))
def scale(a,A): return tuple(tuple(a*x for x in row) for row in A)
def power(A,k):
    B=eye(len(A))
    for _ in range(k): B=mul(B,A)
    return B
def gram(A): return mul(A,tuple(zip(*A)))
def scalar(z):
    m=len(z)
    return (m-1)*sum(x**m for x in z)-sum(z)*sum(x**(m-1) for x in z)+m*prod(z)
def deficit(X):
    m=len(X); P=[power(A,m-1) for A in X]; W=eye(len(X[0]))
    for A in X: W=mul(W,A)
    return (m-1)*sum(tr(mul(A,B)) for A,B in zip(X,P))-sum(tr(mul(A,B)) for A in X for B in P)+m*tr(W)
def projection(t):
    a,b=1-t*t,2*t; n=a*a+b*b
    return ((a*a/n,a*b/n),(a*b/n,b*b/n))

def main():
    rng=Random(20261204); transfer=balanced=0
    for k in range(2,5):
        for _ in range(50):
            rays=[projection(F(rng.randint(-6,6),rng.randint(1,5))) for _ in range(k)]
            tags=[]; z=[]
            for i in range(k):
                n=rng.randint(1,4); a=[F(rng.randint(1,5),rng.randint(1,5)) for _ in range(n-1)]; a.append(1/prod(a)); tags += [i]*n; z+=a
            perm=list(range(len(tags))); rng.shuffle(perm); tags=[tags[i] for i in perm]; z=[z[i] for i in perm]
            D=[rays[i] for i in tags]; X=[scale(a,B) for a,B in zip(z,D)]
            assert deficit(X)>=scalar(z)+deficit(D)>=0
            transfer+=1
    for n in range(2,5):
        for _ in range(60):
            A,B=[gram(tuple(tuple(rng.randint(-3,3) for _ in range(2)) for _ in range(2))) for __ in range(2)]
            a=[rng.randint(1,4) for _ in range(n)]; b=[rng.randint(1,4) for _ in range(n)]
            X=[scale(c,A) for c in a]+[scale(c,B) for c in b]; rng.shuffle(X)
            assert deficit(X)>=0
            balanced+=1
    for N in (13,20,50):
        h=(N*N-N)//2; S=((1,N,h),(0,1,N),(0,0,1)); R=((1,-N,N*N-h),(0,1,-N),(0,0,1)); D=((1,0,0),(0,2,0),(0,0,3)); A=gram(S); B=mul(mul(tuple(zip(*R)),D),R); T=mul(A,B)
        assert mul(S,R)==eye(3) and T==((1,N,-N),(0,2,N),(0,0,3))
        assert tr(power(T,3))==36
        assert tr(mul(mul(mul(power(A,2),power(B,2)),A),B))==36+12*N*N-N**3<0
    print(f'PASS {transfer} matched-geomean rank-one transfer cases, {balanced} independently scaled balanced 2x2 cases, 3 exact negative trace words')
if __name__=='__main__':main()
