"""Independent exact replay of all quotient trace-residue certificates.

This deliberately does not import the author's checker or its interval
reduction. It verifies the theorem hypotheses and brute-forces the complete
necessary (P,K) region for every pinned certificate.
"""
import csv
from collections import Counter
from pathlib import Path

CSV_PATH = Path(__file__).with_name("trace_residue_certificates.csv")
FIELDS = "v k l group q Q N L d j M Pmax Kmax kind".split()


def is_prime(n):
    if n < 2:
        return False
    p = 2
    while p * p <= n:
        if n % p == 0:
            return False
        p += 1
    return True


def is_q_power(Q, q):
    if Q < q:
        return False
    while Q % q == 0:
        Q //= q
    return Q == 1


def verify(row):
    v, k, lam, group, q, Q, N, L, d, j, M, Pmax, Kmax, kind = row
    assert 0 < lam < k < v and lam * (v - 1) == k * (k - 1), row
    assert is_prime(q) and is_q_power(Q, q), row
    assert k - lam == Q * Q * N and N > 0, row
    assert v == q * L * d and d % q != 0 and pow(q, j, d) == (-1) % d, row
    assert M == L // Q, row
    assert Pmax == lam * (L - 1) // (Q * (Q - 1)), row
    assert Kmax == min(k // Q, M * q * d), row
    if group != "cyclic":
        prod = 1
        for factor in group.split("x"):
            prod *= int(factor)
        assert prod == v, row
    B = lam * (L - 1)
    # Exhaust every nonnegative P,K satisfying the interval and caps.
    for P in range(N, Pmax + 1):
        for K in range(0, min(P, Kmax) + 1):
            feasible = (
                K <= P <= M * K
                and P % 2 == K % 2
                and Q * Q * P - Q * K <= B
                and K * K % q == N % q
            )
            assert not feasible, ("feasible scalar witness", row, P, K)


def lean_source(rows):
    lines = [
        "import Std",
        "set_option maxRecDepth 100000",
        "set_option maxHeartbeats 100000000",
        "",
        "def hasWitness (Q B q N M Pmax Kmax : Nat) : Bool :=",
        "  (List.range (Pmax + 1)).any (fun P =>",
        "    (List.range (P + 1)).any (fun K =>",
        "      decide (N <= P ∧ P <= M * K ∧ P % 2 = K % 2 ∧",
        "        Q * Q * P <= B + Q * K ∧ K <= Kmax ∧ K * K % q = N % q)))",
        "",
    ]
    for i, row in enumerate(rows, 1):
        _, _, lam, _, q, Q, N, L, _, _, M, Pmax, Kmax, _ = row
        B = lam * (L - 1)
        lines.append(
            f"theorem certificate_{i:02d} : hasWitness {Q} {B} {q} {N} {M} {Pmax} {Kmax} = false := by decide"
        )
    return "\\n".join(lines) + "\\n"


def main():
    with CSV_PATH.open(newline="") as f:
        reader = csv.DictReader(f)
        assert reader.fieldnames == FIELDS
        rows = [
            tuple(int(row[k]) if k not in ("group", "kind") else row[k] for k in FIELDS)
            for row in reader
        ]
    for row in rows:
        verify(row)
    triples = {(r[0], r[1], r[2]) for r in rows}
    assert len({(r[0], r[1], r[2], r[3]) for r in rows}) == len(rows)
    mechanisms = Counter(r[-1] for r in rows)
    assert len(rows) == 44 and len(triples) == 28
    assert mechanisms == {"binary-residue": 31, "multilevel": 2, "constant": 11}
    lean_path = CSV_PATH.parents[1] / "formal" / "Agent65TraceResidue.lean"
    assert lean_path.read_text() == lean_source(rows), "Lean scalar certificates are stale"
    print("PASS independent direct certificate replay")
    print(f"rows={len(rows)} distinct_parameter_triples={len(triples)} mechanisms={dict(mechanisms)}")


if __name__ == "__main__":
    main()
