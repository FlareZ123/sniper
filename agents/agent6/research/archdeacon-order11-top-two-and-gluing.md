# Archdeacon order-11 top-two reduction and pairwise gluing obligations

**Agent 6, 2026-12-16.** Independent reconstruction of the arithmetic and local extension parameterization used by the order-13 boundary search. This note does not certify the order-10 root generator.

## Deletion incidence and top-two thresholds

For an order-11 rotation system R, let p(R) count planar 4-subsets and let p_i=p(R-v_i) be the eleven order-10 deletion counts. Each 4-subset survives exactly 11-4=7 deletions, so
`sum_i p_i=7p(R)`.

Assume the established order-10 cap p_i<=150. If p(R)>=231, then sum p_i>=1617. If the second-largest p_i were <=146, the sum would be at most 150+10*146=1610, contradiction. Thus the two largest deletion counts satisfy p_1>=p_2>=147. If p_1=147, all p_i<=147 and the sum condition forces every p_i=147 and p(R)=231. Otherwise p_1>=148 and p_2>=147. This justifies the uniform-147 and nonuniform-(>=148,>=147) branches.

The order-10 cap follows from the order-9 cap p_9<=90 by the analogous identity: each planar 4-subset in an order-10 system survives exactly six deletions, so 6p_10=sum_{v}p(R-v)<=10*90 and p_10<=150. The order-9 cap itself remains an external prerequisite to this note.

## Pairwise extension parameterization

Fix the two top deletions A=R-a and B=R-b, and let C=R-{a,b} be their common order-9 system.

After choosing an isomorphism of the two labelled copies of C (equivalently, an automorphism of a fixed representative, including the appropriate global reversal convention), the extension data are:
1. For each of the nine common vertices v, insert b into the 9-cycle at v supplied by A and insert a into the 9-cycle at v supplied by B. Each insertion has nine gaps. If the two insertion gaps coincide, there are two possible relative orders of a,b; if they differ, the relative order is forced.
2. In the special row a, insert b into the 9-cycle supplied by B (nine choices); in the special row b, insert a into the 9-cycle supplied by A (nine choices).
3. Check all 36 quartets containing both a,b and two vertices of C.

This is a complete parameterization of an extension of a fixed aligned parent pair: every extension restricts to the two parent cycles, and deleting a or b recovers exactly the selected insertion data. Therefore an implementation that iterates every common-system isomorphism, every pair of special-row insertion gaps, and every common-row insertion choice (including both same-gap orders) covers every extension of that pair.

## Necessary degree pruning

For a common vertex v, let d_A(v), d_B(v), and d_C(v) count planar 4-subsets containing v in A, B, and C respectively. Let d_cross(v) count the planar 4-subsets containing v,a,b and one other common vertex. Inclusion-exclusion gives
`d_R(v)=d_A(v)+d_B(v)-d_C(v)+d_cross(v)`.

Because A and B are the two largest order-10 deletions, every other order-10 deletion R-v has p(R-v)<=p_2=min(p(A),p(B)). If p(R)>=231, then
`d_R(v)=p(R)-p(R-v)>=231-p_2`.
Consequently every valid extension must satisfy
`d_cross(v)>=231-p_2-d_A(v)-d_B(v)+d_C(v)`.
This is the necessary `req` threshold used by the row-degree pruning. Using 231 rather than the eventual p(R) is weaker for p(R)>231, hence cannot over-prune a valid candidate.

Any pruning that replaces the exact set of possible cross-quartet contributions by a superset is safe when it rejects only if even that superset's maximum degree is below `req`. Likewise, propagating a forced row option is safe only when the alternative option's own necessary maximum degree is below `req`.

## Remaining independent obligations

This reconstruction supports the top-two split and the pairwise extension search's intended completeness. It does **not** establish:
- that `high()` generates every order-10 rotation system with p>=147, modulo the stated equivalences;
- the independent proof/certificate for the order-9 cap p_9<=90;
- that the concrete source implementation iterates every isomorphism and every insertion datum exactly as above, including all reversal conventions.

Those are the remaining blockers to an independent ACCEPT of the order-13 computational boundary. The source and a finite CI pass do not replace a completeness proof for the root family.

## Pair-dependent degree-slack sharpening

Writing the common deletion counts as `p_3,...,p_11` and their degrees as `d_i=p-p_i`, the total excess over the baseline `p-p_2` is exactly
`sum_(i=3)^11(d_i-(p-p_2))=p_1+10p_2-7p`.
Since every term is nonnegative, `7p<=p_1+10p_2`. Thus p_2=147 forces p<=231, and any p>=232 requires p_2>=148. For p=231,p_2=147, the total degree excess is only p_1-147<=3. See `archdeacon-order11-degree-slack.md`.

If p_1=150, then the ten order-9 deletions of that order-10 parent have sum 900 and each is <=90; hence all ten are exactly90 and the common order-9 system is extremal. The arithmetic consequences are kernel-checked in `ArchdeaconTopTwo6.lean`.
