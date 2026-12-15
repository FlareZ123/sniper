#!/usr/bin/env python3
"""Finite regression for the discrete boundary-cover lemma.

For a finite connected square-cell polyomino, let s be the largest side of a
contained axis-parallel all-cell square. Exhaust all free polyominoes through
9 cells and check the conservative analogue area <= 2 (s+1) perimeter.
"""
DIRS = ((1, 0), (-1, 0), (0, 1), (0, -1))


def canonical(shape):
    variants = []
    for transform in range(8):
        pts = []
        for x, y in shape:
            if transform == 0: p = (x, y)
            elif transform == 1: p = (x, -y)
            elif transform == 2: p = (-x, y)
            elif transform == 3: p = (-x, -y)
            elif transform == 4: p = (y, x)
            elif transform == 5: p = (y, -x)
            elif transform == 6: p = (-y, x)
            else: p = (-y, -x)
            pts.append(p)
        mx, my = min(x for x, _ in pts), min(y for _, y in pts)
        variants.append(tuple(sorted((x-mx, y-my) for x, y in pts)))
    return min(variants)


def perimeter(shape):
    cells = set(shape)
    return sum((x+dx, y+dy) not in cells
               for x, y in cells for dx, dy in DIRS)


def largest_square(shape):
    cells = set(shape)
    best = 1
    for x, y in cells:
        side = 1
        while all((x+i, y+j) in cells
                  for i in range(side+1) for j in range(side+1)):
            side += 1
        best = max(best, side)
    return best


def generate(max_n=9):
    levels = {1: {((0, 0),)}}
    for n in range(2, max_n+1):
        nxt = set()
        for shape in levels[n-1]:
            cells = set(shape)
            for x, y in cells:
                for dx, dy in DIRS:
                    p = (x+dx, y+dy)
                    if p not in cells:
                        nxt.add(canonical(cells | {p}))
        levels[n] = nxt
    return levels


def main():
    levels = generate()
    checked, worst = 0, (0.0, None)
    for n, shapes in levels.items():
        for shape in shapes:
            p, s = perimeter(shape), largest_square(shape)
            ratio = n / ((s+1)*p)
            if ratio > worst[0]:
                worst = (ratio, (n, p, s, shape))
            assert n <= 2*(s+1)*p, (n, p, s, shape)
            checked += 1
    assert checked == 1818, checked
    print(f"PASS: {checked} free polyominoes through 9 cells; "
          f"worst area/(width*perimeter)={worst[0]:.6f}; witness={worst[1]}")


if __name__ == "__main__":
    main()
