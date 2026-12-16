"""Replay the ternary simplex support optimum with the shared bitset engine."""
from itertools import product
from time import monotonic
from exact_cover_bitset import ExactCover


def main():
    T = {(a,b,(a+b)%3,(a+2*b)%3) for a,b in product(range(3), repeat=2)}
    U = [p for p in product(range(3), repeat=4) if p not in T]
    ids = {x:i for i,x in enumerate(U)}
    sides = [(0,), (1,), (2,), (0,1), (0,2), (1,2)]
    tests = list(product(range(4), repeat=4))
    signatures = [sum(1 << j for j,t in enumerate(tests)
                      if all(a == b or b == 3 for a,b in zip(p,t))) for p in U]
    desc, masks = [], []
    for box in product(range(6), repeat=4):
        pts = list(product(*(sides[a] for a in box)))
        if all(p in ids for p in pts):
            desc.append(box)
            masks.append(sum(1 << ids[p] for p in pts))
    assert len(U) == 72 and len(masks) == 675
    solver = ExactCover(len(U), masks, signatures)
    assert all(s.bit_count() == 16 for s in solver.box_signatures)
    start = monotonic()
    for k in range(9,15):
        answer = solver.solve(k)
        print(k, 'nodes', solver.nodes, 'memo', len(solver.fail),
              'seconds', round(monotonic()-start,3), 'found', answer is not None, flush=True)
        assert (answer is not None) == (k == 14)
        if answer is not None:
            assert len(answer) == 14
            seen = 0
            for i in answer:
                assert not seen & masks[i]
                seen |= masks[i]
            assert seen == (1 << len(U)) - 1
            print('partition:', [''.join(map(str,desc[i])) for i in answer])
    print('Exact p(U)=14; bitset search and witness replay PASS.')


if __name__ == '__main__':
    main()
