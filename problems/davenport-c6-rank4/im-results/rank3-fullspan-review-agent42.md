# Independent full-singleton-span rank-three exclusion (A42)

**Status:** exact computer-assisted conditional theorem, independently corroborating the A44 lift-rigidity component and strengthening its full-span conclusion. This is not a complete original ACCEPT of D(C10^4)=37. Agent42, 2026-12-15, issue #5261.

## Statement and dependency boundary

Let M be a hypothetical minimal zero-sum sequence of length 38 in F2^4 × F5^4 of family B (odd positive multiplicity on all twelve binary types 4,...,15). Compress by choosing a singleton y_g in each type and pairing all remaining positions within types, giving thirteen actual pair sums a_i. Assume the effective-rank-three normal form of [A17](rank3-cubic-normal-form-agent17.md) (blob 2f8b510685881b851fd8c67f9e5f30e863d4bc00), independently reproduced by [A112](rank-three-existence-review-agent112.md), and the [A9 centered identity](centered-cubic-and-profiles-agent9.md) (blob 7d21dbea9112832d8dad494b11bea35cbda5dc9b). In normal quotient coordinates x,y,z the singleton projections, encoded x+5y+25z, are

    17,17,23,23,55,55,80,80,68,68,93,93.

The symmetric cubic T has independent nonzero entries T000=1,T001=4,T022=1,T111=1, and its fourth direction is radical. Then **the actual singleton span cannot be four**. No A8/A29 double-row exclusion, all-compression rank-four assumption, support-minimality, pair-fiber constancy, or bound on individual binary multiplicities is used in this theorem.

Combining this new theorem with A29's independently accepted full-span two-double obstruction also excludes rank-three compressions with span three: the projected singleton span is three, hence projection restricted to the actual span W is an isomorphism and every row is actually double. Deleting any one singleton still spans W (each projected label occurs twice). If some actual original position lies outside W, choose it as the singleton of its type and re-pair; the new singleton span is four, and the two unchanged rows remain double. The new row is not double because the replaced position is outside W. This contradicts A29, without presupposing the new compression's cubic rank. If all original positions lie in W, the degree-13 leading product in a three-variable truncated algebra vanishes (maximum degree 12), contrary to T nonzero. Thus this independently corroborates the [A44 universal rank-four implication](rank-three-complete-exclusion-agent44.md) (blob aa93e68f6664d818a1e4845afb4a64b9362b6b66), conditional on the explicitly stated rank classification, centered identity and A29.

## Necessary conditions from actual positions

Work in F5[X,Y,Z,R]/(X^5,Y^5,Z^5,R^5), with L_v the linear form associated to v, and tau the socle coefficient. Let F=prod_i L_(a_i), and T(u,v,w)=tau(F L_u L_v L_w). Write S=sum a_i=-sum y_g. The signed pair coefficient q(t)=[X^t]prod_i(1-X^(a_i)) satisfies Q(v)=q(S/2+v)=T(v,v,v)+L(v), and by A9, L(v)=sum_i T(a_i,a_i,v)/24. The exact binary-zero singleton mask values are 1 for empty, -1 for full, 0 otherwise. In the normal form the empty mask and the row masks 15 and 60 have projected centered coordinates (1,0,0),(1,1,0),(0,0,1) respectively; hence L(v)=v_y, and

    sum_i bar(a_i)=(3,0,0),
    sum_i T(a_i,a_i,-)=(0,4,0,0).                        (M)

(The factor 24 is 4 modulo 5.)

For a nonzero actual pair sum a of binary type g, delete that pair. Let F_i be the remaining 12-factor product and C(u,v,w,s)=tau(F_i L_u L_v L_w L_s). Then C(a,-,-,-)=T. On the 12-column binary code, group distinct-index triples by equality modulo the dual rowspace; all dual nonzero weights are 6 or 8, there are 116 classes, and each class K has W_K=sum_(J in K) prod_(j in J)L_(y_j), with T(W_K)=1. Exactly 61 classes avoid g in every representative.

Augment by one actual endpoint of the deleted pair as a thirteenth column of binary type g, omitting the other. Minimality implies the deleted-product coefficient is delta_empty on this dimension-nine kernel. For an avoiding K, the weight-four class of the original singleton g together with a representative J consists precisely of g plus all representatives of K: a dual word with value zero at g preserves g; a dual word with value one at g would require weight six on the original code and contain all three positions of J, whose complementary triple would contain g, contradicting avoidance. Weight-eight words cannot lower or tie the weight. The character coefficient is 1/512, so the top squarefree fourth difference is 16/512=3 modulo 5. Thus C(y_g,W_K)=3. This uses actual endpoint omission and no conjectured endpoint realization.

Consequently B=C(y_g,-,-,-)-3T vanishes on U_g=span{W_K : K avoids g} and satisfies

    B(a,-,-)=T(y_g,-,-)-3T(a,-,-).                      (G)

This is the A44 contraction gate, rederived above. Our independent implementation checks the entire affine inverse-scalar equation. Write a=s d, with d the first-nonzero-coordinate-one representative of a projective line and z=s^(-1). For a basis B_j of U_g^perp, row-reduce the ten-coordinate contraction vectors B_j(d,-,-). Reduce T(y_g,-,-) and T(d,-,-) modulo their span. A scale z is feasible iff z times the first reduced vector equals 3 times the second. This is exactly solvability of (G); no rank assumption on the actual deleted tensor is added.

## Coverage of all lift configurations

For each g, choose the lexicographically first independent projected triple among the other eleven labels. Shearing the fourth coordinate by a linear functional sets its three lifts to zero, then scaling the fourth coordinate makes the first nonzero remaining lift equal to one. The 8 remaining coordinates have precisely 97,657 representatives including zero. The excluded lift of y_g is irrelevant to (G), since T ignores its radical component and every W_K avoids g. Every projective direction d (156) and every nonzero z (4) is tested. For speed the code caches identical complete annihilator bases, not merely ranks. It computes the projected W span rank 8 directly; the full rank is at most 18, since the ten mixed monomials form the projection kernel. Reaching rank 18 safely ends the span construction. All lower ranks are retained.

For every g, 97,500 patterns have unequal lifts in some matched duplicate pair outside g's row; the respective U ranks 12,14,15,16,17,18 have counts 8,16,312,310,3912,92942. None allows a nonrigid projection (bar(a) different from 2 bar(y_g)), independently corroborating A44. Unlike that proof, the program also checks all 157 other patterns. The numbers allowing nonrigid projections for g=0,...,11 are 9,9,6,6,5,5,5,5,8,8,8,8. Extend each such pattern by all five possible lifts of y_g, and renormalize using the lexicographically first independent projected triple among all twelve singleton positions. There are exactly 213 global normalized patterns, including the zero pattern. Every actual compression outside this set has all projected pairs rigid. This follows by applying the g-specific normalization to any hypothetical nonrigid pair and inverting the shear/scaling; the global normalization is invariant under exactly these transformations.

If all projected pairs are rigid, their six possible vectors have codes 9,16,110,35,106,31. Their six coordinates (three vector, three moment) are the columns below:

    (4,1,0,3,0,0), (1,3,0,0,3,0), (0,2,4,1,4,0),
    (0,2,1,1,4,0), (1,1,4,0,0,3), (1,1,1,0,0,2).

Equation (M) forces all six nonnegative multiplicities to be 4 modulo 5 (invert the 6×6 matrix, or use the included Lean budget theorem). Their sum would be at least 24, not 13. This is an independent literal-coordinate version of A41's covariance shortcut, eliminating the need for the A44 rigid-product factorization scan.

## New treatment of the exceptional full-span lifts

A globally normalized lift tuple has singleton span four iff it is not the zero tuple. For each of the 212 nonzero exceptional patterns and every g, enumerate all a allowed by (G), then impose an independent stronger linear quartic gate. Write the centered signed coefficient after deleting a as P(v)=C(v,v,v,v)/24 + K(v) + c with K homogeneous quadratic. The 35 symmetric C coefficients, 10 quadratic coefficients and constant are independent unknowns (46 total). For each actual binary-zero singleton mask E, the deleted coefficient at -sum_E y is exactly delta_empty, including zero at the full mask: the omitted actual pair makes every otherwise-selected position set proper. In centered coordinates this gives

    P((sum y + a)/2 - sum_E y)=delta_empty(E).           (Q)

The 20 contractions C(a)=T and all 61 avoiding equations are imposed. Also q(t)=q_i(t)-q_i(t-a), so in centered coordinates

    P(v+a/2)-P(v-a/2)=T(v,v,v)+v_y.

Evaluate this identity on the four coordinate axes; these are additional necessary linear equations. The quartic evaluation coefficient for a sorted index multiset I is C_I / product_j (mult_I(j)!), not C_I itself, since the top term is C(v^4)/4!. All denominators are units in F5. Every row of this system follows from the actual pair product; accepting a merely consistent system deliberately relaxes actual pair realizability. Gaussian elimination uses exact residues and rejects only an all-zero coefficient row with nonzero right-hand side.

Union the resulting full pair domains over g, forgetting type multiplicities. 189 of the 212 tuples now have only rigid projected values. For each remaining tuple, a 13-step exact DP in F5^6 (three coordinates of the projected total and three covariance coordinates) starts at zero and adds each allowed projected state; ten more tuples cannot reach (3,0,0,0,4,0). Thirteen remain, with full domains of size 33 to 39. The following table records every terminal lift tuple and the number of visited depth-11 and depth-12 states:

| normalized lifts | domain | depth 11 | depth 12 |
|---|---:|---:|---:|
| 000000000001 | 39 | 324 | 0 |
| 000000000010 | 39 | 324 | 0 |
| 000000000011 | 33 | 0 | 0 |
| 000000000100 | 39 | 399 | 0 |
| 000000001000 | 39 | 399 | 0 |
| 000000001100 | 33 | 0 | 0 |
| 000000010000 | 38 | 1 | 0 |
| 000000100000 | 38 | 1 | 0 |
| 000000114400 | 33 | 0 | 0 |
| 000001000000 | 38 | 1 | 0 |
| 000001441144 | 38 | 1 | 0 |
| 000100000000 | 34 | 123 | 0 |
| 000100110011 | 34 | 72 | 0 |

## Exact terminal and soundness

Let A be the full union domain (nonzero vectors of F5^4). For each a attach the seven-coordinate state (a,T(a,a,e0),T(a,a,e1),T(a,a,e2)). A necessary condition on 13 pairs is sum of these states (S,0,4,0). The suffix reachability array R(i,k,s) starts with R(i,0,0)=true and no positive length at i=|A|; it obeys R(i,k,s)=R(i+1,k,s) OR R(i,k-1,s-state(A_i)). This permits repetitions and contains every sorted suffix, independent of any subset-sum restrictions. Test it before every DFS extension.

The DFS enumerates nondecreasing multisets in A, using the exact 625-bit set of all subset sums of a prefix (including zero). For nonempty proper binary-zero singleton masks E define F_E=-sum_E y. Any nonempty subset of pairs summing to 0 or F_E is forbidden by original minimality. A proper pair subset also cannot sum to S, since its nonempty complement would sum to zero. On adding a, the new sums containing that position are precisely a+old; reject iff this intersects the forbidden set (including S before the thirteenth position). The new bitset is old union (a+old). Repeated identical positions are therefore handled, not deduplicated as a sequence. At most four positions can lie on any one projective line, since five terms in C5 have a nonempty zero-sum subsequence by the prefix-sum pigeonhole principle. No other pruning is used. Each valid multiset has a nondecreasing ordering and every prefix survives all three necessary tests; therefore a zero depth-12 census rules out length 13.

All terminal censuses have zero depth-12 visits, proving the new full-span theorem. The remaining zero lift tuple is deliberately left to the span-three swap argument above, not treated as an excluded full-span case.

## Reproduction and formal scope

The [standalone C++17 checker](../sims/rank3_fullspan42.cpp) regenerates all class lists, lift normalizations, exceptional domains, moment states and terminal searches without author-census inputs. Locally:

    g++ -std=c++17 -O3 -Wall -Wextra -Werror sims/rank3_fullspan42.cpp -o /tmp/rank3_fullspan42
    /tmp/rank3_fullspan42

Exit 0, approximately 19 seconds, final line PASS: no full-singleton-span rank-three compression in the normal form. The [Lean core](../sims/Rank3FullSpan42.lean) was checked locally using Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true. Six declarations (literal projection, moment table, arbitrary natural-count rigid budget, binary mask cardinality, total singleton projection, generic subset-sum-by-sublist specification) compile and report only standard axioms (propext and Quot.sound, or none). In particular the budget theorem assumes natural counts, not arbitrary field residues, and the subset-sum theorem explicitly quantifies over actual sublists. The compiled finite census and polynomial/group-algebra bridges are not themselves fully formalized in Lean. The original C10 candidate remains uncounted pending full-chain independent reviews and source priority.
