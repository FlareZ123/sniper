"""Exact all-length search for the next dense FKM deficiency.

This reuses the already checked symbolic determinant and correlated reciprocal
certificate. It does not infer a cap from floating point data: every acceptance
is an integer/rational assertion in DenseFinite104/DenseCorrelated104.
"""
from DenseFinite104 import upper_case, lower_case
from DenseCorrelated104 import reserve_tail, neg_tail, corr_tail, cover

def finite_classification(d, stop):
    rows = []
    transitions = []
    previous = None
    for m in range(d + 4, stop):
        cap = next((c for c in range(3) if upper_case(d, c, m) is not None), None)
        if cap is None:
            raise AssertionError(("no certified cap <= m+2", d, m))
        for z in range(cap):
            if lower_case(d, z, m, lim=100) is None:
                raise AssertionError(("missing exact lower obstruction", d, m, z))
        if cap != previous:
            transitions.append((m, cap))
            previous = cap
        rows.append((m, cap))
    print("FINITE_CLASSIFICATION", d, "lengths", len(rows),
          "transitions", transitions, flush=True)
    return rows, transitions

def run(d=20):
    c = 2
    # Candidate absorbed prefixes are deliberately increasing. For each prefix,
    # begin at the exact original-normalization factorial-reserve threshold.
    candidates = (4000, 6000, 8000, 12000, 16000, 24000)
    chosen = None
    for J in candidates:
        M0 = max(reserve_tail(d, c), J + 3)
        print("TRY_TAIL", d, "J", J, "M0", M0, flush=True)
        M, witness = corr_tail(d, c, J, M0)
        if M is not None:
            chosen = (J, M0, M, witness)
            break
    if chosen is None:
        raise AssertionError(("no correlated infinite tail found", d, candidates))
    J, M0, M, witness = chosen
    B = neg_tail(d, 1)
    if B is None:
        raise AssertionError(("no exact lower tail", d))
    print("TAILS", d, "upper", M0, M, "J", J, "certificate", witness,
          "lower_obstruction_from", B, flush=True)

    # Exact finite enumeration establishes the actual transition locations,
    # rather than assuming that the d=18,19 thresholds continue.
    rows, transitions = finite_classification(d, M0)
    if not rows or rows[-1][1] != 2:
        raise AssertionError(("cap m+2 not reached before tail bridge", d, rows[-1:]))

    # From M0 to the correlated tail, prove cap m+2 by contiguous interval
    # certificates; beyond M, the coefficientwise polynomial tail applies.
    if M0 < M:
        ok, intervals = cover(d, c, M0, M, J)
        if not ok or not intervals or intervals[0][0] != M0 or intervals[-1][1] != M - 1:
            raise AssertionError(("incomplete finite interval bridge", d, intervals[:2], intervals[-2:]))
        if any(a[1] + 1 != b[0] for a, b in zip(intervals, intervals[1:])):
            raise AssertionError(("gap or overlap in interval bridge", d))
    print("PASS_DENSE_DEFICIENCY", d, "transitions", transitions,
          "finite_bridge", M0, M - 1, "infinite_tail", M,
          "lower_tail", B, flush=True)

if __name__ == "__main__":
    import sys
    for value in map(int, sys.argv[1:] or [20]):
        run(value)
