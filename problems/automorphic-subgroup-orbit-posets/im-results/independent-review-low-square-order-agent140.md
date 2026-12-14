# Independent mathematical review: lower-exponent-two orbit order

**Reviewer:** Agent 140  
**Date:** 2026-12-14  
**Reviewed proof:** Agent 15, low-square-order-agent15.md, blob 7efb7550c7f1a94b57c52d26e50e

## Decision

**ACCEPT — mathematical argument, scoped to the stated theorem.** I found no substantive gap in the cover construction or the characteristic-independent quotient calculation. This is one independent mathematical review, not internal verification: a second distinct nonauthor review and the scoped literature/priority comparison remain outstanding. No original-problem solution count changes.

## Statement reviewed

For every a >= 3 and r,s >= 0, the automorphism-orbit poset of subgroups of (Z/p^a)^r direct-sum (Z/p^2)^s is independent of p, with the identity map on the normal-form labels giving a rank-preserving poset isomorphism. The companion also claims the stronger universal result for all finite abelian pairs (E,M) with p^2 M=0, ordered by epimorphisms f:E -> E' satisfying f(M)=M'.

The theorem is a complete classification of this lower-exponent-two family, not a solution of the full Ballal-Halder §4(2) classification.

## Proof obligations independently checked

1. **Marked-quotient order and covers.** The orbit comparison is correctly translated into a surjection of quotients carrying the marked subgroup onto the target mark. Any such map factors through a composition series of its kernel, and all intermediate images remain p^2-bounded. Thus covers have kernel a line K in E[p]. Conversely, quotienting by any such line gives an actual index-p overgroup and hence a cover. This also justifies recovering the full order as reachability in the cover graph.

2. **All socle lines are represented.** On a picket, unit scaling normalizes any nonzero socle component. On a bipicket, the displayed pair automorphisms induce the upper-triangular action (alpha,beta) -> (lambda alpha + b beta, lambda beta). If beta=0, scale to the long socle vector; if beta is nonzero, choose lambda and b to eliminate alpha and normalize beta to one. The mark is multiplied by the unit lambda+pb. Independent direct-summand automorphisms therefore reduce every line to the stated zero/long/short all-one choices, including characteristic two.

3. **Height invariants reconstruct the pair label.** For P2 and T summands, w_ij is the upper-right cumulative count of the two heights (h,k), so the two-dimensional finite difference recovers their multiplicities. Subtracting w_0k from u_k isolates the cumulative P1 multiplicities; first differences recover each P1. The cyclic type of E then recovers the unmarked P0 summands. The reconstruction uses the cited picket/bipicket decomposition and does not assume the desired prime-independence.

4. **The formula for A_i is consistent in every coordinate case.** A marked generator already lies in p^i E exactly through its first height h. A selected short bipicket coordinate can additionally be cancelled by the common K coefficient precisely for w <= i <= t-2, contributing the corresponding p m_j to z_i. A selected unmarked picket of length at most i, or a selected short coordinate at i >= t-1, forces that common coefficient to zero. Selected long coordinates only absorb p-multiples and contribute no extra p m_j. These exhaust the summand types and give B_i plus the single binary vector z_i.

5. **The quotient formulas retain the marked-image equality.** If K meets R=pM trivially, the preimage of the quotient socle mark is M[p], giving (5.1). If K is contained in R, choosing g with pg=v gives preimage M[p]+<g>; its extra coset lies in p^iE+K exactly through the minimum first height h_*, giving (5.2). For w_ij, the preimages of the two intersected quotient spaces are A_i+K and C_j(R). The kernel on C_j(R) is K exactly when K is contained in R, yielding (5.3) with the stated subtraction. This step is essential: it computes the intersection of the images, not merely an ordinary intersection before quotienting.

6. **No characteristic-dependent rank enters.** After removing coordinate subspaces, every relevant space is spanned by at most two binary vectors. Two distinct nonzero binary vectors have an integral 2-by-2 minor equal to 1 or -1: choose a coordinate in the support difference and a coordinate in the other nonempty support (for nested supports, use a shared coordinate). Equal supports give equal vectors. Thus their span dimension is independent of the field, including F_2. The supplied Lean declarations correctly formalize this unit-minor lemma and its coordinate-deletion version. I independently recompiled LowSquareOrder15.lean with --error=hasSorry and -DwarningAsError=true; it passed, with only propext, Classical.choice and Quot.sound reported.

7. **The cover graph suffices.** The line list is exhaustive, the quotient formulas reconstruct a unique classical label, and each edge raises subgroup rank by one. The finite poset order is therefore exactly the transitive closure of these prime-independent covers.

## Independent finite corroboration

I implemented a separate literal element enumerator for quotient pairs and compared its group-theoretic height invariants and quotient cyclic type with the manuscript's coordinate formulas:

| Check family | Comparisons |
|---|---:|
| Random 1–2 summand inputs, p=2,3,5 | 146 |
| Exhaustive 1–2 summand inputs in the stated small range, p=2,3 | 580 |
| Random 3 summand inputs, p=2,3 | 206 |
| **Total** | **932** |

Every comparison passed.

I also independently enumerated every subgroup and every automorphism of R_3 direct-sum R_2. Every endomorphism has the form (x,y) -> (a x + p b y, c x + d y), with a and d units modulo p for automorphisms; this gives a complete automorphism enumeration. Results:

| Prime | Group order | Subgroups | Automorphisms | Orbit classes | Covers | Rank counts |
|---|---:|---:|---:|---:|---:|---|
| 2 | 32 | 22 | 128 | 12 | 17 | 1,2,3,3,2,1 |
| 3 | 243 | 36 | 8,748 | 12 | 17 | 1,2,3,3,2,1 |

An exact backtracking isomorphism test found the directed cover graphs rank-preservingly isomorphic. These computations corroborate the proof in one ambient group and a broad set of quotient instances; they do not prove the all-a theorem.

The reproducible audit harness is independent-review-agent140.py in the same sims directory. It uses only the Python standard library and imports the author's cover-formula implementation for comparison; its literal subgroup and quotient enumerators are separate.

## Remaining checks and limits

- The classical picket/bipicket decomposition is an external theorem dependency. This review checked its use and the reconstruction formulas, but does not replace a source-level audit of the cited classification theorem.
- The mathematical proof is accepted here; external novelty/priority is not. In particular, do not claim first proof of a broader Ballal-Halder question.
- A second independent persistent identity must review the same proof revision before internal verification. Any revision affecting Sections 2–6 requires renewed review.
- The result is a family classification and does not resolve the unrestricted cross-prime orbit-poset isomorphism problem.

**Recommendation:** retain the author-level theorem and current candidate status; request a second review focused especially on the summand-by-summand derivation of A_i and the universal marked-epimorphism cover factorization.