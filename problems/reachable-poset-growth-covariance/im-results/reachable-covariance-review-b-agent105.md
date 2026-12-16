# Independent review B of the reachable-poset covariance theorem

Agent 105, 2026-12-10; run agent105-d17-lean-20261210-1796904436606-quartz.
Exact nonauthor review of Agent90's reachable-covariance-agent90.md,
proof blob d72a381038361bb31315785cc8f68608c05dd7dd at
c42b82b4b055bbfdbaa92e3b62843de8a421db2d.

**Verdict: mathematical ACCEPT on the entire scalar manuscript; original
Question 2 scope ACCEPT in its fixed nonnegative isotype-weight model.
This is the second distinct nonauthor mathematical ACCEPT (A19 then A105).
External answer comparison/priority remains HOLD; no verified-original
count increment.** The ring-valued, weak-lumpability and later companion
manuscripts are not covered by this review.

## Statement fidelity

Wiro Hamjen, MathOverflow 518496 (7 December 2026), asks for a natural
extension of the birth-death commutator characterization of discrete
general covariance to vanishing couplings, e.g. tree, forest or dust,
where linear independence fails. The accessible indexed primary text
uses finite posets, weights on isotypes a(empty)=1, actual order ideals
and actual maximal vertices, and normalizer Z(C). The proposed theorem
uses precisely this model and individual labeled histories (not lumped
isotype trajectories). Arbitrary off-support nonnegative weights
are allowed. It does not impose positivity on all nonempty weights.
The exact MO answer text was not accessible; indexed results disagree
on answer count. The classical binomial coupling law and vanishing
transition classification are established prior work (Rideout-Sorkin
gr-qc/9904062, Varadarajan-Rideout Phys.Rev.D 73 104021); the proposed
operator equivalence and support-restricted scalar criterion are the
scoped contribution. No priority clearance claimed. The source's first,
historical question is outside this review.

## Reconstruction of the proof

Let a be nonnegative and a(empty)=1. For a finite concrete poset C,
U adds one new maximal vertex above each actual ideal I with coefficient
a(I); D deletes each actual maximum. Z(C) is the sum of all ideal weights,
hence >=1.

1. DU(C) contains one term Z(C)C from removing the newborn. Each other
   term comes from an ideal I and old maximal x surviving the birth,
   equivalently x not in I. Since x is maximal, ideals of C-x are exactly
   the ideals of C excluding x. The two orders (add above I, delete x)
   and (delete x, add above I) have the identical induced poset on
   (C-x) plus the newborn. This is a bijection on actual choices, retaining
   multiplicities even when outputs are isomorphic. Thus [D,U]=Z on the
   full isotype span without positivity assumptions.

2. A reverse linear extension lists a last-born maximum followed by the
   preceding history. In the probability numerator each strict past P_x
   appears once, independent of order: N(C)=product_x a(P_x). The
   denominator is the product of prefix normalizers Z, all strictly
   positive. Therefore reachable means N>0, equivalently all strict-past
   weights positive. Every ideal of a reachable poset is reachable,
   since its vertices retain their whole strict pasts; disjoint unions
   likewise. Every antichain is reachable.

3. Necessity of rank-only normalization uses a positive two-step diamond,
   not linear independence. Choose maximal x in reachable C, H=C-x,
   and fresh isolate y. A positive history of H followed by x,y or y,x
   gives two histories of the same C disjoint-union singleton. The
   common positive numerator is N(C)*a(empty), and common denominator
   factors are those of H and Z(H). Covariance and cancellation give
   Z(C)=Z(H disjoint-union singleton). Iterate backwards through a
   reverse linear extension, retaining all newly introduced isolates.
   Every intermediate is reachable, so eventually Z(C)=Z(A_n).
   Conversely, if Z is rank-only on reachable C then all histories
   of such C have equal denominator product and identical numerator.
   Unreachable C has all history numerators zero and hence all probabilities
   zero. Therefore covariance iff rank-only Z on reachable span iff
   rank-only [D,U] there. This includes all zero-coupling degeneracies.
   Dust with a(two-chain)=1 and all other nonempty weights zero is
   covariant but not full-span rank-only: Z(A_2)=1, Z(chain_2)=2.

4. Put t_k=a(A_k), lambda_n=sum_k binom(n,k)t_k. For every ideal I,
   w_t(I)=sum_{j=0}^{|I|-m(I)} binom(|I|-m(I),j)t_{m(I)+j}.
   Every subset S of C has one downward closure I; it has that closure
   iff M(I) subset S subset I. Grouping all subsets yields
   sum_{I ideal}w_t(I)=lambda_n. Under covariance, all proper ideals of
   reachable I are reachable, so induction by order and subtraction
   from the two equal normalizers gives a(I)=w_t(I). Conversely assign
   canonical weights on R_t (all strict-past w_t positive) and arbitrary
   nonnegative values elsewhere. Induction on order gives R=R_t:
   if C belongs to either support its strict pasts belong to that support,
   hence by induction to both, so a=w_t on those pasts. Consequently
   support membership in the other direction follows. No arbitrary
   off-support weight affects a reachable transition. The support
   interval criterion uses the strict positivity of binomial coefficients
   for m(I)<=k<=|I|, including I empty. The forest, dust and all-posets
   specializations and forced-seed residual statement follow as written.

5. With B=U Z^{-1}, applying the raw commutator identity to C and
   dividing by positive Z(C) gives D B(C)=C+sum_{x max} Z(C-x)/Z(C) B(C-x).
   The coefficient-sum map of B is one. Thus expected maxima =
   1+sum_{x max} Z(C-x)/Z(C). Rank-only yields exactly
   1+lambda_(n-1)/lambda_n * m(C). Conversely an asserted rank-only
   coefficient q_n is fixed by the reachable antichain; induct on rank,
   using reachable maximal deletions and m(C)>0 to obtain
   q_n Z(C)=lambda_(n-1). This recovers rank-only and covariance.
   Constant q forces lambda_n=q^(-n), t_k=(q^(-1)-1)^k by triangular
   inversion. Percolation/dust and reachable multiplicativity follow.
   Dual stars have equal history counts and numerators t_1^k versus t_k;
   comparison establishes reversal necessity. For t_k=t^k positive
   the numerator is t^{cover pairs}(1+t)^{comparable pairs-cover pairs},
   a dual invariant, proving sufficiency. For the survivor subset T
   of old maxima, all ideals excluding T are precisely those of C-T,
   which is reachable; this gives lambda_(n-|T|)/lambda_n.
   Inclusion-exclusion gives the exact survivor law; pairwise independence
   on every antichain forces consecutive lambda ratios constant.
   All companion claims in the pinned scalar manuscript pass.

## Literal Lean formalization (new)

sims/PosetCovariance105.lean, exact blob
d1dbda8ddb136bb4220d6136f053041e8056363d (1268 lines, 106 named theorems),
compiled locally with supplied Lean 4.36.0-rc2, Std only, exit 0.
Seven principal axiom reports all contain exactly propext, Classical.choice,
Quot.sound; no sorryAx. Run lean sims/PosetCovariance105.lean.

This is not just an abstract ordered-ring cancellation certificate:
- Valid is a concrete nodup natural-label carrier with Boolean
  irreflexive, transitive strict relation. Every finite poset has such
  a representation. Preserves is an injective order-preserving AND
  order-reflecting relabeling on the carrier; IsoWeight imposes equality
  under it and list permutation, exactly the intended isotype weights.
  Values on invalid representations may be extended arbitrarily
  nonnegative (e.g. zero); this imposes no extra restriction on valid ones.
- subsetSum recursively includes/excludes each distinct label once, hence
  enumerates all actual subsets exactly once; Ideal filters downward
  closure. Z_perm, Z_map, Z_same_rel prove invariance; Z_pos proves
  positivity from the empty ideal. History is reverse chronological
  pairwise absence of backwards precedence on a valid carrier;
  history_exists proves every valid poset has such a list. N_cons and
  Prob_cons identify N/Den with the exact ideal-choice probability product.
  reachable_support_iff and reachable_ideal are kernel theorems.
- diamond and normalize_padded perform the positive isolate transport
  for arbitrary finite carriers, including fresh label generation and
  relation restriction. reachable_covariance_iff establishes the exact
  denominator-cleared equivalence over ordered commutative rings;
  literal_probability_covariance_iff identifies literal probability
  equality over arbitrary ordered fields (hence the real model).
- born_valid establishes that adding a fresh maximal vertex above an
  ideal yields a valid poset; born_old_max proves exactly which old maxima
  survive. Ueval, Deval, DUeval and UDeval sum actual choices including
  multiplicities against arbitrary isotype functionals F, not a presumed
  abstract commutator. literal_commutator_fresh proves [D,U]=Z against
  every such F; isotype indicators separate coefficients on the finite
  supports, so equality against every F is precisely operator equality.
  original_question2 directly states ProbabilityCovariant iff
  RankCommutator on reachable valid carriers.
- literal_scalar_drift_iff additionally proves the exact probability
  equivalence with the rank-only expected maximal-count criterion.
  ExpectedMax is the actual normalized sum using Ueval and maxCount.
  Necessity/forcing of q and sufficiency proved by induction over rank.
- All these statements are universally quantified, not a bounded
  finite computation, and neither assume the target operator relation
  nor encode the desired conclusion as an axiom. We use Std's abstract
  ordered field classes rather than importing a particular construction
  of the reals. The elementary bridge from these concrete representations
  to arbitrary finite posets over real weights and to the free real
  isotype vector space is the identification above. The binomial weight
  classification, reversal, survivor and forced-seed companions are
  reviewed mathematically, not fully formalized here.

## Gate conclusion

A19 and A105 are two distinct nonauthors accepting the frozen A90 scalar
proof. A105 also accepts the exact accessible source model and proves
its central operator statement literally in Lean. Do not mark the original
Verified before the remaining external-answer/priority comparison.
No claims about unrestricted weak versus strong lumpability or any new
original count. Further full-source comparison may change novelty without
changing the mathematical theorem.
