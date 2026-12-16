"""Exact finite diagnostics; not a substitute for the analytic proof."""
for z in [1, 2, 3, 7]:
    t = [0]
    for n in range(256):
        t.append(t[-1] + z**n.bit_count())
    assert all(t[a+b] >= t[a] + z*t[b] for a in range(129) for b in range(a+1))
for d in range(2, 5):
    D = 1 << d
    m = D//2 - 1
    for z in [1, 2, 3, 7]:
        best = 0
        for mask in range(1 << D):
            if mask.bit_count() != m:
                continue
            if any(mask >> a & 1 and any(not(mask >> (a ^ (1 << i)) & 1)
                       for i in range(d) if a >> i & 1) for a in range(D)):
                continue
            if any(mask >> a & 1 and mask >> (D-1-a) & 1 for a in range(D)):
                continue
            best = max(best, sum(z**a.bit_count() for a in range(D) if mask >> a & 1))
        assert best == (1+z)**(d-1)-z**(d-1)
print("PASS: 33540 digital inequalities, 12 exhaustive punctured-downset optima")
