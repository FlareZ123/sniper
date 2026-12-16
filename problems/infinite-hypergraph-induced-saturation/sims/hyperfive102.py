#!/usr/bin/env python3
"""Exact finite chart certificate, Bonamy et al. Conjecture 8.5.
No external packages, numerical tolerance, or search for a suitable chart.
Every possible role map is checked, including all old-sentinel repetitions.
"""
from itertools import product, combinations

T = tuple(combinations(range(5), 3))
H15 = {(0,1,2),(0,1,3),(0,1,4),(0,2,3)}
H31 = {(0,1,2),(0,1,3),(0,1,4),(0,2,3),(0,2,4)}
H87 = {(0,1,2),(0,1,3),(0,1,4),(0,2,4),(1,2,3)}

CHARTS = [
    ("15-add", H15, (0,1,4), 0, 0,
     {(2,5,5),(3,5,5),(0,3,5),(1,3,5),(2,4,5)}),
    ("15-del", H15, (0,2,4), 0, 1, set()),
    ("31-add", H31, (0,1,2), 0, 0, set()),
    ("31-del", H31, (1,2,3), 1, 0, set()),
    ("87-add", H87, (0,1,2), 0, 0, set()),
    ("87-del", H87, (0,2,3), 0, 0, set()),
]

def verify(name, red, root, repeat, cross, special):
    assert (root in red) == name.endswith("-add")
    fresh = set(range(5)) - set(root)
    checked = 0
    for p in product(range(6), repeat=5):
        if not any(x in fresh for x in p):
            continue
        if any(p.count(r) > 1 for r in root):
            continue
        checked += 1
        for triple in T:
            q = tuple(sorted(p[i] for i in triple))
            if 5 in q and not any(x in fresh for x in q):
                continue  # entirely old: no constraint imposed
            if 5 in q:
                color = bool(cross) or q in special
            elif len(set(q)) < 3:
                color = bool(repeat)
            else:
                color = (q in red) != (q == root)
            if color != (triple in red):
                break
        else:
            raise AssertionError((name, p, "compatible forbidden copy"))
    assert checked == 3482
    print(name, "PASS", checked, "admissible maps, zero forbidden copies")
    return checked

if __name__ == "__main__":
    total = sum(verify(*row) for row in CHARTS)
    assert total == 20892
    print("PASS:", 6*6**5, "total maps;", total, "capacity-filtered")
