"""Exact finite checks for Agent 11's rank-colour theorem.
No floating point and no random sampling; the analytic theorem has no
computational premise. Time gaps below use integer units for an arbitrary
positive maturation threshold.
"""
from collections import Counter
from fractions import Fraction
from itertools import permutations, product
from math import factorial

def check_bijection(K, L):
    alphabet = tuple(range(K))
    times = tuple(j + j // 3 for j in range(1, L + 1))
    d = 3
    seen = set()
    pgf_rank = Counter()
    pgf_mark = Counter()
    for initial in permutations(alphabet):
        for ranks in product(range(K), repeat=L):
            slots = list(initial)
            births = [-d] * K
            emitted = []
            W = 0
            for t, r in zip(times, ranks):
                c = slots.pop()
                birth = births.pop()
                W += t-birth >= d
                emitted.append(c)
                slots.insert(r, c)
                births.insert(r, t)
            final = tuple(slots)
            key = (tuple(emitted), final)
            assert key not in seen
            seen.add(key)
            # Reverse the actual finite map.
            inv = list(final)
            recovered = []
            for c in reversed(emitted):
                r = inv.index(c)
                recovered.append(r)
                inv.pop(r)
                inv.append(c)
            assert tuple(inv) == initial
            assert tuple(reversed(recovered)) == ranks
            # Independent per-colour age accounting, including terminal.
            last = [-d]*K
            expected = 0
            for t, c in zip(times, emitted):
                expected += t-last[c] >= d
                last[c] = t
            end = (times[-1] if times else 0)+1
            terminal = end-births[-1] >= d
            assert W == expected
            assert terminal == (end-last[final[-1]] >= d)
            pgf_rank[(W,terminal)] += 1
    assert len(seen) == factorial(K)*K**L
    # Compare against a separately enumerated independent colour string
    # with a uniform final bottom colour (each has (K-1)! permutations).
    for marks in product(alphabet, repeat=L):
        last = [-d]*K
        W = 0
        for t,c in zip(times, marks):
            W += t-last[c] >= d
            last[c] = t
        end = (times[-1] if times else 0)+1
        for c in alphabet:
            pgf_mark[(W,end-last[c]>=d)] += factorial(K-1)
    assert pgf_rank == pgf_mark
    return len(seen)

def check_cells():
    count = 0
    for K in range(1, 21):
        for j in range(K+1, 3*K+20):
            p = Fraction(1,j-K+1)
            mass0 = (1-p)**K
            mass1 = p*(1-p)**(K-1)
            good = mass0+K*mass1
            assert mass1/good == Fraction(1,j)
            assert mass0/good == 1-Fraction(K,j)
            count += 1
    return count

def check_delay():
    # H(t)=sum c^ell (t-ell*d)_+^ell/ell!, its derivative
    # equals c*H(t-d) off the finitely many breakpoints.
    count = 0
    for d in (1,2,3):
        for c in (Fraction(-2,3),Fraction(0),Fraction(1,7),Fraction(3,2)):
            for q in range(1,41):
                t = Fraction(q,2)+Fraction(1,5)
                derivative = sum(c**l*(t-l*d)**(l-1)/factorial(l-1)
                                 for l in range(1, 60) if t>l*d)
                expected = c*sum(c**l*(t-d-l*d)**l/factorial(l)
                                 for l in range(60)
                                 if l==0 or t-d>l*d) if t>d else 0
                assert derivative == expected
                count+=1
    return count

if __name__ == "__main__":
    total = sum(check_bijection(K,L)
                for K in range(1,5) for L in range(0,7))
    print("PASS:", total, "finite colour bijections, inverse and terminal checks")
    print("PASS:", check_cells(), "exact conditioned Bernoulli cell checks")
    print("PASS:", check_delay(), "rational scalar delay-identity checks")
