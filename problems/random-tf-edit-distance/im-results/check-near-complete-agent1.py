from itertools import combinations


def check(n, masks):
    pairs = list(combinations(range(n), 2))
    cases = ordered = 0
    for mask in masks:
        N = [set() for _ in range(n)]
        for k, (i, j) in enumerate(pairs):
            if mask >> k & 1:
                N[i].add(j)
                N[j].add(i)
        m = n - 2
        E = mask.bit_count()
        delta = max(map(len, N))
        base = m * (m - 1) - 2 * E
        values = []
        for i in range(n):
            for j in range(n):
                if i == j:
                    continue
                U = set(range(n)) - {i, j}
                A, B = N[i] & U, N[j] & U
                C, D = U - A - B, U - B
                a, b, J = len(A), len(B), len(A & B)
                K = a + 2 * b - J
                X = sum(v != u and v not in N[u] for u in C for v in D)
                h = int(j in N[i])
                R = sum(not (u in C and v in D) for u in U for v in N[u] & U)
                correction = (a+b-J)*(1+b) + 2*(len(N[i])+len(N[j])-h) + R
                assert X == base - m*K + correction
                assert 0 <= correction <= 5*delta*delta + 6*delta
                if K == 0:
                    assert X == base + 2*h
                if not h and not (A & B) and all(not (N[w] & (A | B)) for w in A | B):
                    S = sum(len(N[w])-1 for w in A) + 2*sum(len(N[w])-1 for w in B)
                    assert X == base - m*K + 3*(a+b) + (a+b)*b + S
                values.append((K, X))
                ordered += 1
        if 5*delta*delta+6*delta < m:
            k_min = min(K for K, _ in values)
            x_max = max(X for _, X in values)
            assert all(K == k_min for K, X in values if X == x_max)
        cases += 1
    print(f'n={n}: {cases:,} graphs, {ordered:,} ordered root pairs; all identities pass', flush=True)


if __name__ == '__main__':
    for n in range(4, 7):
        check(n, range(1 << (n*(n-1)//2)))
    n = 30
    pairs = list(combinations(range(n), 2))
    matching = [pairs.index((i, i+1)) for i in range(0, n, 2)]
    check(n, [0, sum(1 << j for j in matching), 1 << matching[0]])
