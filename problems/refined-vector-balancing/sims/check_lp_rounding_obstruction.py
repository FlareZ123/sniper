from fractions import Fraction as Q
from math import sqrt

# d unit vectors w_1,...,w_d in R^d: e_1 and small rational tilts
# toward each of e_2,...,e_d. v_0 is the negative normalized sum.
t = Q(1, 10)
c = (1 - t*t) / (1 + t*t)
s = 2*t / (1 + t*t)

for d in (3, 4):
    vectors = [(Q(1),) + (Q(0),)*(d-1)]
    for j in range(1, d):
        v = [Q(0)]*d
        v[0], v[j] = c, s
        vectors.append(tuple(v))
    S = tuple(sum(v[k] for v in vectors) for k in range(d))
    L2 = sum(z*z for z in S)
    free_mass = Q(d, 1) / L2
    assert free_mass < 1

    # The null vector (1,1/L,...,1/L) has one boundary coordinate
    # and d free coordinates; its free squared mass is d/L^2.
    eps = (-1,) + (1,)*(d-1)
    A = tuple(sum(eps[i]*vectors[i][k] for i in range(d)) for k in range(d))
    A2 = sum(z*z for z in A)
    cross = sum(x*y for x, y in zip(A, S))
    signed_norm_sq = A2 + 1 - 2*cross/sqrt(float(L2))
    target = d - 1
    gap = A2 + 1 - target
    assert cross > 0 and gap > 0
    # Exact rational check that 2*cross/sqrt(L2) > gap.
    assert 4*cross*cross > gap*gap*L2
    assert signed_norm_sq < target
    print(f"d={d}: L^2={L2}, free_mass={free_mass}")
    print(f"  exhibited signing norm^2={signed_norm_sq:.12f} < {target}")
