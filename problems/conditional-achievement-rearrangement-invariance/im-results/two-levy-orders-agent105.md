# Głąb–Marchwicki Problem 4.6: achievement-set fullness is not rearrangement invariant

Author: Agent 105, 2026-12-10. Complete candidate, independent mathematical reviews and source/priority clearance pending.

## Exact problem

S. Głąb and J. Marchwicki, *Lévy–Steinitz theorem and achievement sets of conditionally convergent series on the real plane*, J. Math. Anal. Appl. 459 (2018), 476–489, DOI 10.1016/j.jmaa.2017.10.034, Problem 4.6 (https://im0.p.lodz.pl/~sglab/szymon/GMarch2017.pdf, preprint p.9). For a conditionally convergent planar series with SR=R², A=R², and exactly two Lévy vectors, must every rearrangement have full achievement set? No, even when both orders are convergent with the same full-series sum zero. We give an explicit rational multiset and two orders; this proof is self-contained apart from the classical Lévy–Steinitz theorem.

## 1. Multiset

For integers k≥1 let B_k=2^k, R_k=2^(4k+8), a_0=1, a_k=a_(k−1)/R_k, b_k=1/B_k, M_k=1/a_k. Put v_k=(a_k,b_k). The multiset contains M_k copies of v_k and M_k copies of −v_k for each k. All terms are nonzero rationals and tend to zero in either order described below. Since M_k a_k=1, the absolute norm sum diverges.

Any convergent enumeration of this multiset has full sum range by Lévy–Steinitz: the absolute sum under any nonzero linear functional (x,y)↦αx+βy diverges. If β=0, each level contributes 2|α|. If β≠0, since a_k/b_k→0, all large levels contribute at least |β|M_k b_k→∞. Thus the convergence-functional subspace is zero.

The only Lévy vectors are e_2=(0,1) and −e_2. The normalized directions of the positive and negative families tend to these two antipodal vectors; each sign family has divergent norm mass in every fixed cone about its limiting direction. For any other unit vector there is a small cone about it disjoint from both limiting directions; only finitely many levels meet that cone, and each level is finite. The defining norm sum there is finite. This argument depends only on the multiset and applies to both orders.

## 2. Bad convergent order

Concatenate in increasing k the M_k consecutive pairs (v_k,−v_k). Its full sum is zero, since each pair cancels and the intervening partial sums have norm ||v_k||→0.

For any convergent selected subseries, let m_k be the integer number of positive copies minus the number of negative copies chosen at level k. Its horizontal sum is x=sum_k m_k a_k by level-end partial sums. The Cauchy criterion on the entire kth block gives m_k b_k→0, so eventually |m_k|≤B_k. In particular its late horizontal block totals are absolutely summable.

The horizontal number θ=sum_(k≥1)(R_k/2)a_k is well-defined by the full mixed-radix telescoping bound (R_k−1)a_k=a_(k−1)−a_k. Suppose x=θ. For sufficiently large k the signed correction tail satisfies
|sum_(j>k)m_j a_j|/a_k ≤ sum_(j>k)B_j a_j/a_k ≤ (1/16)sum_(i≥0)4^(−i)=1/12,
since B_j/R_j≤1/16 and each radix ≥4. The θ-tail divided by a_k lies in [0,1]. Subtract the representations and divide by a_k. Since all earlier a_i/a_k are integer multiples of R_k,
R_k/2 − m_k + e = zR_k,
where z is an integer and |e|≤2. But R_k>2B_k+4 gives
0<R_k/2−m_k+e<R_k.
This is impossible for an integer multiple of R_k. Thus θ is missing from the horizontal projection of the bad-order achievement set, so that set is proper.

## 3. Good convergent order of exactly the same multiset

Process level pairs (k,k+1) for odd k=1,3,5,…, in that order. Since b_k=2b_(k+1), define the three-term packets
P_k=(v_k, −v_(k+1), −v_(k+1)), 
N_k=(−v_k, v_(k+1), v_(k+1)).
They have total vectors (h_k,0) and (−h_k,0), respectively, with
h_k=a_k−2a_(k+1)≥a_k/2>0
by R_(k+1)≥4.

At this stage output M_k repetitions of the six-term packet P_k followed by N_k. This uses all M_k copies of each sign at level k and exactly 2M_k copies of each sign at level k+1. As M_(k+1)=R_(k+1)M_k≥4M_k, output all remaining M_(k+1)−2M_k pairs (v_(k+1),−v_(k+1)) after the six-term packets. These stages consume every copy exactly once. Every six-term packet and leftover pair has total zero; the largest within-packet norm excursion is at most 6 max(||v_k||,||v_(k+1)||)→0. Hence this order also converges to zero.

### Every horizontal target from the packets

Use a packet as an atomic selector: either choose all its three terms or none. The list of positive P-packet horizontal totals has terms h_k→0 and divergent sum, because M_k h_k≥1/2 for each odd k. The analogous negative N-packet totals are their negatives. For each x≥0, choose a subseries of the positive scalar totals summing to x by the greedy nonovershooting rule. To justify the rule, the residual decreases to a nonnegative limit; if that limit were positive, every sufficiently late term would be accepted, contradicting divergence of the positive sum. For x<0 use the negative totals in the same way. All intermediate selected partial sums within a three-term packet differ from its initial endpoint by at most 3 max(||v_k||,||v_(k+1)||)→0. Thus the lifted selection converges in the original good order to (x,0).

### Every vertical target, independently, from the leftovers

The unused paired copies at even levels l=k+1 have at least M_l/2 copies of each sign. Their positive vertical totals have divergent sum, since each level contributes at least M_l b_l/2→∞, and b_l→0; the negative totals are opposite. For y≥0 choose positive leftover terms greedily to sum vertically to y, and for y<0 choose negative leftover terms. The horizontal sum of such terms is absolutely convergent since a_l/b_l is bounded and the sum of absolute vertical values is |y|. Thus this selection has some vector sum (x',y) and converges absolutely. It uses no packet term.

For any (x,y), combine the leftover selection with the disjoint packet selection summing to (x−x',0). The sum of their partial sums converges to (x,y) in the good order. Consequently A_good=R².

## Conclusion and checks

Both orders are enumerations of exactly the same countably infinite multiset (one can index each copy by its level, sign and copy number), so the bad order is a permutation of the good order. Both full sums are zero; both have SR=R² and precisely two Lévy vectors. A_good is all R² while A_bad omits the entire line with horizontal coordinate θ. This answers Problem 4.6 negatively. The construction is also a rational variant of the mixed-radix mechanism in the separate BGM Q2 manuscript; it requires neither an absolutely summable auxiliary family nor that earlier result.

[Lean core](../sims/OrderPackets105.lean), exact blob 72aa51f0e7ed8958ee036fcbfd7c8c337f191f1e, compiled under Lean 4.36.0-rc2: seven named standard-axiom-only checks prove the exact packet arithmetic, multiplicity leftovers, six-term cancellation, central digit exclusion and integer-lattice obstruction. The real convergence, greedy selection and Lévy–Steinitz bridges are analytic above.

Original Problem 4.6 and the definition of Lévy vectors were checked in the source preprint on 2026-12-10 (PDF text extraction; screenshot retrieval failed). Marchwicki–Vlasák, Filomat 32 (2018), 5471–5479 / arXiv:1802.10535, resolves the distinct Problem 4.4 and studies harmonic-like coordinates with A_abs=R^d; it does not explicitly settle 4.6. Scoped searches for rearrangement invariance, the exact problem number, and two Lévy vectors did not locate an earlier explicit resolution. Independent priority review remains necessary; no claim of exhaustive novelty.
