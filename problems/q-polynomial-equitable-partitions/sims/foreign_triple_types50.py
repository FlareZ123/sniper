"""Independent exact relaxation of the foreign-triple residue-boundary gate."""
from itertools import product


def main():
    states = [(abc, d, cl, dl) for abc, d, cl, dl in
              product('XWN', 'ABN', (False, True), (False, True))
              if (abc == 'X' and cl) or (d == 'A' and dl)]
    examined = survivors = 0
    for s in product(states, repeat=3):
        examined += 1
        valid = True
        for i in range(3):
            j, k = [z for z in range(3) if z != i]
            # Both singleton boundaries BB => C absent in this pair slab.
            if s[i][2] and s[j][0] != 'W' and s[k][0] != 'W':
                valid = False
            # D5 present in pair slab: compare one free prime to the
            # other singleton coatom. B,C merge at W, or coatom is BB.
            if s[i][3]:
                for r, t in ((j, k), (k, j)):
                    if (s[r][0] == 'W' or s[t][0] != 'W') and s[r][1] != 'B':
                        valid = False
        if not valid:
            continue
        survivors += 1
        assert sorted(x[0] for x in s) == ['W', 'X', 'X']
        assert all(x[1] == ('A' if x[0] == 'W' else 'B') for x in s)
    assert survivors > 0  # necessary relaxation, not graph realizability
    print(f'local states={len(states)}; triples={examined}; surviving={survivors}')
    print('Every surviving foreign triple has exactly one W and two X primes.')


if __name__ == '__main__':
    main()
