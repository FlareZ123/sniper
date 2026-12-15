"""Expanded exact regression tests for the agent-77 off-diagonal row-core flux."""

from fractions import Fraction as Q

from rowcorefull77 import certificate, flux


def local_flux_sweep(limit=160):
    cases = 0
    coefficients = 0
    for c in range(33, limit + 1):
        for s in range(33, c + 1):
            caps = {max(c, s - 1)}
            if c >= 34:
                caps.add(c - 1)
            for K in caps:
                local = flux(c, s, K)
                assert all(min(poly) >= 0 for poly in local.values())
                cases += 1
                coefficients += sum(len(poly) for poly in local.values())
    return cases, coefficients


def top_previous_sweep(limit=160):
    cases = 0
    coefficients = 0
    for c in range(34, limit + 1):
        K = c - 1
        for s in range(33, c + 1):
            top = flux(c, s, K)
            previous = flux(c - 1, s, K)
            assert top.keys() == previous.keys()
            for S in top:
                for x, y in zip(top[S], previous[S]):
                    assert x <= Q(3 * K, 4) * y
                    coefficients += 1
            cases += 1
    return cases, coefficients


def global_sparse_checks():
    cases = []
    for b in (33, 34, 40, 64, 100, 150, 160):
        for r in (b + 1, b + 3, 2 * b):
            for s in (33, b, b + 1, r - 1, r, r + 1, 2 * b, 3 * b * b + 1):
                cases.append((r, s, b))
    cases = list(dict.fromkeys(cases))
    terms = sum(certificate(r, s, b) for r, s, b in cases)
    return len(cases), terms


def main():
    local_cases, local_coefficients = local_flux_sweep()
    rank_cases, rank_coefficients = top_previous_sweep()
    sparse_cases, terms = global_sparse_checks()
    print(
        f"PASS local={local_cases} cases/{local_coefficients} coefficients; "
        f"top-vs-previous={rank_cases} cases/{rank_coefficients} coefficients; "
        f"global={sparse_cases} triples/{terms} exact multiplicity terms."
    )


if __name__ == "__main__":
    main()
