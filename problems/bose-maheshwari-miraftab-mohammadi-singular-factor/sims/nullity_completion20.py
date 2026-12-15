"""Exact nullity-parameter algorithm for symmetric simple integer matrix completion.

Input B,A are n-by-n integer adjacency matrices.  Enumerate free principal
blocks and use an exact rational RREF with a recorded row transformation.  The
independent exhaustive regression compares ALL witnesses against literal integer
products for every B,A up through n=4.  No external packages required.
"""
from fractions import Fraction
from itertools import product, combinations


def adjacency(n, bits):
    X = [[0]*n for _ in range(n)]
    for (i,j), x in zip(combinations(range(n), 2), bits):
        X[i][j] = X[j][i] = x
    return tuple(map(tuple,X))


def matmul(B,C):
    n = len(B)
    return tuple(tuple(sum(B[i][w]*C[w][j] for w in range(n))
                       for j in range(n)) for i in range(n))


def rref(B):
    n = len(B)
    R = [[Fraction(x) for x in row] + [Fraction(i==j) for j in range(n)]
         for i,row in enumerate(B)]
    pivots = []
    for col in range(n):
        row = len(pivots)
        idx = next((i for i in range(row,n) if R[i][col]), None)
        if idx is None:
            continue
        R[row],R[idx] = R[idx],R[row]
        v = R[row][col]
        R[row] = [x/v for x in R[row]]
        for i in range(n):
            if i != row and R[i][col]:
                v = R[i][col]
                R[i] = [x-v*y for x,y in zip(R[i],R[row])]
        pivots.append(col)
    free = [i for i in range(n) if i not in pivots]
    return [row[:n] for row in R], [row[n:] for row in R], pivots, free


def completions(B,A):
    """All simple-graph C with ordinary B*C=A, enumerating 2^binom(nullity,2)."""
    n = len(B)
    R,P,pivots,free = rref(B)
    PA = matmul(P,A)
    if any(PA[i][j] for i in range(len(pivots),n) for j in range(n)):
        return []

    def solve(j, free_values):
        v = [Fraction(0)]*n
        for i,x in zip(free,free_values):
            v[i] = Fraction(x)
        for h,p in enumerate(pivots):
            v[p] = PA[h][j] - sum(R[h][i]*v[i] for i in free)
        return v

    def binary_col(col,j):
        return col[j] == 0 and all(x in (0,1) for x in col)

    ans=[]
    k=len(free)
    for bits in product((0,1), repeat=k*(k-1)//2):
        block=adjacency(k,bits)
        cols=[None]*n
        valid=True
        for l,j in enumerate(free):
            cols[j]=solve(j,[block[i][l] for i in range(k)])
            if not binary_col(cols[j],j):
                valid=False
                break
        if not valid:
            continue
        for j in pivots:
            cols[j]=solve(j,[cols[i][j] for i in free])
            if not binary_col(cols[j],j):
                valid=False
                break
        if not valid:
            continue
        if any(cols[i][j] != cols[j][i] for i in range(n) for j in range(n)):
            continue
        C=tuple(tuple(int(cols[j][i]) for j in range(n)) for i in range(n))
        # Redundant direct check; verifies implementation, not used to derive result.
        assert matmul(B,C)==A
        ans.append(C)
    assert len(set(ans))==len(ans)
    return ans


def regression():
    cases=witnesses=singular=0
    for n in range(5):
        graphs=[adjacency(n,bits) for bits in product((0,1),repeat=n*(n-1)//2)]
        gset=set(graphs)
        for B in graphs:
            exact={}
            for C in graphs:
                A=matmul(B,C)
                if A in gset:
                    exact.setdefault(A,set()).add(C)
            if rref(B)[3]:
                singular += len(graphs)
            for A in graphs:
                got=set(completions(B,A))
                expected=exact.get(A,set())
                assert got==expected,(n,B,A,got,expected)
                cases+=1
                witnesses+=len(got)
        print(f'n={n}: {len(graphs)**2} B,A pairs')
    print(f'PASS: {cases} pairs ({singular} singular-B), {witnesses} exact witnesses')

if __name__=='__main__':
    regression()
