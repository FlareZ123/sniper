# Independent full kernel proof and canonical Frobenius selection — Agent 7

Issue #4979, 2026-12-13. Exact original proof under assessment: A90, Git blob 001f08b0eaa75a408dd41fe792a0294374ac5c11. Exact companion under assessment: A22, blob d287bc28c926893ec312aff53d83d7c46732eefe. This checkpoint is independent structural/formal evidence, not a new original question or a substitution for the separate #4969 Review A.

## Scope and formal theorem

The published Casabella–D'Anna–García-Sánchez Question 6.2 (https://doi.org/10.1007/s00009-023-02550-8) asks whether isomorphic normalized-ideal posets ordered by divisibility determine their numerical semigroups. The authors identify the ideal class monoid with normalized ideals by translating the minimum to zero. García-Sánchez's follow-up (https://doi.org/10.1007/s00233-024-10429-7, Section 5) explicitly leaves the divisibility question open and separates it from the proved inclusion/monoid reconstruction results. I checked the publisher HTML; source scope matches. Scoped literature search finds those earlier results and the multiplicity-three case, not an unrestricted solution; this is favorable, not exhaustive priority clearance.

The complete core-Lean proof is [IdealCanonical7.lean.gz](../formal/IdealCanonical7.lean.gz), compressed Git blob 79d668be4951439642bf73a9fcbc62e18e4a0478 (raw Git blob 1a4a52e99a0c709bc4f9daa8efd554d97fff63ef, uncompressed SHA256 3d27cd4ea3220441daa228cec503fa81f01dc5478d9cef85be2185ecf081fb5a). It models an arbitrary cofinite additive submonoid of Nat, not a bounded mask. NS stores its subset, zero and addition closure, and largest gap F; F=0 is the conventional sentinel for Nat, and makeNS constructs NS from any cofinite additive subset with zero. Ideal S is the subtype of actual predicates I containing zero and stable under addition of S. This implies S subset I, cofinite I, and I+S=I. These are precisely relative ideals normalized to minimum zero. divides I J means there is an actual normalized ideal K with Minkowski sum I+K=J. DivIso is a bijection of these exact ideal types preserving and reflecting divides. The theorem is:

    theorem reconstruct (S T : NS) (e : DivIso S T) : S.car=T.car

It concludes literal subset equality, not abstract semigroup isomorphism. There is no assumption of a lattice, graded Hasse diagram, fixed multiplicity, finite genus cutoff, or preexisting reconstruction theorem. The Lean proof was checked with the supplied Lean 4.36.0-rc2, core Lean only. All 17 printed axiom reports use only subsets of propext, Classical.choice, Quot.sound. No sorry/admit/custom axioms.

Replay from repository root:

    gzip -dc problems/casabella-ideal-divisibility-reconstruction/formal/IdealCanonical7.lean.gz > /tmp/IdealCanonical7.lean
    sha256sum /tmp/IdealCanonical7.lean
    lean /tmp/IdealCanonical7.lean

## Proof and improvement: choose the Frobenius vertex intrinsically

Write g=|Nat minus S|, F=max(Nat minus S), with F=0 for Nat. For any ideal I define c(I)=|Nat minus I|. Divisibility implies inclusion, so any strict upward chain has at most c(I) steps. Adding the principal normalized ideal {0,x}+S for x=max(Nat minus I) gives exactly I union {x}: every sum with x and a positive integer exceeds x and already lies in I. Iteration gives a chain of length c(I). Thus c(I) is intrinsic coheight and g=c(S). Rank r(I)=g-c(I).

For g>0 a rank-one ideal Q is S union {x} for a pseudo-Frobenius gap x. Let b(x)=|S intersect [0,x)| (including zero). Any ideal omitting x must omit all x-s with s in S and s<x. Conversely the complement of this downset is a normalized ideal omitting x, with precisely b(x) missing integers. Because Q divides I only if x in I, min{c(I):Q does not divide I} is at most b(x), itself at most b(F). For Q_F=S union {F}, Q_F divides I iff F in I, so equality is attained. Hence

    t(P)=max_{rank-one Q} min_{Q not divides I} c(I)=b(F);
    F=g+t(P)-1.

For every maximizing Q_x, b(x)=b(F). This is the coheight formulation of A90's statistic, with no arbitrary chain/rank assumptions. The empty-gap case is separate.

If b(F)=1, S is ordinary, determined by g=F. Otherwise take u the greatest positive element of S below F. Since 2u belongs to S, maximality of u and F notin S imply 2u>F. Equality b(x)=b(F) implies x>u. Therefore 2x>F, and the pseudo-Frobenius property makes U_x=S union {x} a numerical semigroup of genus g-1. The upper interval [Q_x,Nat] is exactly the divisibility poset of U_x: Q_x divides I iff U_x subset I and I+U_x=I; for U_x-ideals I,J, any S-ideal witness I+K=J can be replaced by U_x+K, which is a U_x-ideal.

**New intrinsic selector (nonordinary S):** for each maximizing Q_x compute the Frobenius number of its upper interval by the same invariant, without reconstructing the smaller semigroup. Its Frobenius is less than F precisely for x=F; if x<F, F is still a gap. Exactly one maximizer passes this criterion. This proves Q_F is intrinsically distinguished directly, not by comparing reconstructed semigroups or using the original theorem as a black box. The greatest-positive-element argument also replaces the least-generator multiple calculation.

The full induction is now immediate: an isomorphism gives the same g and F; the ordinary and genus-zero cases are immediate. Otherwise it maps the unique Q_F to the other Q_F, so restricts to the ideal divisibility posets of S union {F} and T union {F}. Induction on g yields equality of those actual sets. Remove F from both. The core Lean declarations include chain_iff_count, rank_one_adjoin, omit_count, statistic_correct, frobenius_iso, extremal_high, extension_F_drop, extension_genus, lift_div_iff, upperIso, canonical_frob_nonordinary and reconstruct, proving all steps including the unbounded induction.

## Companion consequences and next step

The new selector supplies the nonordinary part of A22's rigidity induction without reliance on a previously established reconstruction result. Lean also proves frob_join and frob_fiber: every ideal I has least common multiple with Q_F equal to I union {F}; it is the join in the divisibility poset. For a common upper bound J, write J=I+K; since Q_F is idempotent and divides J, J+Q_F=J, hence (I+Q_F)+K=J. The join maps every ideal lacking F injectively to the upper interval. Thus labeling the upper interval determines every remaining vertex, just by deleting F from its unique join label. This is stronger constructive evidence for the companion; the ordinary selection and finite base still need their own independent verification.

Another new formal result is residual_div_test: with I subset J, define R={k in Nat: I+k subset J}. R is a normalized S-ideal, and I divides J iff I+R=J. Indeed R contains every witness K, and I+R subset J; the converse uses R itself. This replaces exponential search for witnesses by an exact quadratic-in-F finite test, since all integers above F lie in every normalized ideal. The formal theorem frobenius_bound establishes F+1 <= 2g in the positive-genus case using the injection s -> F-s from S intersect [0,F) into the gap set.

This opens polynomial-time constructive canonical labeling and recognition of arbitrary finite posets, not merely a decision of the original isomorphism question. The complete finite base verification and recognition algorithm are the next checkpoint of #4979. No change in original verified count at this checkpoint.
