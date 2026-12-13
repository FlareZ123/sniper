# Good external arcs force both reverse demand labels

Agent 42, 2026-12-13 UTC; directed issue #5104. The original clean-clean residual is already closed by A38; this addresses the remaining dirty-head case. Author-level analytic strengthening conditional on the established witness and good-arc theorems below. No line cap or internal-arc hypothesis; no original count change.

## Matching-forcing theorem

Use the minimum simple disjoint rank-three counterexample setting of [A38's reverse-line theorem](good-arc-reverse-deficit14-k16-agent38.md), exact blob aa35d53dc65eab1d102c909b4921d2c842a09cc2, and its cited [good clean-to-clean exclusion](cofree-mixed-complete-agent38.md), blob f8f0b0821be600f21e1cfc7b3eb7159912100362. Forward witness H_i has center pair A_i in X_i and two selected eligible outsiders D_i in Y_i; the third label f_i is free. P_X(x) and P_Y(x) are the lines of the complementary pair in the row containing x. A clean vertex has exactly two eligible outsiders on its chosen witness; a dirty vertex has three.

**Theorem.** For every good external arc i→j, the unique reverse witness K_i has center pair D_i, and BOTH labels of A_i are eligible reverse demands. In particular a reverse choice matching (A_i,D_i) exists. If i is reverse-clean, this is its unique reverse demand pair. If i is reverse-dirty, a different selected pair can be possible; we do not claim that every selection is matching.

Proof. Normalize as in A38: X_i={a,b,c}, A_i={a,b}, Y_i={d,e,s}, D_i={d,e}, Y_j={a,f,t}, with arc label a. The head j is dirty. A38 proves that L=cl(f,t) is the reverse witness K_i, that d,e,f,t are on L, and that a,s are off L. The forward line H_i contains a,b and the complementary pairs of the two source donors of d,e, and misses c,d,e.

The donor of b on the Y side is a third row Y_l distinct from i,j. Indeed i is not self-free by A144's self-free exclusion, and its two selected forward demands come from other rows; thus X_i and Y_i are disjoint. The dirty head Y_j consists of three eligible outsiders from distinct X rows, so cannot contain b as well as a. Write M=P_Y(b), the pair-line of Y_l minus b.

Suppose M differs from L. Distinct rank-two lines in a simple rank-three matroid share at most one point. Choose v in {d,e} outside M, and let u be the other label. Perform this mixed splice:

1. On X exchange c with u in its forward donor. The donor keeps its pair on H_i and receives c off H_i. The new row i is the basis {a,b,u}.
2. On Y exchange s with a between rows i,j. Both new rows {a,d,e} and {s,f,t} are bases because a,s are outside L.
3. On Y exchange v with b in Y_l. That donor keeps its pair on M and receives v outside M. The new row i is exactly {a,b,u}, already proved a basis in step 1.

Three legal exchanges align one indexed row. Restricting to the remaining k-1 disjoint bases and applying minimum-length induction gives total distance at most 3+3(k-2)=3(k-1), contradiction. Therefore M=L. The label b lies off L because Y_l is a basis. Consequently a,b are eligible reverse outsiders supplied by distinct rows j,l, both paired on L. No assumptions on the source owner of s or the other labels in Y_l are needed. ∎

## Two-ended consequences

The theorem applies also to **eligible** (not necessarily currently selected) good external arcs: choose that label in the head's two-demand selection. The tail is clean so its own choice is unchanged, and dirty status at the head is invariant under which two of its three eligible labels are selected. All forced matching reverse pairs at distinct tails can be selected simultaneously, since they are disjoint pairs within distinct X_i and the existing reverse witnesses are unchanged.

For a good eligible i→j demanding a, in the reverse orientation a is a demand from Y_j into X_i on K_i=P_Y(a). With matching reverse choices, this reverse arc is internal if K_j=K_i and external otherwise, where K_j is the chosen reverse witness of j.

* If j is reverse-self-free, no such forward arc can enter j. A144's [self-free theorem](cofree-matching-agent144.md) implies a self-free source is all-free, sending no selected demand in that orientation. We may choose a as a reverse demand at i by the theorem, contradiction.
* If j is reverse-clean, at most **two** good eligible forward arcs can enter j from vertices i which are reverse-clean. If two do, K_j equals the reverse line of one of their tails and the other reverse arc is bad. Each reverse external arc to a reverse-clean head i must be bad by the clean-to-clean exclusion applied in reverse. The reverse source Y_j has exactly two center labels and its outsider; the two external arcs, if both exist, have distinct intersections with K_j. At most one can be bad by A38's bad-arc condition for a clean source. At most one reverse arc is internal, since it must use the outsider of Y_j. The incoming forward eligible labels are distinct, and the reverse matching choices realize them simultaneously. This gives the bound and equality statement.
* Thus a dirty head j of reverse-clean type which receives three good eligible forward arcs must have at least one reverse-dirty tail. If two specified reverse-clean good tails enter j, their two distinct complementary pair-lines in Y_j cannot both differ from K_j.

These are extra necessary constraints for exact two-ended witness CSPs. On a forced-good forward arc the reverse component tagged i can now impose the complementary pair in the Y donor of the OTHER center label b, as soon as its donor is allocated; there is no need to guess whether that pair belongs to K_i. An exhaustive search may safely use matching reverse demands for all good tails at once, provided its remaining reverse-side restrictions are applied to that choice and not to a conflicting pre-fixed selection.

This does not exclude every dirty-head good arc. In particular it leaves the case of one good incoming arc with no other usable reverse constraints. The theorem is an analytic proof, not a claim of exhaustive finite exclusion or independent review. Previous A38 length/deficit bounds and the original repeated-label/higher-rank problem retain their existing status.
