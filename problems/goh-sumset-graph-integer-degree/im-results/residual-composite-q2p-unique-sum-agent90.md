# Composite 1/17 frontier: minimum-counterexample and order-two quotient

**Status: partial reduction only. No proof or counterexample for the composite 1/17 assertion is claimed.**

## Exact target and notation

Work in the overlapping nonclique branch of the Goh sumset-graph problem. Let `G` be finite abelian of order `q`, let `A=B disjoint-union C`, `S=A+B` be proper and aperiodic, and put `b=|B|`, `c=|C|`, `s=|S|`, and `t=delta_C(S)`, where `delta_C(S)=min_{x in C} |{y in C : x+y notin S}|`. Assume `0<t<c` and `(B+B) intersect (B+C)` is nonempty. The desired strict inequality is `17*b*t < q*s`.

## Minimum-counterexample experiment

Assume a counterexample of least possible ambient order. The existing thin-fiber/period-loss argument (see `residual-composite-terminal-agent90.md`, Theorem B) gives, for every overlap direction and its associated terminal sets `P,L,Y`,

- `|T_S| <= t+h-|L|+1`, and
- `|Y| <= t+h-|L|+1`.

For a period subgroup `H=Stab(A+L)` of order `j>=17`, the thin-fiber contradiction forces `rho_A=|A+H|-|A| >= j`, so the stronger loss-zero estimate applies. For `j=2`, the general consequence is `rho_A>=1`; for `j=1`, no period gain is available. Thus the globally safe minimum-counterexample replacement in the existing terminal sieve is loss `1`, not the unconditional `ceil(q/34)`.

Reproducible finite screen: compile `problems/goh-sumset-graph-integer-degree/sims/residual-composite-terminal-finite90.cpp` with `g++ -O3 -std=c++17`, then run `./solver 1 17 250 34 1`. The last argument enables the minimum-counterexample loss-one branch. The exact scalar-profile sieve leaves 123 necessary profiles for `q<250`; every surviving order is `q=2p` with `p` prime, and every surviving critical excess `ell=s-2b-c+1` is at most 4. These are parameter profiles, not realized sets or counterexamples.

A separate diagnostic copied `residual-composite-terminal-boxes90.py`, changed only `lossA=max(Eps,ceildiv(D,34))` to `lossA=1`, and ran `python3 ... 1 17 11 60 250`. The depth-11 dyadic certificate still left 18,540 unresolved boxes. Therefore the minimum-counterexample loss-one improvement alone does not close the large-order branch.

## The remaining order-two exceptional structure

Let `q=2p` with `p` odd prime, and suppose the stabilizer `H=Stab(A+L)` has order 2. In the only case where the loss-one bound can be sharp, one must have `rho_A=1` and `rho_L=0`. The thin-fiber description then forces:

1. `A` has exactly one singleton `H`-fiber and all its other occupied `H`-fibers are full.
2. `B` has exactly one singleton `H`-fiber and all its other occupied fibers are full.
3. `C` is `H`-periodic (all its occupied fibers are full), and the singleton fiber is the `B`-fiber.

Write the quotient sets in `G/H ~= C_p` as `B'` and `C'`. They are disjoint, and `A'=B' union C'`. For the unique singleton element `b0` in the exceptional `B`-fiber,

- `b=2b'+1`, `c=2c'`, and `s=2s'-1`, where `b'=|B'|`, `c'=|C'|`, and `s'=|A'+B'|`;
- the exceptional quotient sum `2*b0` has a **unique representation** in `A'+B'` (any other representation would fill its two-element fiber and make `S` periodic);
- if `t'` is the minimum bad degree in the quotient prime-order configuration, then `t=2t'` or `t=2t'+1`.

This unique-sum condition is extra information not used by the scalar composite sieve. It is the main new target for the order-two branch.

Among the 123 finite profiles, only five have the parity required by this order-two thin-fiber case. Their quotient parameters are:

| `p` | `b'` | `c'` | `s'` | `t'` |
|---:|---:|---:|---:|---:|
| 97 | 23 | 20 | 68 | 16 |
| 101 | 25 | 19 | 71 | 16 |
| 107 | 26 | 20 | 74 | 17 |
| 109 | 26 | 22 | 76 | 18 |
| 113 | 28 | 21 | 79 | 18 |

All five have quotient excess `s'-2b'-c'+1=3`. Each `t'` is exactly the largest integer allowed by the already-proved prime affine correction `68*b'*t' <= (4p-17)*s'`. Thus that scalar prime bound alone does not eliminate the order-two branch; the unique-sum condition must be exploited. The other parity-compatible profiles violate the prime affine correction and are already excluded.

## The other exceptional branch and next proof obligations

If `Stab(A+L)` is trivial, a surviving terminal profile requires the aperiodic critical-pair case `|A+L|=|A|+|L|-1`; the finite witnesses have `|L|<=6`. A useful next step is a small-excess inverse/Kemperman analysis of this pair, using the fact that `L` and `L-d` both lie in `B` and that the same direction has a large `P`-part.

Priority next steps:

1. Prove or disprove that the prime-order unique-sum configurations in the table are impossible when `t'` is as large as shown. A common-step interval-hull conclusion would imply `t'<=2h_A+h_B+1` and likely close these rows.
2. Analyze the trivial-stabilizer critical pair `A+L` with `|L|<=6`; distinguish genuine arithmetic progressions from the order-two quasi-periodic exception.
3. Strengthen the large-order box certificate with subgroup-aware near-stabilizer information; the loss-one substitution alone is insufficient.
4. Preserve all finite-profile output as necessary-condition evidence only. Do not count these rows as examples or as proof of the conjectured inequality.

## Evidence classification

- **Established inherited result:** the 1/16 composite bound and the minimum-counterexample thin-fiber/period-loss lemma recorded in the existing dossier.
- **Reproduced computation:** 123 finite scalar profiles and 18,540 unresolved large-order boxes under the stated diagnostic settings.
- **Derived structural reduction:** the order-two unique-sum quotient described above, conditional on the sharp order-two period case.
- **Open:** the trivial-stabilizer critical-pair branch, the unique-sum prime quotient branch, and the large-order certificate.
