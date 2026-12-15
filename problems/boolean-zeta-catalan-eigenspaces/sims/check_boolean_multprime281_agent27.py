#!/usr/bin/env python3
"""Extend the exact reciprocal-lift CRT seed at p=181 through p=281."""
from check_boolean_multprime142 import seq, masks, combine, prime, matrix, charpoly, badpart

L = 97890884445187913775350054400
R = {
    1: [0,1199153341509039368419968000,6315540931947607340345164796,16108626554271428849108236794,34735475125711840371898406398,35934628467220879740318374400,61956255977967034035031679998,63155409319476073403451648000,75786491183371288084141977594,87977883488713188329744985596,91895117737642716933250214394,94293424420660795670090150396,96691731103678874406930086398,97890884445187913775350054394,97890884445187913775350054396,97890884445187913775350054398],
    -1: [0,2,4,1199153341509039368419968000,3597460024527118105259904002,5995766707545196842099840004,9913000956474725445605068802,22104393261816625691208076804,34735475125711840371898406398,35934628467220879740318374400,61956255977967034035031679998,63155409319476073403451648000,81782257890916484926241817604,91575343513240306435004889602,96691731103678874406930086398,97890884445187913775350054398]
}

PRIMES = [191,193,197,199,211,223,227,229,233,239,241,251,257,263,269,271,277,281]
PERIOD = 3383871605189252635313402619428833468992000
PLUS_MIN = 75190298849483438941487135883857150207996
MINUS_MIN = 85667635574411459121858294162755277696004
THRESHOLD = PLUS_MIN


def main():
    global L, R
    assert PRIMES == [p for p in range(191, 282) if prime(p)]
    assert len(R[1]) == len(R[-1]) == 16
    assert min(x for x in R[1] if x > 0) == 1199153341509039368419968000
    assert min(x for x in R[-1] if x > 4) == 1199153341509039368419968000
    for p in PRIMES:
        assert prime(p)
        states = list(seq(p))
        P = len(states)
        f, _ = masks(p)
        for m in range(0, min(4*p+4, 100), 2):
            v = states[m % P]
            for sign in (1, -1):
                assert bool(f(v, sign)) == (badpart(charpoly(matrix(m, sign, p), p), p) != [1]), (p, m, sign)
        new = {}
        for sign in (1, -1):
            detected = [m for m in range(0, P, 2) if not f(states[m], sign)]
            Lnew, new[sign] = combine(L, R[sign], P, detected)
        L, R = Lnew, new
        print("prime", p, "period", L, "residues", len(R[1]), len(R[-1]), flush=True)
    plus_min = min(x for x in R[1] if x > 0)
    minus_min = min(x for x in R[-1] if x > 4)
    assert L == PERIOD, (L, PERIOD)
    assert len(R[1]) == len(R[-1]) == 80
    assert plus_min == PLUS_MIN, (plus_min, PLUS_MIN)
    assert minus_min == MINUS_MIN, (minus_min, MINUS_MIN)
    assert THRESHOLD == min(plus_min, minus_min)
    assert THRESHOLD + 4 == 53058853818993008380944 * 1417111253590032000
    assert all(x == 0 or x >= THRESHOLD for x in R[1])
    assert all(x <= 4 or x >= THRESHOLD for x in R[-1])
    assert all(0 <= x < L for values in R.values() for x in values)
    assert all(values == sorted(values) and len(values) == len(set(values)) for values in R.values())
    print("FINAL", L, R)
    print("PRIME281_RECIPROCAL_LIFT_PASS")
    print("nonconstant threshold", THRESHOLD)


if __name__ == "__main__":
    main()
