#!/usr/bin/env python3
"""Independent finite diagnostic for the analytic mixed-triangle boundary inequality."""
from itertools import combinations

def check(d):
    count = 0
    worst = -10**9
    for q in range(4):
        for boundary_tuple in combinations(range(d), q):
            boundary = set(boundary_tuple)
            allowed_v = [i for i in range(d) if i in boundary and (i+1)%d in boundary]
            for mask in range(1 << d):
                T = {i for i in range(d) if (mask >> i) & 1}
                p = sum((i+1)%d in T for i in T)
                J = sum((i in boundary) + ((i+2)%d in boundary)
                        for i in T if (i+1)%d in T)
                C = 2*p-J
                h = sum(i in boundary and (i+2)%d in boundary
                        for i in T if (i+1)%d in T)
                possible_v = [i for i in allowed_v if i not in T]
                for vm in range(1 << len(possible_v)):
                    v = vm.bit_count()
                    assert h + v <= q
                    assert J <= p + h
                    assert p >= 2*len(T)-d
                    deficit = 10-3*d+2*len(T)+v-C
                    assert deficit <= q
                    worst = max(worst, deficit-q)
                    count += 1
    return count, worst

if __name__ == "__main__":
    total = 0
    for d in range(5, 11):
        n,w = check(d)
        total += n
        print(d, n, w)
    print("total", total)
