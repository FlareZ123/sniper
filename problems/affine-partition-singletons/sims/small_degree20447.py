from itertools import product
# Affine input normalization: eliminate x^(d-1), normalize the leading
# coefficient modulo dth powers. No output scaling is used.
expected = [136, 102, 85, 51, 51]
for d, target in enumerate(expected, 1):
    remaining = set(range(1,17))
    reps = []
    while remaining:
        a = min(remaining)
        reps.append(a)
        remaining -= {a * pow(x,d,17) % 17 for x in range(1,17)}
    m = 999
    for a in reps:
        for v in product(range(17), repeat=d-1):
            p = v + (0,a)
            m = min(m, sum(sum(c*pow(x,k,17) for k,c in enumerate(p))%17 for x in range(17)))
    assert m == target, (d,m,target)
    print(d,reps,m)
