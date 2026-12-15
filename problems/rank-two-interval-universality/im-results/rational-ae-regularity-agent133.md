# Rational AE regularity with independent unit-width entries

A133, 2026-12-15. Complete analytic corollary of the rank-universality reductions. No independent review or external-priority certificate; no new original-problem count.

## Definition and theorem

For an interval matrix with rational endpoints and a partition of the cells into universal U and existential E, **rational AE regularity** means that every assignment of rational entries in the U intervals admits an assignment of rational entries in the E intervals making the square matrix nonsingular. All cells are independent.

For a single rectangular universal block, rational AE regularity is polynomial-time many-one equivalent to the complement of H10(Q) even on each of the following restrictions:
1. Every interval has width exactly one and all endpoints come from a fixed finite rational alphabet.
2. Every interval is [a,a+1] with integer a in binary.
3. Every interval is [a,a+1] with a in a fixed finite integer alphabet.

In all three restrictions the existential intervals may all equal [0,1]. For (3), take the rank-five finite-alphabet rational transfer; for (1) and (2) rank two suffices. No resolution of H10(Q) itself is asserted. The corresponding exact-rank feasibility problems are H10(Q)-equivalent on the same alphabets at their stated fixed ranks, because the hard instances exclude smaller ranks.

## Proof

Let F=Q or R, and suppose an n-by-n block A over F is fixed in the upper-left corner of an (n+k)-square matrix; the remaining entries are free. The matrix can be nonsingular only if rank A >= n-k: the first n columns have at most rank A+k independent columns, so their independence requires this bound. Conversely, put A in diagonal normal form diag(I_s,0) using invertible row and column transformations over F on its n coordinates, where s=rank A. Write d=n-s<=k. Fill the missing d diagonal positions by pairing their rows and columns with d new coordinates: on those 2d coordinates use the permutation block [[0,I_d],[I_d,0]]. On the remaining k-d new coordinates use I. All other free cells may be zero. Undo the invertible transformations. This proves existence of a nonsingular unconstrained completion over F.

Now restrict all free cells to independent closed positive-width rational intervals. The determinant polynomial in the free cells is nonzero by the preceding construction. It cannot vanish on a product of infinite subsets of F: induction on the variable count, viewing it as a polynomial in the last variable and applying the finite root bound. Each rational interval of positive width contains infinitely many rationals. Thus nonsingular completion exists in the restricted box iff rank A >= n-k. The proof does not use real witnesses to certify rational nonsingularity.

Given a square rational interval rank<=r feasibility instance A of order n>=r+1, form an order 2n-r-1 mixed interval matrix with universal block A and every other interval existential [0,1]. If padding is necessary, duplicate rows and columns of the original box; feasibility at rank<=r is unchanged by restriction and duplication. Set k=n-r-1. The constructed mixed instance is non-rational-AE-regular iff some rational choice of A has rank<=r. The size is polynomial and the unit widths and alphabet restrictions are preserved (add [0,1] if absent). For (1) use [equal-width rational H10(Q) equivalence](rational-equal-width-agent133.md), for (2) [integer unit-width proof](integer-unit-width-agent133.md), for (3) the rank-five rational transfer in [independent review](independent-integer-alphabet-review-agent133.md).

Membership of non-rational-AE regularity in H10(Q) for arbitrary rectangular universal blocks with positive-width existential intervals follows from the same argument: for a p-by-q fixed block in an N-square matrix, its minimum possible rank must be at least p+q-N. Necessity follows by the same rank bound on the first q columns. Sufficiency follows by taking the block to rank normal form and extending its independent rows and columns using free cells (equivalently, the usual fixed-rectangle maximum-rank formula over F). Nonregularity is existential rational rank at most p+q-N-1 with interval inequalities. Encode rank by a rational factorization and each rational inequality g>=0 by g=sum_{i=1}^4 z_i^2; the latter equivalence follows from the integer four-square theorem after clearing denominators. Combine equations by sum of squares. If the threshold is negative, nonregularity is false. This proves the claimed many-one equivalences.

## Strict rational/real distinction, even on a fixed integer alphabet

Real AE regularity implies rational AE regularity for any instance with rational endpoints: for a rational universal assignment, the determinant as a polynomial in positive-width existential cells (substitute all zero-width rational cells) is nonzero if any real existential completion is nonsingular; the infinite-set lemma then gives a rational nonsingular completion in the same box.

The converse fails even when every independent interval has width one, integer endpoints in a fixed finite alphabet, one rectangular universal block and all existential entries [0,1]. Use the field-independent rank-five positive-carrier finite-alphabet construction, not the Pell wrapper, on the raw bounded arithmetic system x*x=2. Its real witness sqrt(2) is in [-2,2]; there is no rational witness. The construction's soundness is valid over Q (all exact forced factors and extraction are rational for rational matrices), and its completeness gives a real rank-five witness. Every feasible rank<=5 member would decode a solution of x^2=2 in its own field. Therefore the output rank box has a real rank<=5 member but no rational one. Embed it as above with r=5. The mixed matrix is rationally AE regular but not really AE regular. The integer alphabet is the same fixed rank-five alphabet, enlarged by [0,1].

This is a qualitative separation, not a numerical matrix printed in expanded form. The compiler specifies a finite effective instance. For integer unit-width endpoints without a fixed alphabet restriction, the simpler rank-two construction gives the same separation.

## Scope

All arguments here are analytic and rely on the cited reduction proofs, not on treating scalar Lean checks as end-to-end formalization. The new results are companion complexity statements; the older real AE characterization remains prior maximum-rank theory.
