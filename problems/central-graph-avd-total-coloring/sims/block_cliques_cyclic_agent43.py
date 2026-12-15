"""Exact regressions for the odd cyclic block-clique templates.

For odd q, color K_q by c(i,j)=i+j (mod q). Row i omits 2i.
Deleting vertex 0 and using vertex 1 as the anchor leaves an even-clique
attachment whose row u (2 <= u < q) omits exactly u and 2u.
The doubling map is injective exactly for odd q; for even q, 0 and q/2 collide.
"""

def check_odd_order(q):
    assert q >= 3 and q % 2 == 1
    residues = set(range(q))
    doubled = [(2 * u) % q for u in range(q)]
    assert len(set(doubled)) == q
    assert set(doubled) == residues

    for u in range(q):
        row = [(u + v) % q for v in range(q) if v != u]
        assert len(row) == q - 1
        assert len(set(row)) == q - 1
        assert set(row) == residues - {(2 * u) % q}

    anchor = {(1 + v) % q for v in range(2, q)}
    assert anchor == residues - {1, 2}

    missing, spare = [], []
    for u in range(2, q):
        direct = {(u + v) % q for v in range(1, q) if v != u}
        m, s = u, (2 * u) % q
        assert m != s
        assert direct == residues - {m, s}
        missing.append(m)
        spare.append(s)

    assert len(set(missing)) == q - 2
    assert set(missing) == residues - {0, 1}
    assert len(set(spare)) == q - 2
    assert set(spare) == residues - {0, 2}


def main():
    tested = 0
    for q in range(3, 502, 2):
        check_odd_order(q)
        tested += 1
    even_tested = 0
    for q in range(2, 502, 2):
        assert (2 * 0) % q == (2 * (q // 2)) % q == 0
        assert 0 != q // 2 < q
        even_tested += 1
    print(f"odd cyclic orders checked: {tested} (3..501)")
    print(f"even-order noninjectivity witnesses checked: {even_tested} (2..500)")
    print("all cyclic rows, missing labels, and exact parity criterion: PASS")


if __name__ == "__main__":
    main()
