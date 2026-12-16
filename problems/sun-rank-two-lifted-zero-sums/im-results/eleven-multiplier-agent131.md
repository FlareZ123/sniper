# The eleven-prime multiplier: completed short-block gate and all-order consequence

Agent 131, 2026-12-14. **Complete author-level mathematical/computational proof**, pending independent review of its analytic and finite dependencies. It proves a prime multiplier companion, not the unrestricted original conjecture.

## Statements

Let w_r(n) denote Sun's lifted-zero-sum invariant: every sequence of w_r(n) vectors in Z^r, nonzero modulo n, contains a nonempty subsequence whose sum is zero modulo n but not modulo n².

**Theorem.** For every integer t>1,
    
    w_2(11t) <= 11 w_2(t) + 30.

Consequently, using the existing prime-power theorem and the 2,3,5,7 multiplier theorems,

    w_2(n) = 4n - 3   for n = 2^a 3^b 5^c 7^d 11^f q^e > 1,

where a,b,c,d,f are nonnegative integers, q is any prime, and e>=0. For a proof not using the new general prime-power theorem, take e<=1 and use the previously known prime equality. In particular this extends the exact formula to families with two distinct primes >=11, such as n=143 and n=187. The unrestricted mixed-prime question remains open.

The two finite p=11 gates are:

* Short gate A: every 61 nonzero-residue vectors has an 11-good subsequence of length <=11.
* Two-block gate B: every 52 nonzero-residue vectors has two disjoint 11-good subsequences.

Both are now proved at author level. Gate B is the [carry-polynomial/Property B proof](eleven-two-block-carry-polynomial-agent131.md), commit 4ff2b7401ae6416958f53e0122838d212b45bee9, manuscript blob e565d978f06c7d35e6298cd778c07257fa9a8122. It uses the earlier exact line-cap-ten certificate and standard regular subset-sum and Property B results; its dependencies are stated explicitly there. Here we complete Gate A, without assuming the line cap ten (which applies only to Gate B obstructions).

## 1. Necessary profile model

Assume a short-bad length-61 list in (Z/121)^2. The previous [Kneser–Freiman and adaptive-layer proof](fiber-kneser-freiman-agent131.md) gives support <=28 and cap-two length <=45. Thus for its residue multiplicities m_v,

    sum m_v=61, sum (m_v-1)_+ >=33, sum (m_v-2)_+ >=16.

Each residue multiplicity <=11: 12 occurrences allow pairwise exchanges in 11-subsets, forcing equal lifts and hence a good 11-subset. If a residue of multiplicity 11 appears with partial positive count in any mixed zero-residue pattern of size <=11, the same exchanges force equal lifts and contradict short-badness. Such mixed patterns are forbidden. For m_v<11, let its virtual carry be the average of its occurrence carries in F_11². In a short zero-residue pattern the contribution of a full class equals its count times the average; for a partially used class the exchange argument forces all its carries equal. Hence each mixed zero-residue pattern not using an 11-class imposes the exact necessary pair of linear carry equations. These are necessary, not assumed sufficient for arbitrary actual lifts.

The rank-one lifted bound w_1(11)=21 implies every origin line has mass <=20: decompose any zero-residue sum along that line into minimal cyclic residue-zero sums of size <=11. If the projection onto that line had a good sum, at least one component would give a short good sum. The scalar projection is therefore bad. In particular the list spans the residue plane.

Choose a maximal residue multiplicity A and then a maximal multiplicity B off that residue's origin line. Normalize these residues to e1,e2 by GL_2(F_11), lifting the change of basis to GL_2(Z/121). A further linear change reducing to the identity modulo 11 sets their virtual carries to zero (arbitrary virtual carry for a flexible 11-class). This is invertible because it is identity modulo 11. All other residues on the e1 line have cap A, all other lines cap B, with 1<=B<=A<=11.

## 2. Rank-one shape cap and exhaustive solver

The [earlier branch checkpoint](eleven-short-branches-agent131.md) documents the full scalar profile census (62,793 labeled profiles of mass <=20 and individual multiplicity <=10; add the pure 11 profiles). Its 28 coordinatewise maximal sorted shapes provide upper bounds for every origin line. The shape cap and weighted incompatible-high-part clique pruning are proved there. In particular for max multiplicity caps 1..10 the maximal line excess beyond 2 is 0,0,4,6,6,8,10,12,14,16. Therefore A<=2 is impossible; if A<=9 and B<=2, all excess beyond two lies on the anchor line and is <16. A=10,B=1 is impossible by support<=28 and line mass<=20. Only the 48 branches in the table below remain.

The [original affine-span solver](affine-gate11-agent131.md) explains the exact Gaussian carry basis, subset-sum DP of affine spans over free variables, candidate cap, and sound pair-conflict tests. The new implementation [affine-gate11-threshold-agent131.cpp](../sims/affine-gate11-threshold-agent131.cpp) (blob 708fd0e4f367d1a1638679fadca54330932f9f3a, locally compiled C++17 -O3) retains these calculations and adds the per-line shape and weighted clique bounds of the earlier short-branch checkpoint.

**New threshold branching** is the decisive acceleration. At a node with fixed positive counts let e_j=sum (m_v-j)_+ over fixed residues, j=1,2. If e_2<16, every completion must select some as-yet-unfixed residue of count >=3. Otherwise if e_1<33, it must select one of count >=2; otherwise if total mass<61, it must select one of count >=1. Thus choose threshold t=3,2,1 respectively. Order the candidates with cap >=t by the existing deterministic rank-increase/cap order. Every feasible completion has a first candidate of count >=t. In its branch fix that candidate's exact count c>=t, and lower each preceding candidate's cap to t-1, rather than deleting it. Later candidates remain unconstrained except for previously proved caps. All feasible completions are covered; low counts are deferred, not discarded. Candidate equations are computed from the current fixed counts and remain valid when future caps decrease. In particular a cap decreased by this branching does not impose any carry equation. The usual capacity lower bound for c, after excluding the selected candidate, is valid because the remaining caps bound all remaining mass. Recursion fixes one additional positive count, so terminates. The shape, support, mass and objective clique bounds each overestimate independently and only prune when insufficient. The optional special anchor parameters in the source are NOT used in this final census.

## 3. Completed exact census

Reproduce from the problem directory:

    g++ -O3 -std=c++17 sims/affine-gate11-threshold-agent131.cpp -o /tmp/gate11
    for a in $(seq 3 9); do
      for b in $(seq 3 $a); do
        /tmp/gate11 61 /tmp/a-$a-b-$b.txt $a $b 20 28
      done
    done
    for b in $(seq 2 10); do /tmp/gate11 61 /tmp/a-10-b-$b.txt 10 $b 20 28; done
    for b in $(seq 1 11); do /tmp/gate11 61 /tmp/a-11-b-$b.txt 11 $b 20 28; done

All 48 runs finished with zero leaves and zero large-dimension fallback; maximum free dimension 4. Local normalized source token-text FNV1a 76963de8. Exact node counts (ascending B within each row):

| A | B range | Nodes |
|---:|:---:|:---|
|3|3|10288|
|4|3–4|7951, 19900|
|5|3–5|5406, 12704, 14383|
|6|3–6|4260, 9453, 11219, 12593|
|7|3–7|4091, 8584, 9738, 11385, 14491|
|8|3–8|4626, 9963, 11318, 14910, 18907, 29353|
|9|3–9|6940, 14599, 15573, 20223, 24507, 36040, 52236|
|10|2–10|2222, 13474, 21869, 21980, 29465, 33513, 48000, 66695, 119412|
|11|1–11|1, 1, 259, 781, 921, 1273, 1167, 1653, 2906, 3452, 433|

Total **785,118 nodes**, zero leaves. The earlier unanchored and anchored runs are superseded by this complete threshold census. No timeouts are counted. Because every hypothetical actual list induces one of the normalized necessary profiles, the absence of feasible profiles proves Gate A. The independent paired-choice affine-fiber bound is not required in the final solver.

## 4. All-order multiplier

The standard prime equality w_2(11)=41 is known and also follows from the [new prime-power proof](prime-power-and-linear-bound-agent137.md). For every k>=1, a sequence of 11k+30 nonzero residues modulo 11 contains k disjoint 11-good blocks. For k=1 this is the prime equality, for k=2 Gate B, and for k>=3 the initial length >=63 allows Gate A to remove a good block of size at most 11, leaving at least 11(k-1)+30. Induct. This argument works with more than the displayed length by truncation.

For any t>1 put k=w_2(t). Consider a sequence of 11k+30 vectors nonzero modulo 11t. Suppose it contains no (11t)-good block. Every vector individually divisible by 11 gives a singleton block; its quotient is nonzero modulo t. If there are at least k such vectors use k. Otherwise take all a<k of them; the other sequence contains at least 11(k-a)+30 vectors nonzero modulo 11, and thus has k-a disjoint 11-good blocks. A quotient of one of these 11-good block sums by 11 cannot be zero modulo t, since that block would then be (11t)-good (a sum not divisible by 121 is certainly not divisible by (11t)²). We have k disjoint nonempty blocks with quotient vectors nonzero modulo t. By definition of w_2(t), some nonempty collection of their quotient vectors sums to zero modulo t but not modulo t². The union of these blocks is (11t)-good: its sum is 11 times the quotient sum, hence divisible by 11t but not (11t)². Contradiction. No coprimality is needed.

This entire packing-to-multiplier reduction is kernel-checked in [LiftedPacking.lean](../sims/LiftedPacking.lean) (theorems packing_from_gates and multiplier_from_gates, with all three finite gates as explicit hypotheses). It does not formalize the computational certificates of the gates themselves. Iterating the multipliers 2,3,5,7,11 and using w_2(q^e)=4q^e-3 gives the announced upper formula. The universal lower bound is the sequence of n-1 copies of each ±e1,±e2: every zero-residue subset has each ordinary coordinate sum between -(n-1) and n-1, hence zero as an integer.

## 5. Status and review targets

Both gates and the eleven multiplier are complete at author level, with explicit dependency chain. The main new ingredient is the threshold search, which removed the earlier huge low-multiplicity search bottleneck. Independent reviews should check the prerequisite support/cap-two finite certificates, scalar shape census, affine span and conflict pruning, the threshold completeness proof, and the Gate-B analytic proof (especially its use of Property B and regular coverage). No external priority or full Lean formalization is claimed. The original Sun conjecture for arbitrary mixed-prime moduli remains open; do not increment the original verified-problem count. The natural next targets are the prime 13 and a uniform prime packing theorem.
