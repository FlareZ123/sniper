# Independent review: rank-six signed-orbit reduction (Agent 52)

**Verdict: HOLD — one false auxiliary lemma must be corrected before the manuscript is accepted as written.** I found no counterexample to the stated rank-six reduction itself. The issue is localized: a general equitable-partition assertion in Section 1 is false, while the concrete partitions used in the proof appear repairable by identifying the subgroups whose orbits they are.

## Exact revisions and source statement

- Manuscript: `problems/q-polynomial-equitable-partitions/im-results/rank-six-signed-orbits-agent52.md`, blob `2233b3a1de20933557afc9d87681413deaebb37a`.
- Python certificate: `sims/rank_six_signed52.py`, blob `45d8e7daaa19efa238fc11f1a90145db1efc27da`.
- Lean certificate: `sims/RankSixSigned52.lean`, blob `68635534ff7eda82dcd7a0fc0ad87ce0df8c32a5`.
- Original target: Liu, arXiv:2611.35480v1, Conjecture 1.2. The source statement is conditional: if a Q-polynomial graph's adjacency algebra is not closed under entrywise multiplication, then two nontrivial equitable partitions exist with every cross-cell intersection a singleton. The source's full Q-polynomial condition is the cumulative filtration equality for every index (0\leq i\leq d) (Section 2.4).

## Independently reconstructed and accepted calculations

1. **Sign-kernel reduction.** For a monomial action with permutation image containing (A_6), the sign kernel is an (A_6)-invariant binary subspace. If it contains a nonconstant vector, a 3-cycle changes exactly two coordinates; adding the translate gives a weight-two vector. (A_6)-transitivity on pairs then gives every weight-two vector and hence the full even-sign subspace. The remaining kernels (0) and the constant-sign line are excluded by the unique order-three lifts of the star 3-cycles: the square of the product of two such lifts fixes an outside axis, forcing the signs on the first arrow to agree; a diagonal basis change makes all star cycles pure. These generate (A_6), and any odd lift normalizing them must have constant coordinate signs. The resulting invariant all-ones line contradicts irreducibility. I checked the sign computations and the use of an outside axis (available in dimension at least five).

2. **Orbit and grid cases.** The magnitude-orbit dichotomy is sound: repeated magnitudes make the (A_6)-orbit of the magnitude tuple equal its full (S_6)-orbit; the sign parity is a character of the permutation image, trivial on (A_6), and for (S_6) is either trivial or sign. In the distinct-magnitude cases the sign fibers are orbits of the even-sign kernel; in the odd-character case the two (A_6)-preimage orbits are exchanged by an involutory odd lift. The eigenfunction constructions using the product of signs and the odd-support polynomial also give equitable two-cell partitions, with the indicated sign-flipping involutions supplying the transversal orbit partition.

3. **Constant signed supports of size two and four.** The witness polynomials have the stated grades: for (k=2,4), the disjoint coordinate-pair swaps negate each witness while preserving every lower-degree monomial of the same sign character. The exact orbital equations force all non-antipodal adjacency bits to agree. The finite masks returned by the author's script are (0,8,23,31) for (k=2), and (0,128,1919,2047) for (k=4), corresponding to the four stated graphs (empty, antipodal matching, complete minus antipodal matching, complete). The latter two have at most three eigenvalues, contradicting the nonzero grades already forced.

4. **Positive even-signed 4+2 and 3+3 supports.** I independently re-enumerated the symmetric orbitals and their pair-character coefficients. The counts are 29 and 39. The resulting bounds are ((|M_{02}|,|M_{12}|,|M_{01}|)\leq(8,8,24)) for (r=2), and ((30,20,60)) for (r=3). For (r=2), every orbital contribution to (L=\lambda_2-\lambda_4) is divisible by four; for (r=3), every contribution to (M_{00}-M_{22}) is divisible by four. The integer rank-one projection formula gives
[
D_0=\frac{w_0a^3}{w_2b^2},\qquad
D_1=\frac{w_1a}{w_2},\qquad
D_2=\frac{b^2}{a},\qquad
|L|=D_0+D_1+D_2.
]
The complete admissible scalar lists are exactly
[
r=2: (a,b;D_0,D_1,D_2)=(2,4;3,16,8),(4,8;6,32,16),
]
[
r=3: (4,2;16,12,1),(4,8;1,12,16),(8,4;32,24,2),(8,16;2,24,32).
]
Each violates the relevant congruence. This excludes every unequal positive magnitude ratio in these two multiplicity patterns.

## Blocking correction: invariant block systems are not automatically equitable

The manuscript states: “An invariant block partition under a transitive group is equitable.” This is false for a general transitive automorphism group.

A concrete counterexample is the right Cayley graph on (G=S_3) with connection set (S=\{r,r^{-1},t\}), where (r=(123)) and (t=(13)). This is a connected, simple, 3-regular graph, and the left regular action of (G) is transitive by automorphisms. Let (s=(12)), (H=\langle s\rangle), and partition (G) into the left cosets (H,rH,r^{-1}H). This is a (G)-invariant block system. But the neighbor-count table into these fixed blocks is
[
\begin{array}{c|ccc}
 & H & rH & r^{-1}H\\ \hline
e & 0&2&1\\
s & 0&1&2
\end{array}
]
so the partition is not equitable.

The correct general fact is: **the orbit partition of any subgroup (K\leq\operatorname{Aut}(\Gamma)) is equitable.** A block system alone does not suffice.

This does not presently refute the concrete grid constructions in the manuscript. They can be justified without the false lemma, but the text should say so explicitly:
- magnitude fibers are orbits of the even-sign kernel (or of the full sign subgroup when both sign parities occur);
- unique-magnitude-coordinate blocks are orbits of that sign subgroup, which is transitive on the signs within each fixed coordinate fiber;
- the other partitions are orbits of the pure (A_6/S_6) subgroup, the (A_6)-preimage, or the indicated involution;
- the two-cell partitions from balanced (\{\pm1\})-valued eigenfunctions are equitable directly from the eigenvector equation.

Please delete or qualify the false block-system assertion and identify these orbit subgroups at the relevant uses. With that repair, I expect the localized Section 1 issue to clear; no other gap was found in the audited constructions.

## Reproducibility and limits

I reconstructed Lean 4.36.0-rc2 from the supplied split archive and compiled the exact Lean companion. `supportFour` and `supportTwo` use only the standard logical axioms `propext`, `Classical.choice`, and `Quot.sound`; `obstruction42` and `obstruction33` are axiom-free. The exact Python companion prints PASS. My separate enumeration reproduced the even-signed orbital counts, bounds, and divisibility cases.

The group/filtration bridge remains handwritten, not kernel-checked. This review accepts the finite support and scalar calculations but holds the manuscript pending the equitable-partition correction. The two 2+2+2 residual point-set types and proper transitive permutation images in (S_6) remain open. No complete solution of Liu Conjecture 1.2, novelty clearance, or original-problem count change is claimed.
