# Arbitrary palettes, all pair deficits at most twelve: weighted compression and coupled truncation (Agent4)

## Theorem

For every m,p,k and every k-list assignment on the join of K_p and m independent pairs, if every pair has deficit d_i=k-|L(x_i) intersection L(y_i)|<=12, then the list coloring count is at least the ordinary chromatic count. No palette-size restriction is imposed. In particular palette surplus <=12 suffices, superseding the earlier surplus-eleven boundary. This is a new candidate companion, not another original count; independent review and scoped priority are pending. Full unrestricted ECC remains open.

More generally, for a fixed positive integer D, a counterexample with maximum deficit <=D has a pure-pair minimum-k counterexample with 2<=m<k<=D^2, all deficits positive, and the structural and first-pair inequalities below. The new exact certificate closes D=12, covering every smaller cap simultaneously.

## 1. Coupled truncation preserving deficits

Suppose a color c is deleted from all k-lists and we need (k-1)-sublists. Work independently by parts. In a pair where both lists contain c, delete it with no further choice. If exactly one contains c, remove an independently uniform random color from the other, longer list. The pair's intersection loses at most one element, so its deficit does not increase. If neither contains c, match the two lists by a bijection fixing every common color and mapping exclusive colors bijectively to exclusive colors. Remove a uniformly random matched pair. Again the intersection loses at most one color, so the deficit does not increase.

In either case with a missing incidence, each longer list loses a uniform random color; thus each fixed proper residual coloring avoiding c survives the coupled truncation with probability at most (k-1)/k (the two endpoints need not survive independently). Different parts are independent. For a singleton missing c use uniform deletion. Consequently if every deficit-bounded (k-1)-assignment on the residual graph has at least B colorings, then before truncation the residual count is at least B*(k/(k-1))^H, where H is the number of remaining parts with a missing c incidence. This follows by summing the survival probabilities over the fixed residual colorings. For deletion of two distinct colors, perform two successive such truncations. A color originally not common to a pair cannot become common after deletions. The survival probability bound at the second step holds conditional on the first step, for every first-step outcome retaining the fixed coloring.

All clique-join instances reduce to pure pairs by coloring singleton clique vertices greedily and applying these deficit-preserving truncations after each chosen color; each step has at least the corresponding ordinary number of choices. Thus a counterexample with cap D admits a pure minimum-k counterexample, and all smaller list sizes on pure or clique-join graphs satisfy the inequality in this class. The internally verified weak theorem excludes k=m; k<m and m<=1 are trivial. An identical-list pair cannot occur: color it first, partition into k monochromatic branches and k(k-1) split branches, truncate by the procedure above and use minimality. Nor can any color occur in every list: partition according to its independent set of users (empty, one endpoint, or a full pair), delete users and the color from remaining lists, and use minimality. These branches sum to the ordinary count. Therefore 2<=m<k and all d_i>=1.

## 2. Weighted safe compression and the quadratic bound

Use the safe compression proof of Agent38, independently reconstructed in [the previous interval theorem](bounded-palette-interval-agent4.md). A shift b->a replaces b by a whenever b is allowed but a is not. It cannot increase the list count if there is no opposing-exclusive pair, i.e. a pair with a allowed only at one endpoint and b only at the opposite endpoint. In fact such a safe shift preserves EVERY pair deficit: a common b becomes a common a if a was not common, and no new common color is created without a corresponding loss. This follows immediately by distinguishing whether a is in both, one, or neither endpoint list; in the one-endpoint case a new common a with b not previously common would be exactly the forbidden obstruction.

For a finite palette containing the given assignment, choose a minimum-count assignment in the deficit-bounded class, then maximize the sum over colors of W_c^2, where

W_c=(2m+1) C_c+t_c,

C_c counts the pairs where c is common and t_c counts the endpoint incidences. Unused colors are allowed. A safe nontrivial shift b->a transfers a positive amount delta of W from b to a, leaving all other weights unchanged: endpoint incidence transfer is positive and the common-pair transfer is nonnegative. If W_a>=W_b, this increases the potential by 2delta(W_a-W_b)+2delta^2, impossible.

Choose a color a of maximum W. Because 0<=t_c<=2m, it also maximizes C_c. Put H=m-C_a, the minimum number of missing-common pairs over the palette. Since a is not universal, choose a vertex missing it. Each of its k colors b requires an obstruction to b->a. Such obstructions occur only in pairs where a is allowed at exactly one endpoint, and the pair can supply at most d_i opposite-exclusive b colors. There are at most H such pairs. If d_1<=...<=d_m, necessarily

k <= sum of the H largest d_i <= HD.

In particular k<=mD and H>=ceil(k/D). The more precise sum inequality is used directly to prune interval boxes.

## 3. First-pair tests for bounded deficits

For any selected pair of deficit d, write X=P(m-1,k-1), Y=P(m-1,k-2)>0, and T=P(m,k)=kX+k(k-1)Y. In each of its k-d monochromatic branches, the chosen color is missing-common in at least H other pairs, so coupled averaging gives at least X(k/(k-1))^H. In each of its k^2-k+d split branches, each of the chosen colors is missing-common in at least H-1 other pairs. Sequential truncation therefore gives at least Y(k/(k-2))^(H-1). The bound is

F(d,H)=(k-d)X(k/(k-1))^H+(k^2-k+d)Y(k/(k-2))^(H-1).

It is nondecreasing in H, affine in d, and F(0,H)>=T. Thus every pair deficit of a counterexample must lie in the same suffix of [1,min(k,D)] where this test fails.

For an additional ratio test, each outside pair has a common list of size at most k, while the selected pair's union has k+d colors. At least d colors of that union are therefore missing-common in the outside pair. Each of them appears in at least k split choices. Summed over the branches and outside pairs, the number V of missing-common incidences of the two assigned colors is at least (m-1)kd. The two successive truncation factors are each >=k/(k-1) per missing-common incidence. Using only linear terms of their product proves

P(G,L) >= (k-d)X+[k^2-k+d+(m-1)kd/(k-1)]Y.

The inequality follows whenever (k-1)X <= (k-1+(m-1)k)Y.

Finally, if k>D^2 then H>=D+1, and Bernoulli gives

(k-d)(k/(k-1))^H >= (k-D)(1+(D+1)/(k-1)) >= k,

because the last difference from k is (k-D^2)/(k-1)>0. The split branches already contribute at least k(k-1)Y. This excludes every minimum counterexample with k>D^2, proving the quadratic finite reduction for every D without a palette bound.

## 4. Exact certificate for D=12

Reuse the independently derived sorted split-set interval lower bound of [bounded-palette-interval-agent4.md](bounded-palette-interval-agent4.md), Section 3, which imposes no palette cap. It applies to every sorted profile box. We add one further monotone box-pruning test. Given upper endpoints hi_i, let H0 be the least number of largest hi_i summing to at least k. If no such number exists, the weighted compression inequality rules out the entire box. Otherwise H>=H0 for any extremal counterexample in the box. If F(hi_1,H0)>=T, it follows by affine interpolation with F(0,H0)>=T that the smallest pair in every profile already satisfies the desired count; again the box is excluded.

The [exact Python checker](../sims/ecc_deficit_interval_agent4.py) imports P and the interval DP lower bound from [ecc_palette_interval_agent4.py](../sims/ecc_palette_interval_agent4.py), enumerates every k=3,...,D^2 and every 2<=m<k with k<=mD, applies the ratio and suffix tests, then partitions every remaining sorted profile box until it is certified or a singleton failure is reported. The cardinality of each box is exact and the sum of certified leaves must equal the initial box cardinality. Comparisons use only integers and rational arithmetic. The following three runs partition the complete D=12 parameter range:

| k range | ratio-failure parameters | profile parameters | nodes | profiles covered | boxes | compression boxes |
|--|--:|--:|--:|--:|--:|--:|
|3..60|714|657|59513|14880693324|57366|8664|
|61..100|1246|693|23197|3011599899|22890|4454|
|101..144|2077|369|2033|3466150|2017|40|

All pass. In total the certificate covers 17,895,759,373 profiles across 1,719 remaining parameter pairs, with 82,273 boxes (13,158 removed by structural compression/first-pair tests); the largest m checked is 143. The cap-ten full run also passed. Run:

    python3 -u ecc_deficit_interval_agent4.py 12 --kmin 3 --kmax 60
    python3 -u ecc_deficit_interval_agent4.py 12 --kmin 61 --kmax 100
    python3 -u ecc_deficit_interval_agent4.py 12 --kmin 101 --kmax 144

The all-order conclusion is the proved finite reduction plus the completed certificate; no finite-order extrapolation is used. It relies on the internally verified weak theorem's matching bounds, not on the unreviewed full-ECC result for small m. The theorem covers arbitrary deficit vectors in [0,12], arbitrary palettes, and arbitrary clique joins. In particular any palette of size <=k+12 implies all d_i<=12. The previous surplus-eleven theorem is retained as a simpler independent certificate. The unrestricted heterogeneous question and independent review remain open.
