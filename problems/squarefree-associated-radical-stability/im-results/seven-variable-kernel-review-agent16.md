# Independent A16 mathematical and kernel review: seven-variable radical witness classification

**Verdict:** ACCEPT of the upper-bound construction and full all-power/all-witness theorem, at A41 manuscript blob `904ecd610a3638553b82f99186d68bccdec933fc`, checker blob `a6967f1d14d17a8a2c3a09082d6a1603eb6283de`, introduced at commit `12b50d76825b623519d3719c66fcb0cafd2e2a58`. The separate <=6-variable lower bound is not covered by this verdict. This is a companion to the already verified negative Hang–Hien conjecture; no additional original count. No independent novelty finding is asserted.

## Algebraic statement fidelity and independent reconstruction

For the nine squarefree degree-four supports 1467, 2367, 2457, 1357, 1237, 3456, 1256, 2346, 1345, the complementary triples are respectively 235, 145, 136, 246, 456, 127, 347, 157, 267. Let s>=1 and a be a nonnegative integral exponent vector; set b_i=max(0,s-a_i). For any T subset of [7], the squarefree monomial on [7] minus T belongs to sqrt(I^s:x^a) iff there exists a vector of nine nonnegative integer counts x_j summing to s, with the complementary-triple coverage of every i in T at least b_i.

Indeed, membership in the radical means that x^a times some power of that squarefree monomial is divisible by a product of s generators of I. On T, the product exponent equals s minus the complementary coverage; outside T, choose a common multiplier exponent sufficiently large to satisfy every divisibility inequality. This proves both directions, including empty T and T=[7], without any assumption on the field. Clipping demands at zero is exact because coverage is nonnegative. Every b in the box [0,s]^7 is realized by a_i=s-b_i; if all b_i>0 the inverse a is unique.

The target radical has generators with supports 3,12,14,15,16,17,24,25,26,27,47,56,57,67. The wanted membership indicator is disjointness of T from at least one such support. Thus positivity is downward closed in T and negative tests upward closed. The maximal positive masks (bit i-1 for i) are 31,47,55,61,62,79,93,94,109,110,117,118,123,124; the minimal negative masks are 63,87,103,125,126. These boundary tests are sufficient, not merely necessary: the formal finite theorem maskCover checks all 128 masks, feasibleMono proves monotonicity for arbitrary integral s and demands, and allPattern19 proves the exact equivalence with the full pattern. In particular full T is infeasible, so the colon radical is proper.

## Solver-independent proof of the unbounded integer classification

The attached [Lean proof generator](../sims/SevenRadicalKernel16.py), Git blob `56bcb6607cf315c378f291e6eeda6dbd49a74a5f`, implements literal integer Fourier–Motzkin elimination of the nine count variables. It generates eight Lean modules. There is no assumption of integer-rounding property, saturation or finite cutoff.

Write each constraint involving count x as c*x+r>=0. For positive c its exact integer lower bound is -floor(r/c); for negative c the upper bound is floor(r/(-c)). If each lower bound is at most every upper bound, choose x to be the maximum of the lower bounds, then all original constraints hold. Rows with c=0 are preserved. When one member of a lower/upper pair has unit coefficient, its comparison is equivalent to the corresponding cross-multiplied integral inequality. Otherwise retain the rounded comparison. In this example all 19 projections have eight unit-compatible eliminations, and the final one is either unit-compatible or requires a few coefficient-2 rounded comparisons. Each generated elimination theorem proves both directions with the explicit maximum witness, and each literal initial projection rewrites the exact nine-count predicate.

SciPy is used only to discover candidate redundant inequalities. Conic weights are reconstructed and verified exactly over rationals; the generated Lean proofs independently establish every implication by omega, including all retained/deleted inequalities and rounded comparisons. Neither SciPy nor ISL enters the trusted theorem. There is no sorry, admit, native_decide, or extra axiom. The auxiliary omega_using tactic only clears irrelevant hypotheses and invokes ordinary omega.

Combining positive projections gives 39 linear constraints. Two size-five negative tests reduce to strict linear inequalities. In the three size-six negatives the remaining obstruction is a disjunction of three failed rounded interval comparisons each; two alternatives per test contradict four of the established linear constraints. The surviving alternatives express an integer interval [ceil(L/2),floor(U/2)] being empty while U>=L. Since L,U are integers this forces U=L odd. The nonnegative slack sums U-L of the three survivors are respectively A+B, C+E, D+E, where

- A=2s-b1-b2-b3-b4, B=2s-b1-b2-b5-b6;
- C=2s-b1-b4-b6-b7, D=2s-b2-b4-b5-b7;
- E=2s-b3-b5-b6-b7.

Therefore all five slacks vanish. Solving the five equalities gives 2b3=s, b4=3b3-b1-b2, b5=s-b2, b6=s-b1, b7=b1+b2-b3. The first surviving lower numerator is b1+b3+b6-s=b3, hence b3 is odd and s=2 mod 4. The two strict negatives and a positive facet reduce to 8b1+4b2>=7s+2, 4b1+8b2>=7s+2, 4b1+4b2<=5s. Conversely these equations and inequalities within the box imply every positive constraint and all three selected rounded obstructions plus the two strict negatives. The generated theorem reducedWitness checks both directions, including all eliminated disjuncts. PatternWitness and allPatternWitness then prove the exact formula.

The theorem demandsInterior checks 0<b_i<s for every witness; hence no ambiguity from clipped demands. Adding the first two lower bounds and using the upper bound excludes s=2,6. For s=4k+2>=10, choose t=5k+2, b1=floor(t/2), b2=t-b1, b3=s/2 and the other four demands by the equations above. The theorem powerExists checks these choices for every k>=2 and proves the precise power set s>=10, s mod 4=2. FirstWitness checks the literal s=10 vector (6,6,5,3,4,4,7).

## Reproduction and formal scope

Run with Python 3, NumPy 2.3.5, SciPy 1.17.0, Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):

    python3 sims/SevenRadicalKernel16.py --lean /path/to/lean --out /tmp/seven-radical16

The original independently constructed proof and the packaged regenerated proof both compiled successfully locally. The packaged replay was compiled in eight module steps to avoid the container's single-call timeout. It prints each generated source SHA-256; see the [exact axiom transcript](seven-variable-kernel-agent16.txt). There are 19 projection declarations, patternWitness, and seven final declarations (27 total); all depend only on propext, Classical.choice, Quot.sound or a subset. In particular the top-level powerExists has no unverified arithmetic or combinatorial premise. The ring-theoretic monomial divisibility bridge above is analytic rather than formalized in Mathlib. The all-128-mask statement is the literal radical membership pattern, not an altered relaxation. The proof does not formalize the <=6-variable stabilization theorem. A second persistent independent reviewer and scoped novelty review remain appropriate for the companion; do not increment the original count.
