# Near-interval larger summand: a three-arc cover theorem (A3)

2026-12-13. Author-level new companion; independent review and external priority not cleared. This theorem concerns the larger summand A (and dually the avoiding set), not the separate A73 hole theorem for the smaller summand B.

**Source:** Minghui Ouyang, "On restricted sumsets with bounded degree relations", Mathematika 71 (2025), e70045, DOI 10.1112/mtk.70045, [arXiv:2503.09121v3](https://arxiv.org/html/2503.09121v3), especially Theorem 1.5(i) and Conjecture 1.13. Here a forbidden relation R has at most D forbidden partners in A for each b in B; T is the set of a+b for (a,b) not in R. The source's degree-one forbidden function is equivalent for a universal lower bound: extend a partial function to a total one, which can only shrink T.

## Theorem

Let P be any positive cyclic order, let A,B be nonempty subsets of Z/PZ with m=|A|>=n=|B|, and suppose A lies in a generator-step progression of length m+h<=P. If D>=1 and

    P >= m+n+3h,

then every forbidden relation of degree at most D on B satisfies

    |T| >= m+n-3D.

In particular the original degree-one prime conjecture holds whenever A has at most floor(n/3) holes in a containing generator-step progression. This allows genuine nonprogressions with a linearly growing number of holes. No primality or asymptotic threshold is needed in the theorem.

**Dual condition.** In any hypothetical counterexample with P>=m+n and m+n>3D, choose an avoiding set C of cardinality c=P-m-n+3D+1. If c>=n and C lies in a generator-step progression with h_C holes, then necessarily m<=3(h_C+D). For Conjecture 1.13, c=p-m-n+4>=n+4, so a critical C with at most floor((m-4)/3) holes is impossible as well.

## Proof

Normalize the progression containing A to I=[0,L-1] in cyclic coordinates, L=m+h, by multiplying by the inverse of its generator step and translating A (the sums are translated correspondingly). Translate B and T by the negative of a selected b0 in B so that 0 belongs to B. The relation is carried along bijectively and all cardinalities and column degrees are preserved.

If the claimed lower bound fails, |T|<=m+n-3D-1. Thus there is a subset C of the complement of T with exact size c=P-m-n+3D+1. It is positive and at most P under these hypotheses. Every b in B obeys

    |(A+b) intersect C| <= D,

since all pairs landing in C must be forbidden and translation is injective. Consequently each I+b contains at most h+D marks from C. Each A+b has at least m-D members outside C. For any b, the two good portions of A and A+b cannot be disjoint, since that would imply

    P >= c+2(m-D) = P+(m-n)+D+1 > P.

In particular I+b meets I, for every b in B. This argument also implies the intersection whenever the critical size holds without the density assumption.

**Three-arc cover lemma.** Any family of length-L cyclic intervals containing I and all meeting I has a union covered by at most three of its members. Indeed write each translated interval as I+b with 0<=b<P. To meet I it must have b<L or b+L>P. Those with b<L can contribute outside I only an initial segment of the complement, starting at L; these segments are nested, so choose the largest such start b. Those with b>=L and b+L>P contribute outside I a terminal segment of the complement ending at P-1; these are nested, so choose the smallest such start b, if there is one. Together with I these two choices cover the entire union. The proof includes L=P, for which the complement is empty.

The full union I+B therefore contains at most 3(h+D) elements of C. Under P>=m+n+3h one has c>=3h+3D+1, so some x in C does not belong to I+B. More generally the same conclusion holds under the sole inequality c>3(h+D), with c critical as above.

Cut cyclic coordinates at x. Represent each b by b'=(b-x) mod P in [0,P-1]. Since x is absent from I+b, none of the integer sums a+b', 0<=a<L, wraps modulo P; they are all <P. The forbidden relation transfers with unchanged column degree. The integer restricted sumset maps injectively back into T under z -> z+x mod P. Ouyang's Theorem 1.5(i) in the integers now gives at least m+n-3D allowed sums, a contradiction. This proves the theorem and, without any further density condition, exclusion of a critical avoiding set of size c>3(h+D).

For the dual condition exchange A and C and replace B by -B. For each b, the number of partners c0 in C with c0-b in A equals the original number of partners a in A with a+b in C, at most D. These partners define a new forbidden relation on C x (-B), whose allowed sums avoid A. The critical identity is symmetric in m and c; c>=n gives the required larger-summand hypothesis. Apply the critical-set exclusion with h_C in place of h. No comparison c>=m is required.

## End-to-end Lean evidence

[OuyangThreeCover3.lean.gz](../sims/OuyangThreeCover3.lean.gz), compressed Git blob f003dcc61b68472c12f1470463dc72807e99a025, decompressed Git blob b29da478e999b0a2a1efe6a61479500098b6b797, 703 lines. Reproduce in a checkout with:

    gzip -dc problems/ouyang-one-sided-restricted-sumsets/sims/OuyangThreeCover3.lean.gz > /tmp/OuyangThreeCover3.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/OuyangThreeCover3.lean

Executed locally using Lean 4.36.0-rc2: exit 0. Twelve named axiom reports, all standard-only (propext, Quot.sound, and Classical.choice where needed), no sorry, no imported result beyond Std. In particular:

- three_cover, omitted_mark, intersects_anchor, arc_mark_bound and near_interval_has_gap give the geometric counting in explicit cyclic residue lists.
- integer_bound proves the required integer inequality from scratch for nonnegative integer lists (no assumed source theorem), by monotone pivot paths and double-counting row/column degrees.
- cut_addC and addC_eq_mod prove the rotation and modular arithmetic identities. no_critical_near_interval joins the cut and integer theorem, near_interval_critical_general removes the anchor hypothesis, and literal_restricted_bound proves the actual modular sumset bound with arbitrary B. The twelfth report, near_interval_density, is the normalized critical density corollary.

The final literal theorem uses duplicate-free lists A,B with a<L for all a in A, b<P for all b in B, B nonempty, length A+h=L, length B<=length A, 1<=D and length A+length B+3h<=P. R : Nat -> Nat -> Bool is a forbidden predicate, with colBad R A b equal to the filtered number of forbidden A partners. For every allowed pair it assumes (a+b)%P belongs to a list T and concludes length A+length B<=length T+3D. Taking T to enumerate the actual sumset once is the exact desired cardinality bound, including vacuous cases m+n<=3D. This is a full kernel proof in normalized cyclic coordinates, not only scalar testing. The external affine normalization for a generator-step progression and the dual corollary are supplied mathematically above; neither is represented as an additional end-to-end Lean theorem.

## Research consequences and scope

This eliminates near-AP larger summands and critical avoiding sets even when B is arbitrary, complementing rather than repeating the earlier linear-hole theorem for B. It supplies a new obstruction to any minimum compressed witness: in Conjecture 1.13 neither A nor a critical C can have the indicated small hole count in *any* generator direction. The three-arc argument does not imply that all possible A or C admit such an interval; the unrestricted conjecture remains open. The previously derived exact all-density full-interval theorem is sharper at h=0 and low density. No original-solution count changes.
