from itertools import product
from collections import Counter

N = 5
states = list(product(range(3), repeat=N))  # 0=absent, 1=codeword, 2=residual

def h(a, b):
    return int((b-a) % 3 == 1) - int((a-b) % 3 == 1)

def cap(p, t, mode):
    def P(i): return p[i % N]
    def T(i): return t[i % N]
    def c5(i):
        return (P(i) == 0 or T(i+2) == 2) and (T(i) == 0 or P(i+3) == 2)
    if mode == 0:
        if any((T(i) == 1 and P(i) != 0) or (T(i) == 2 and P(i) == 1) for i in range(N)):
            return -100
        def c4(i): return T(i) == 0 and (P(i) == 0 or P(i+2) == 2)
        return p.count(1) + t.count(1) + sum(c4(i) or c5(i) for i in range(N))
    else:
        if any(T(i) == 1 and P(i+1) != 2 for i in range(N)):
            return -100
        def c4(i): return T(i+1) == 2 and (P(i) == 0 or P(i+2) == 2)
        def r4(i): return P(i) != 1 or P(i+2) == 2
        return p.count(1) + t.count(1) + sum(c4(i) or (r4(i) and c5(i-1)) for i in range(N))

for mode in (0, 2):
    dist = Counter()
    for p in states:
        m = max(cap(p, t, mode) for t in states)
        assert 3*(m-5) == sum(h(p[i], p[(i+2) % N]) for i in range(N)), (mode, p, m)
        dist[m] += 1
    print(mode, dict(sorted(dist.items())))
    assert dict(dist) == {4:45, 5:153, 6:45}
