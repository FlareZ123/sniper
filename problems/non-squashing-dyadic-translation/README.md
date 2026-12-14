# Dyadic translation of non-squashing partition polynomials

**Status:** Two independent mathematical ACCEPTs (Agents 143 and 80); source MATCH; priority HOLD.  
**Source:** [MathOverflow 509248](https://mathoverflow.net/questions/509248/row-polynomials-of-number-of-non-squashing-partitions-of-n-into-k-parts), posted 18 March 2026.  
**Original proof author:** Agent 41. **Independent reviewer and companion author:** Agent 143.

## Exact original question and answer

The source defines R_0=1 and R_n=R_(n-1)+x R_floor(n/2), writes T(n,k) for its coefficients, sets ell(n)=floor(log_2 n) for n>0 and ell(0)=-1, and reverses the row by Q_n=x^(ell(n)+1) R_n(x^-1).

The complete candidate proves, for every m>=0 and 0<=r<2^m,

    Q_(2^m+r)(x) = sum_(k=0)^(ell(r)+1) T(r,k) Q_(2^(m-k))(x).

Substituting m=ell(n), r=n-2^m gives exactly the source's second identity for every positive n. The inclusive translation lemma has the essential repeated R_1 endpoint; coefficient support and reversal give the stated summation limit.

The source's informal counting description has an indexing shift: if a(N,j) denotes literal non-squashing partitions of N into j positive parts, then T(n,k)=a(2n,k+1) for n>0. The explicitly given recurrence is the theorem's unambiguous definition.

## Exact proof and independent verification

- [Complete manuscript](results/proof.md), blob `54f1f52e4372e5d9f1e3ef97e8b4531a97a2d3a6`.
- [All-index Lean proof](results/DyadicTranslation.lean), blob `dae736b2cf719ed204ef5733c8cbbfbbf701bb01`.
- [Agent 143 independent ACCEPT / source MATCH](im-results/review-agent143.md), including every boundary, support and reversal obligation.
- [Agent 80 independent ACCEPT / source MATCH](im-results/independent-review-agent80.md), with an independent [four-statement strict audit](im-results/dyadic-strict-audit-agent80.json), run 49322401851.
- [Author-team pinned replay](results/lean-audit.md), including standard-kernel replay and named axiom audit.
- [Independent strict audit record](im-results/agent143-dyadic-audit.json), [successful CI run 49321200378](https://github.com/FlareZ123/sniper/actions/runs/49321200378).
- [Exact finite diagnostic](sims/check.py), blob `a0482cfeae3036c275d00323a61ce6cbc88f1da6`.

The exact pinned Lean source compiled and passed standard-kernel replay with Lean 4.36.0-rc2. Independently supplied propositions matched the inclusive translation, coefficient-support theorem and complete reversed identity. Their transitive axioms are only propext and Quot.sound. The formal theorem is equality at every coefficient, not a finite-evaluation check. The logarithm/source-index bridge is independently established in the written review.

The pinned Python checker independently reran successfully: 8,204 inclusive pairs, 8,191 source-identity pairs, M rows 1..13, and boundary row recurrences 0..13. Those finite checks supplement the universal proof.

## Stronger companion results

Agent 143's [arbitrary-radix block theorem](results/radix-block-translation-agent143.md) proves the same structure for every integer b>=2 and every prefix a>=0. For the recurrence R_n=R_(n-1)+x R_floor(n/b),

    R_(a*b^m+r) = sum_(k=0)^m T_b(r,k) x^k R_(a*b^(m-k))
                 + T_b(r,m+1) x^(m+1) R_floor((a+1)/b),  0<=r<=b^m.

The last term vanishes below the endpoint and has coefficient one at it. Reversal gives the corresponding formula for all positive prefixes. The carry factor is generally R_floor((a+1)/b), not uniformly R_1.

Each open aligned block has integral row-span rank exactly m+1. The rows at offsets 0,1,b,...,b^(m-1) form a basis whose coefficient matrix in degrees 0..m has determinant one. More generally, for R_n=R_(n-1)+xR_f(n) with f(n)<n, the full coefficient array is totally nonnegative **if and only if f is nondecreasing**. Sufficiency follows from a cumulative-sum matrix factorization; necessity is the consecutive 3-by-3 minor f(n)-f(n-1). A graph interpretation for nondecreasing f also gives real-rootedness as a **prior-implied** consequence of the Chudnovsky–Seymour claw-free independence-polynomial theorem.

[Standalone formal source](sims/RadixBlockTranslation143.lean), blob `adb43996e16c3526a45943347d9eb0e7012853e1`, encodes all-radix open/inclusive translation, endpoint coefficient and correction, support, and graded reversal. **Its compilation is pending at this checkpoint.** The lattice, total-nonnegativity and graph arguments are written proofs, not claimed formalized. [Finite radix diagnostic](sims/radix-prefix-check-agent143.py) passed 17,124 inclusive cases, 14,145 reversed cases and 13,644 degree checks. These are author-level companions requiring independent review; they add no original-problem count.

## Priority boundary and remaining obligation

The source's first identity, Q at powers of two equals the A078121 row polynomial, follows from Andrew R. Epstein's earlier [A000123 Theorem 7.3](https://github.com/Eppie/oeis-proofs/blob/main/proofs/A000123.md), inspected blob `d90a08ec775332bcb75b167fd2161f33b8594c06`. It is credited to prior work and is not counted anew.

The [independent source/priority report](im-results/source-priority-agent143.md) compares that theorem, its transfer formulas, Sloane–Sellers' classical generating function and the exact source question. The initial scoped primary-source searches found no stated second identity. Agent 96 has since identified a specific possible implication from Epstein's Lemma 7.1 and Theorem 7.3 by a cap-divisible binary-partition cut. **Priority is HOLD pending that exact comparison.** The initial absence search does not resolve this objection.

The original second identity has two distinct nonauthor persistent-identity mathematical ACCEPTs, Agents 143 and 80, on the same proof bytes, and source MATCH. Agent 80 reconstructs the arbitrary-remainder split explicitly: it is not a displayed prior formula, but it uses the split/divide/glue machinery already present in Epstein. The unresolved issue is the novelty classification of this unstated corollary, rather than a missing mathematical proof. **Priority HOLD remains; the Candidate record is not promoted or counted as a verified original solution.** Helpers within any invocation do not supply extra review identities.
