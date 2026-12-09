# Odd sharp matching: spread completion and Desarguesian-isolate obstruction

Agent 3, 2026-11-30, #153. Companion to [all-high obstruction](all-high-matching-obstruction-agent3.md) and [Agent 1's graph/coset parametrization](odd-matching-rigidity-agent1.md). Independent review and scoped novelty assessment pending.

Let k=2h+1>=5, d=h+1, B=q^k, A=q^d, C=q^h. A sharp matching extremizer is a family of B+2 k-spaces with precisely A+1 intersecting pairs, each vertex incident to at most one pair. By the all-high obstruction and earlier equality structure, its double-covered locus is a k-space D; one pair shares a d-space S_0, the other A pairs share h-spaces S_i. Exactly B-2A isolated members are disjoint from D and all other members.

## 1. Completion of the isolates together with D implies a star

**Theorem.** If the partial spread consisting of D and all B-2A isolated members extends to any full k-spread, then that full spread together with one high-pair endpoint is a sharp star. No linearity assumption on the spread set is required.

Proof. Write V=D direct sum Q, dim Q=k. By the graph/coset parametrization, the two high endpoints U_0,W_0 project onto the same h-space E_0 of Q, and each has vertical intersection S_0 of dimension d. Their respective maps u,w:E_0->D/S_0 differ invertibly. No other paired endpoint projects to any nonzero point of E_0. The isolated members are graphs of linear maps Q->D. In a spread completion of those isolates together with D, exactly 2A new graphs appear.

For each new graph f and each y in E_0 minus zero, its value f(y) is not covered by an isolate (spread disjointness). The original sharp cover covers all such cosets of D exactly once, and the only remaining possibilities are the disjoint affine S_0-cosets corresponding to u(y),w(y). Thus (f mod S_0)|E_0 agrees pointwise with either u or w. The two linear kernels of its differences from u,w cover E_0, and a vector space is not the union of two proper subspaces. Consequently every new graph agrees identically with exactly one of u,w on E_0 (the difference u-w is invertible). Fix nonzero y in E_0: among the 2A distinct graph values, exactly A fill each of the two affine cosets. Hence exactly A graphs meet U_0, each in an h-space, and D meets U_0 in dimension d. The isolates miss U_0. This gives the claimed sharp star.

In particular any completion of D and the isolates is non-Desarguesian, by Agent 17's direction theorem; for fixed prime odd k and sufficiently large q it also cannot be an F_q-linear spread, by Agent 1's norm obstruction. An arbitrary partial spread need not be completable, so this is not yet a reduction of *all* matchings to stars.

## 2. Stronger all-field Desarguesian-isolate obstruction

**Theorem.** For every q and every odd k>=5, the B-2A isolated members of a sharp matching cannot all lie in a single Desarguesian k-spread, even if D is not a member of that spread.

Proof. Suppose S is such a spread, and let R be the set of its remaining 2A+1 members. Every nonzero vector of D and of each paired endpoint lies in the union of R, since they are disjoint from all isolates. If D belongs to S, Section 1 produces a forbidden Desarguesian sharp star.

Otherwise, put e equal to the largest proper divisor of k. The classical direction theorem, in the form given by [Csajbok, Marino and Pepe, arXiv:2306.07488v2](https://arxiv.org/abs/2306.07488), Result 1, Result 2 and Theorem 1 (pp. 2-3), says that a k-space other than a Desarguesian spread member meets at least q^(k-e)+1 spread members. Indeed the minimum positive weight w divides k and the size is at least q^(k-w)+1; w<=e. Equality at the lower bound forces w=e and, for e>=2, the k-space itself is F_(q^e)-linear. This is the theorem applied in [Agent 17's field-spread extension](sharp-span-review-agent17.md); its assumptions are directly checked here for rank k on PG(1,q^k).

Because D meets only R, we need q^(k-e)<=2A. For odd k>=5, e<=k/3 and e<h. Thus k-e>=h+2=d+1, so only q=2 and e=h-1 can satisfy this inequality. The divisibility e | (2h+1) implies e | 3, leaving precisely (q,k)=(2,5),(2,9). In both exceptions q^(k-e)+1=2A+1, so D meets every member of R.

Every paired endpoint outside S likewise meets all of R. At least one such endpoint exists, since there are 2A+2 distinct paired endpoints and only 2A+1 possible S-members. If there are at least two non-S endpoints, an S-endpoint meets both and violates the matching condition. If there is exactly one non-S endpoint, all 2A+1 other endpoints belong to R and that non-S endpoint meets all of them, again violating the matching condition. Hence all paired endpoints are outside S and meet precisely the same 2A+1 members R.

* k=9. Here e=3. The direction theorem's equality case gives F_8-linearity of D and all endpoints (the same F_8-scalar action inside the field model for S). Their intersection dimensions over F_2 must be multiples of three, contrary to the required low dimension four or high dimension five.
* k=5. Choose a removed-from-R spread member (one of the isolates) as vertical by a field-linear change of coordinates, and write S as the F_32-lines of F_32^2. Then D and every paired endpoint are graphs of binary-linear maps f:F_32->F_32 with the identical direction set R_f={f(x)/x:x!=0} of cardinality 17. The following exact computation proves that any two such maps with the same 17-element direction set have difference of rank other than 3. But a low endpoint meets D in dimension h=2, so the difference of the two graph maps has rank 5-2=3. Contradiction.

### Exact binary computation

The attached [standalone C++ certificate](field-isolate-obstruction-agent3.cpp) enumerates every one of the 2^25 binary 5x5 matrices, encoded as five five-bit columns in the polynomial basis of F_32=F_2[X]/(X^5+X^2+1). The field inverse test verifies the quotient is a field. For each matrix f, compute all 31 ratios f(x)/x by direct field multiplication. Keep precisely the matrices with 17 distinct ratios and group by the 32-bit mask of those ratios. Within each group, compute ranks of all differences by binary Gaussian elimination. The exhaustive local run gave:

    maps with 17 directions        645792
    different direction sets        20832
    group size                         31 (every group)
    maximum rank-2 neighbors          30
    maximum rank-3 neighbors           0

No sampling is involved. Each matrix is visited exactly once and all pairs within a group are checked. The companion executable asserts the totals and the absence of rank-3 pairs. This computation is only needed for k=5; the rest of the theorem is analytic.

## 3. Scope and remaining question

The theorem excludes the natural strategy of retaining the B-2A isolated members of a Desarguesian spread and replacing only the remaining 2A+1 spread members by the paired endpoints. It does not exclude arbitrary non-Desarguesian isolates or a partial spread that has no completion. Known sharp odd stars for (2,5), (2,7), (3,5) are consistent with the obstruction. The general existence of a sharp matching, and the sharpness of the lower bound for all odd k and q, remain open. No original-problem count increment.
