#!/usr/bin/env python3
"""Independent exact rank-seven lower witness (Agent 87).
Canonical GF(2) subspace DFS; no dependence on the author's enumerator.
"""
from fractions import Fraction
from functools import lru_cache

ROWS = '''01001110000011
01011010000110
01000110001110
11000110000000
00111001000001
00011011010111
00100101001001
00000111011111
00000000111111
10000111010001
10000000110001
10010011010100
11111000100001
11110000101100'''.splitlines()
N = 14
M = [list(map(int, row)) for row in ROWS]
assert len(M) == N and all(len(row) == N for row in M)

def rat_rank_det(a):
    a = [list(map(Fraction, row)) for row in a]
    nr, nc = len(a), len(a[0])
    r, det = 0, Fraction(1)
    for j in range(nc):
        i = next((i for i in range(r, nr) if a[i][j]), None)
        if i is None:
            continue
        if i != r:
            a[r], a[i] = a[i], a[r]
            det = -det
        p = a[r][j]
        det *= p
        a[r] = [v / p for v in a[r]]
        for i in range(r+1,nr):
            c = a[i][j]
            a[i] = [v-c*w for v,w in zip(a[i],a[r])]
        r += 1
        if r == nr:
            break
    return r, det if nr == nc == r else 0

I = (0,1,2,3,4,5,8)
assert rat_rank_det(M)[0] == 7
assert abs(rat_rank_det([[M[i][j] for j in I] for i in I])[1]) == 1
assert any(sum(row)>1 for row in M)

# Reduced bases sorted by descending pivot. Eliminate all old pivot bits
# from a new vector, then eliminate its new pivot from the old basis.
def rem(x, basis):
    for a in basis:
        if x & (1 << (a.bit_length()-1)):
            x ^= a
    return x

@lru_cache(maxsize=300000)
def extend(basis, x):
    x = rem(x,basis)
    if not x:
        return basis
    if len(basis) == 5:
        return None
    pivot = 1 << (x.bit_length()-1)
    return tuple(sorted((*(a^x if a & pivot else a for a in basis),x),reverse=True))

def span_basis(cols):
    ans = ()
    for x in cols:
        x = rem(x,ans)
        if x:
            p = 1 << (x.bit_length()-1)
            ans = tuple(sorted((*(a^x if a&p else a for a in ans),x),reverse=True))
    return ans

def subs(c):
    s=c
    while True:
        yield s
        if not s: break
        s=(s-1)&c

def direction(matrix,label):
    cols=tuple(sum(matrix[i][j]<<i for i in range(N)) for j in range(N))
    W=span_basis(cols)
    assert len(W)==7
    # Every ambient space of dimension <=8 containing W, exactly once.
    # Over F2 each nonzero quotient vector is its own line.
    quot=sorted({rem(v,W) for v in range(1<<N)})
    assert len(quot)==128
    states=0; raw_choices=0; reductions=0
    for v in quot:
        H=span_basis((*W,v))
        assert len(H) in (7,8)
        options=[(c,tuple(x for x in subs(c) if rem(x,H)==0)) for c in cols]
        assert all(0 in opt and c in opt for c,opt in options)
        options.sort(key=lambda t:(len(t[1]),-t[0].bit_count(),t[0]))
        raw_choices+=sum(len(o) for c,o in options)
        @lru_cache(None)
        def dfs(i,A,B):
            nonlocal states,reductions
            states+=1
            if i==N:
                return True
            c,opt=options[i]
            for x in opt:
                a=extend(A,x)
                if a is None:continue
                b=extend(B,c^x)
                if b is None:continue
                # Globally interchangeable colours; canonicalize state.
                if a>b:a,b=b,a
                if dfs(i+1,a,b):return True
            return False
        assert not dfs(0,(),()),(label,v,'cap-five partition found')
        reductions+=dfs.cache_info().hits
        dfs.cache_clear()
    print(label,'ambient spaces',len(quot),'option count',raw_choices,'states',states,'cache hits',reductions,flush=True)

direction(M,'columns')
direction(list(map(list,zip(*M))),'rows')
print('PASS rank-seven lower witness: exact real rank 7, no binary rank-cap-five partition mod 2')
