"""Exact diagnostics for the odd-thickness local sphere exchange limit."""
from collections import defaultdict
from fractions import Fraction as F

def weights(h):
    return [F(1)] + [-F(2, 4*j*j-1) for j in range(1, h+1)]

def pair_atoms(h):
    w = weights(h)
    d = defaultdict(F)
    for i in range(h+1):
        for j in range(i+1, h+1):
            d[i*i+j*j] -= w[i]*w[j]*(j*j-i*i)**2
    return d

def step_atoms(h, c):
    d = pair_atoms(h)
    w = weights(h)
    out = defaultdict(F)
    for s, a in d.items():
        for j, b in enumerate(w):
            out[s+c*j*j] += a*b
    return out

def step(h, c, s):
    return sum(a for x, a in step_atoms(h, c).items() if x < s)

def main():
    count = 0
    for h in range(2, 36):
        c = F(1, h*h)
        s = h*h+1+c/2
        d = pair_atoms(h)
        expected = sum(a for x, a in d.items() if x < h*h+1)/F(2*h+1) + d[h*h+1]
        assert step(h, c, s) == expected < -F(h*h, 48)
        count += 1
    grid = 0
    for q in range(1, 41):
        for p in range(1, 4*q+1):
            c = F(p, q)
            atoms = step_atoms(2, c)
            knots = sorted(set(atoms) | {F(0), max(atoms)+1})
            negative = False
            for a, b in zip(knots, knots[1:]):
                s = (a+b)/2
                g = sum(v for x, v in atoms.items() if x < s)
                y = s-5
                predicted = 0 < y < c and y+1 > 4*c
                assert (g < 0) == predicted
                if predicted:
                    assert g == -F(6,25)
                    negative = True
                grid += 1
            assert negative == (c < F(1,3))
    print(f'PASS: {count} odd-thickness sign checks; {grid} exact N=5 step intervals')

if __name__ == '__main__':
    main()
