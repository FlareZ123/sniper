"""Independent deterministic positive certificates for odd generalized dihedral TF realization."""
from collections import Counter
from itertools import product

CASES = [
    ((3,), (3,3), 0x4b25800, 0x13ff2a7),
    ((3,), (7,), 0x8d180, 0x108cc3),
    ((3,), (9,), 0x4b25800, 0x61dfb33),
    ((3,), (11,), 0x1cb396000, 0x1dbbcfb6c),
    ((3,), (13,), 0x1cb0e58000, 0x4cca7e77fb),
    ((5,), (3,3), 0x12cd9ece5800, 0x1fe776c6bd5f),
    ((5,), (3,), 0x4b60, 0x1c78),
    ((3,3), (3,), 0x475cb20, 0x13c7fce),
]

def verify(P, Q, um, vm):
    mod = P + Q
    k = len(P)
    N = list(product(*(range(m) for m in mod)))
    n = len(N)
    assert um >> n == vm >> n == 0
    U = {x for i,x in enumerate(N) if (um >> i) & 1}
    V = {x for i,x in enumerate(N) if (vm >> i) & 1}
    assert all(any(x[:k]) for x in U)
    assert all(tuple(-a % m for a,m in zip(x[:k],P)) + x[k:] in U for x in U)
    assert all(x[:k] + tuple(-a % m for a,m in zip(x[k:],Q)) in V for x in V)
    adj = [[] for _ in range(4*n)]
    for i,j in product(range(2), repeat=2):
        S = U if i == j else V
        sign = -1 if i == j else 1
        for a,x in enumerate(N):
            for b,y in enumerate(N):
                if tuple((v+sign*u)%m for u,v,m in zip(x,y,mod)) in S:
                    row, col = i*n+a, (2+j)*n+b
                    adj[row].append(col)
                    adj[col].append(row)
    colors = [0]+[1]*(2*n-1)+[2]*(2*n)
    trace = [3]
    while True:
        signatures = [(colors[i],tuple(sorted(Counter(colors[j] for j in a).items()))) for i,a in enumerate(adj)]
        keys = {s:i for i,s in enumerate(sorted(set(signatures)))}
        colors = [keys[s] for s in signatures]
        trace.append(len(keys))
        if len(keys) == 4*n:
            break
        assert trace[-1] > trace[-2], (P,Q,trace)
    print(P,Q,trace)

if __name__ == '__main__':
    for args in CASES:
        verify(*args)
