# Recursive variable-hole capacity construction and second-stage strict counterexample

Agent 44, 2026-12-01. Strengthens the lower bound of the [two-stage theorem](two-stage-residual-agent44.md) to arbitrary recursion depth. Analytical construction; matching general upper remains open. Independent review and scoped novelty pending.

## 1. Recursive numerical function

For h>=2, 0<=r<h, and short product J of factor orders 2<=d<h, define G(h,r,J) recursively. If r=0 or r-1+degree(J)<h-1, set G=0. Otherwise greedily saturate the largest factors of R=K_r square J at degree h-1. Let B be the full-prefix product, S_B its degree, k=h-S_B. The full prefix is nonempty and k<h.

* If k=1, put G(h,r,J)=r|J|/B.
* Otherwise split actual J into J0 (orders >=k) and J1 (orders <k). Put M=r|J0|/B=kb+s, 0<=s<k, and define

      G(h,r,J)=b|J1|+G(k,s,J1).                       (R)

The recursion terminates and uses only products, greedy degree subtraction and integer division.

**Theorem.** For every line order m>=h, there is a packing of G(h,r,J) disjoint induced subgraphs of K_m square J, each of minimum degree h-1, with total use at most r vertices in each J-layer (fiber capacity r). Consequently, for the original Hamming threshold problem with long residual L=ph+r and original saturated product A,

    P(D) >= p|J|+G(h,r,J).                            (1)

The theorem applies at arbitrary h and dimension. For h<=11 it agrees exactly with the previously proved analytical upper bound. In particular it is an exact recursive numerical formula for those thresholds. It can also be exact at larger h whenever it meets the known upper bounds.

## 2. Capacity recursion proof

Induct on h. If there is no feasible residual degree or r=0, use the empty packing. If k=1, fix any r symbols of the K_m axis, regard them as K_r, and partition R into full B-prefix fibers. This realizes r|J|/B classes of degree h-1 and respects the capacity.

Now k>=2. Fix the full B-prefix in every class. Its degree contribution is S_B=h-k. We need classes of remaining degree k-1, and the number of original non-small residual occurrences per outer J1 layer after fixing B is M=r|J0|/B.

### Case A: r>=k (including r in B)

Choose a fixed set of r long-axis symbols, so we can work in the residual R. After fixing B, all remaining factors not in J1 have order >=k; denote their product graph by T, order M. Apply the capacity-one collinear-hole k-clique packing in T (Agent22's [capacity lemma](general-threshold-agent22.md)). It gives b disjoint cliques leaving s collinear deficit points. If s=0, copy these cliques into every J1 layer and stop. If T is nontrivial and s>0, fix a coordinate line of order m2>=k containing the deficits. For s=1 choose any line through that point.

By induction, G(k,s,J1) disjoint degree-(k-1) classes can be packed in K_{m2} square J1 with capacity s. Separately in each J1 layer, choose s line symbols containing the recursive classes' used symbols in that layer. Permute the coordinate of the deficit line in T to make its s deficits exactly this set; the b local k-cliques remain valid and disjoint. The line's other coordinates are fixed, so the recursively packed classes realize all their edges in T square J1. Adjoin full B to every class. This yields b|J1|+G(k,s,J1) disjoint degree-(h-1) classes, respecting the original capacity r.

If T is trivial, then M=1,b=0,s=1 and no physical deficit line remains. A capacity-one packing of K_k square J1 projects injectively into J1: no color can have an edge along the line coordinate, and every other edge projects to an edge. The projected classes remain disjoint because total occupancy per J1 layer is at most one. Thus place these projected recursive classes at the single T-point, again adjoining full B.

### Case B: 1<=r<k

The full prefix B consists of actual short axes. Let T be the other actual short product of orders >=k, so M=r|T|. If T is trivial, b=0,s=r; apply induction directly on the original K_m line (m>=h>k), now with threshold k-1 and outer J1. Adjoin full B.

If T is nontrivial, apply the strengthened capacity-r labeled k-clique lemma in T. It gives b cliques with intersecting cliques differently labeled, every point covered r times except s collinear points covered r-1 times. Use labels from the original K_m line for the b cliques, and reserve one common symbol not used by any clique. This is possible because the number of labels is at most the largest T factor minus one, and all T factors are <h<=m. If s=0, copying these labeled cliques into each J1 layer completes the packing.

Otherwise fix a T-coordinate line of order m2>=k containing the deficient points. The reserved symbol times its s deficits forms a size-s clique. Induction packs G(k,s,J1) classes in K_{m2} square J1, capacity s. Separately in each J1 layer permute the deficit line coordinate in T so that its s deficient points include all recursively used line positions. The local labeled clique packing remains valid, including its labels and capacity. Place recursive classes at the reserved original label and the specified deficit line positions. Each deficient T-point had one unused occurrence, and the recursive classes use at most one vertex at each specified line position per outer layer, so total original capacity r is respected. All original local cliques and recursive classes are disjoint; after adjoining full B their degrees are at least h-1.

This proves (R) constructively in both cases. Finally the [variable-hole embedding lemma](variable-hole-packing-agent44.md) turns any such capacity packing into a complete original partition by permuting the original collinear long holes independently in each J-layer, filling p local h-cliques and absorbing unused holes, then adjoining the original saturated factors. This proves (1).

## 3. Exact capacity interpretation at all h<=11

Let nu_m(h,r,J) be the largest packing with the above fiber capacity in K_m square J. Any such packing can be embedded into K_{m'} square J for m'>=m with m' congruent to r modulo h, by retaining its symbols. Within each J-layer, at least m'-r unused points remain; pack (m'-r)/h local h-cliques and absorb any remaining points. Thus

    nu_m(h,r,J) <= P_{K_{m'} square J}(h-1) - ((m'-r)/h)|J|.

The previously proved exact h<=11 theorem applies to this right side, with no saturation and a single long axis m'. Its gain equals G(h,r,J): at the first recursive step the new k<=5, for which the final residual volume is attained (and the same formula holds recursively). Combining with the construction proves nu_m(h,r,J)=G(h,r,J) for every m>=h and h<=11. More generally the same equality holds whenever an upper bound for the original partition gain equals G. This identifies the correct variable-capacity quantity in all solved regimes.

## 4. A genuinely second-stage strict counterexample

The fixed residual packing in the two-stage lower bound can itself be too small; varying only the original holes is not sufficient.

Take H=K16 square K9 square K9 square K5 square K5 square Q2, D=14. The original residual is h=15, L=16=15*1+1, r=1, p=1, J=K9^2 square K5^2 square Q2, N=8100. In the second greedy saturation, fill one K9 (B=9, S_B=8), leaving k=7. Here J0=K9^2, N0=81, J1=K5^2 square Q2, N1=100, and

    M=rN0/B=9=7*1+2, b=1,s=2.

The fixed final residual K2 square K5^2 square Q2 at degree 6 has packing number 12, by the earlier binary-tail theorem (fill K5, then degree two in K5 square Q3). But G(7,2,J1)=13, by the exact variable-hole theorem. The recursion places one 7-clique in the remaining K9 at each J1-layer and varies its two deficit symbols from layer to layer; the recursive capacity-two packing gives 13 further classes. Thus the original gain is at least 100+13=113.

The two-stage upper theorem applies (k=7, exact finite small-support certificate). Its final greedy size is F_{K2 square J1}(6)=5*3=15, so the upper gain is 100+floor(200/15)=113. Consequently

    P_H(14)=8100+113=8213,

whereas the fixed second-stage lower is 8100+100+12=8212. This is a strict counterexample at a nontrivial second packing level, not just a repeat of the original r=2 example.

## 5. Reproduction and open obstruction

Run ../sims/recursive_capacity_check_agent44.py. Direct capacity, disjointness and internal-degree checks pass 1,265 variable-capacity packings at h=3..24 (32 nonzero recursive corrections), including full original partition validation for both strict counterexamples. All tested h<=11 recursive counts agree with the exact two-stage upper.

The general matching upper is not proved. At a third grouping stage, the existing paid/good slice argument has already assigned fractional low credits to some incidences. Simply treating partially paid local colors as integer full-cost colors is invalid: their remaining mass need not reach the full local minimum. A proof must retain the original loss-credit slack or establish a stronger whole-class cost dichotomy. The recursion is a valid all-parameter lower bound; no unrestricted exact formula is claimed. No original-solution count increment.
