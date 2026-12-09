"""Finite sanity checks for the GL(D,2) agreement reduction.
Run with Python 3; no dependencies. The symbolic manuscript is the proof.
Vectors are bit masks, with e0 the low bit, then vertex coordinates and padding.
"""
from random import Random
from itertools import combinations


def instance(n, edges):
    m = len(edges)
    deg = [0]*n
    for i,j in edges:
        deg[i] += 1; deg[j] += 1
    delta = max(deg)
    M = delta+1
    L = 1 << (2*(n*M+m)).bit_length()
    k = L.bit_length()-1
    D = n+1+k
    shift = n+1
    Z = [z << shift for z in range(L)]
    pairs = [(z,z) for z in Z[1:]] + [(z^1,z^1) for z in Z]
    for i in range(n):
        x = 1 << (i+1)
        pairs += [(x^z,x^z) for z in Z[:M]]
        pairs += [(x^z,x^z^1) for z in Z[M:2*M]]
    for i,j in edges:
        x = (1 << (i+1)) ^ (1 << (j+1))
        pairs.append((x,x^1))
    assert all(x and y for x,y in pairs)
    assert len({x for x,y in pairs}) == len(pairs)
    assert len({y for x,y in pairs}) == len(pairs)
    return D, 2*L-1+n*M, pairs


def apply(A,x):
    result=0
    while x:
        b=x & -x
        result ^= A[b.bit_length()-1]
        x ^= b
    return result


def score(A,pairs):
    return sum(apply(A,x)==y for x,y in pairs)


def cut(bits,edges):
    return sum(bits[i]!=bits[j] for i,j in edges)


def shear(D,bits):
    A=[1<<i for i in range(D)]
    for i,b in enumerate(bits): A[i+1] ^= b
    return A


def extract(A,n):
    if A[0]!=1 or any(A[i] != 1<<i for i in range(n+1,len(A))):
        return [0]*n
    return [int(A[i+1] == (1<<(i+1))^1) for i in range(n)]


def random_invertible(D,rng):
    A=[1<<i for i in range(D)]
    for _ in range(3*D):
        i,j=rng.sample(range(D),2)
        if rng.randrange(2): A[i],A[j]=A[j],A[i]
        else: A[i]^=A[j]
    return A


def main():
    rng=Random(21072026)
    graph_count=matrix_count=0
    for n in range(2,10):
        for trial in range(12):
            edges=[(i,j) for i,j in combinations(range(n),2) if rng.random()<0.4]
            if not edges: edges=[(0,1)]
            D,B,pairs=instance(n,edges)
            graph_count+=1
            for pattern in range(min(1<<n,32)):
                bits=[(pattern>>i)&1 for i in range(n)]
                A=shear(D,bits)
                assert all(apply(A,apply(A,1<<i))==1<<i for i in range(D))
                assert score(A,pairs)==B+cut(bits,edges)
                matrix_count+=1
            for trial2 in range(20):
                bits=[rng.randrange(2) for _ in range(n)]
                A=shear(D,bits)
                if trial2%4==0: A=random_invertible(D,rng)
                elif trial2%4==1: A[rng.randrange(1,n+1)]^=1<<rng.randrange(1,D)
                elif trial2%4==2: A[rng.randrange(n+1,D)]^=1
                else: A[0]^=1<<rng.randrange(1,D)
                bits2=extract(A,n)
                assert B+cut(bits2,edges)>=score(A,pairs)
                matrix_count+=1
    print(f"passed {graph_count} graphs, {matrix_count} matrix-score checks; seed 21072026")

if __name__ == '__main__': main()
