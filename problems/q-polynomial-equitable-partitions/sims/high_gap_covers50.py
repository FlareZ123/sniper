"""Exact necessary mask gates for S=5, Z=2, J=1.
Names a=singleton Z, b=non-singleton Z, c,d,e=Y, f=foreign X.
The mixed-complement existence and residue/digit arguments are analytic.
This test checks the finite structural reduction, not graph realizability.
"""
from itertools import combinations

V, S, Z, J = 63, 31, 3, 1
MASKS = [m for m in range(1, V + 1) if m.bit_count() <= 3]
PAIRS = list(combinations(MASKS, 2))

def contained(a, b):
    return a & b == a

def private(cover):
    return [cover[i] & ~(cover[(i+1)%3] | cover[(i+2)%3])
            for i in range(3)]

def valid(F, G):
    for a, b in combinations(F, 2):
        I = V ^ (a | b)
        if not I or (I.bit_count() == 1 and not contained(I, J)):
            return False
        if I.bit_count() == 2:
            if not I & S:
                return False
            if (I & S).bit_count() == 1 and not I & Z:
                return False
    for cover in combinations(F, 3):
        if cover[0] | cover[1] | cover[2] != V:
            continue
        pp = private(cover)
        if any(not I & S for I in pp):
            return False
        shared = [I for I in pp if any(contained(I, M) for M in G)]
        if len(shared) == 3:
            return False
        for I in shared:
            if not I & Z:
                return False
            if (I & Z).bit_count() == 1 and not I & J and not I & ~S:
                return False
    return True

def seeds():
    result = []
    for cover in combinations(MASKS, 3):
        if cover[0] | cover[1] | cover[2] != V:
            continue
        if any(a | b == V for a, b in combinations(cover, 2)):
            continue
        pp = private(cover)
        if any(not I & S for I in pp):
            continue
        if any(I.bit_count() == 1 and not I & J for I in pp):
            continue
        for i, R in enumerate(cover):
            if pp[i] & Z or R & Z:
                continue
            j, k = (i+1)%3, (i+2)%3
            if pp[j] & Z and pp[k] & Z:
                result.append((R, *sorted((cover[j], cover[k]))))
    return result

def main():
    C = seeds()
    count, singleton_witness, isolation = 0, 0, 0
    for i, (R, A, B) in enumerate(C):
        for T, D, E in C[i:]:
            H = {A, B, D, E}
            F, G = H | {R}, H | {T}
            if any((u | v).bit_count() >= 5 for u, v in combinations(H, 2)):
                continue
            if not valid(F, G) or not valid(G, F):
                continue
            count += 1
            if not any(valid(X | {u,v}, Y) and valid(Y, X | {u,v})
                       for X,Y in ((F,G),(G,F)) for u,v in PAIRS if u|v == V^J):
                continue
            singleton_witness += 1
            assert R.bit_count() == T.bit_count() == 2
            assert R & ~28 == T & ~28 == 0 and R != T
            assert H == {1, 34 | (28 ^ R), 34 | (28 ^ T)}
            for X,Y in ((F,G),(G,F)):
                for M in MASKS:
                    if M & J and M != J:
                        isolation += 1
                        assert not (valid(X | {M}, Y) and valid(Y, X | {M}))
    assert (len(C), count, singleton_witness, isolation) == (70,6,3,90)
    print(f'cover seeds={len(C)}; two-sheet seeds={count}; '
          f'with singleton witness={singleton_witness}; isolation checks={isolation}')
    print('All surviving necessary seeds have the isolated-a form.')

if __name__ == '__main__':
    main()
