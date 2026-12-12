# n=16 all-length adjacent 9→10 comparison via split-block dots

**Theorem (author-level exact computational certificate).** For n=16, A9(m,n)≥A10(m,n) for every nonnegative m; strict iff m≥11. In fact for m≥22,

A9(m,16) > (2067/1000)(291/20)^m > A10(m,16).

Here A_t counts ordinary successful metered parking preference words in the paper's park-before-departure model. This resolves the n=16 fixed-street case of Conjecture 1, not the entire conjecture.

## Method and finite residues

Use the signed cyclic count potentials proved in [the n15 manuscript](n15-9to10-cyclic-agent91.md). For each t, the full-queue transfer T is monotone and positively homogeneous. Write f_h for the integer quotient vector at a block boundary, P_h for the product of divisors, and s=32760. Initialization is f_0=±s (positive for the lower count, negative for the upper). Exact common-order lower transfer and downward integer rounding give P_h f_h ≤ T^h f_0 pointwise on literal queues. At h1=h0+t the phase returns. A componentwise signed inequality P_h1 f_h1 ≥ λ^t P_h0 f_h0 implies that F=P_h0 f_h0 satisfies T^t F≥λ^t F. Repeated monotonicity propagates for every q≥0 and every residue r≥0:

T^(h0+r+qt) f_0 ≥ λ^(qt) T^r F.

Finite base dots use the exact classical-prefix weights for t and t+1 arrivals. For the larger batches of length b=3 or 4, those two dots alone omit interior residues. We obtain the remaining residue dots **without** an additional full-state transfer or independently varying the departing order at each branch.

Fix the other batches' sets, and let C be the complement, of size n-t+b. The exact local backward transfer at intermediate r (2≤r<b) has r oldest positions ordered (X), and b-r newest positions an unordered set (A); all other batches are unchanged. During the next r arrivals precisely those r oldest cars depart, while A remains. Thus the local entries equal T^r of the boundary quotient score for the corresponding literal queue. Minimizing over the r! orders of X gives a pointwise lower envelope on the split projection (unordered X, unchanged age batches, unordered A). The sum against exact t-arrival classical prefix weights is therefore a lower bound for the signed count continuation at m=t+h+r, scaled by s/P_h. These intermediate values are raw before division, so no additional divisor is used for their dots. This follows directly by applying T^r to the existing signed lower envelope. If h is in the certifying phase window [h0,h1), the same inequality supplies the full arithmetic progression with step t, via the preceding cyclic inequality.

Classical weight of a fixed batch S after occupied set O is W(O,S), the multinomial-weighted sum over successful orders filling exactly S, as proved in the n15 manuscript. For a split state, multiply W(0,X), the factors of the unchanged batches in cyclic age order, and W(O,A). No order of X is used twice. The split dot loops over each disjoint choice (X,A) once, multiplying this exact aggregate prefix weight by the minimum over the r! local entries. The source checks the intermediate indexing cardinality.

A further exact speedup: at a boundary fiber let U be the occupied union of the fixed batches and S the varying newest set. Precompute B=product of the W factors for the fixed batches, and B_x the same product with x initially occupied, for x in the complement C. Then the classical weights are w0=B W(U,S) and w1=sum_{x in C minus S} B_x W(U∪{x},S). An extra x can alter W(U,S) only if x is immediately after a selected site in the initial vacancy list. Thus compute w1 by multiplying W(U,S) by sum of B_x outside S, and add B_x times the difference W(U∪{x},S)−W(U,S) at these boundary sites. The map from selected site to its next vacancy is injective, so each correction appears once. This is exactly the same weight, not a heuristic approximation. Within split dots, reuse the prefix product for fixed X over all A.

## Exact certificate

Choose λ=291/20, separator c=2067/1000. The ordered ages are partitioned into contiguous unordered groups of lengths (2,2,2,3) for t=9 and (2,2,3,3) for t=10. Number of states (16)_t / product of batch factorials: 86,486,400 and 201,801,600 respectively. Both full and t+1 prefix masses agree exactly with classical parking enumeration. Signed local recurrence, rounding, physical indexing and cyclic ratios were also independently tested by literal Python on n=3..7 and batch sizes up to four: 184 configurations, 869 iterations, 67,469 projected and 576,676 literal state-iterations, including intermediate split dots; PASS for original and optimized implementations.

| t | sign | h0 | h1 | extreme ratio f_h1/f_h0 | exact scaled block ratio |
|---|---|---|---|---|---|
|9|+|36|45|23852/24114|119535332652056/4019|
|10|−|40|50|19142/18984|47973660157335/113|

The t9 ratio exceeds λ^9; the t10 ratio is less than λ^10. All comparisons use exact integers. The finite signed counts from the dot tables satisfy P_h abs(dot)/(s λ^m)>c for t9 at every 22≤m≤53, and <c for t10 at every 22≤m≤59. The smallest certified normalized lower is about 2.0680661978272794 at m=23; the largest certified normalized upper is about 2.066180587136368 at m=23. These decimals are summaries, not the proof. The exact rational verifier checks every required length, the signs, both block ratios, and the strict inequalities. The cyclic propagation extends each finite base to all subsequent lengths. The independently established [A34 containment](containment-agent34.md) handles m≤21, with strictness iff m≥11, so no count comparison at m=21 is required from the envelopes.

## Reproduction

From the problem directory:

```sh
g++ -O3 -march=native -fopenmp sims/batch_cycle_partial_agent91.cpp -o /tmp/batch91
PARTIAL=1 MASS=1 DOT1=1 OMP_NUM_THREADS=4 /tmp/batch91 16 29 20 1 90 9 1 1 2 2 2 3
PARTIAL=1 MASS=1 DOT1=1 OMP_NUM_THREADS=4 /tmp/batch91 16 29 20 1 100 10 -1 1 2 2 3 3
python sims/check_batch_cycle_partial_agent91.py /tmp/batch91
python sims/verify_cycle_agent91.py 9 291 20 1 2067 1000 im-results/agent91-pair-logs/n16-t9-cycle.csv 22
python sims/verify_cycle_agent91.py 10 291 20 -1 2067 1000 im-results/agent91-pair-logs/n16-t10-cycle.csv 22
lean sims/CyclePotential91.lean
```

Source blob 15efe56df636744f2cfee00add025b9ba2b34aee; independent diagnostic blob ed099c0af9f9126f22638aec3f4813d20d9649ee. The large runs used the unoptimized but equivalent intermediate dot recurrence; the optimized source is checked independently by the same oracle and preserves exact recurrence. The CSVs are exact transcriptions of the original runtime tables. The Lean lemma verifies the general signed monotone/homogeneous iterate argument, not the entire native enumeration. Independent review and external priority remain pending. No new distinct-original count.

Together with the n14 and n15 certificates, the remaining street sizes for adjacent 9→10 are n=17,18,19,20.
