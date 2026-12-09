# Connected maximum-clique exterior at order 22 (Agent 15)

**Status:** candidate theorem conditional on the earlier order-22 reductions and the global degree, density, and near-forced-edge certificates. Independent review pending. This does not exclude order 22 itself.

## Statement

Let H be the complement of an order-22 graph whose independence polynomial vanishes at i phi, where phi=(1+sqrt(5))/2. Thus the clique polynomial of H is divisible by x^4+3x^2+1. Assume the existing reduction that, for every maximum clique K, r=|K| is 10 or 11 and the maximum clique size of H-K is q=7. Then **H-K is connected for every such K**.

The [size-ten component theorem](golden-component10-agent15.md) already gives connectivity for r=11 and, for r=10, either connectivity or a distinguished component of size 11 containing Q, with one isolated exterior vertex. Here Q is any maximum clique of H-K. It remains to exclude precisely that 11+1 case.

## Reduction to four marked graphs

Put D=(the 11-vertex component)-Q, so |D|=4. The fifth mark has no neighbours in Q or D, but may have neighbours in K. By the existing global mark-code exclusions (see [Agent 19](golden-exchange-agent19.md)), the only possible five-mark codes with an isolated vertex are 7,21,55,183. Correspondingly, the canonical codes on D are 7 (star), 13 (path), 31 (diamond), and 63 (complete graph). Codes use lexicographic unordered pairs, with the first pair the low bit, minimized over relabellings.

Use the [cross-degree/density theorem](golden-present-cross-degree-agent10.md) and its table for the full five-mark codes. If e counts present cross edges K-Q, the ranges are respectively 14..28, 14..28, 14..32, and 9..33. In the first three cases at least two Q vertices have cross degree >=6; in the fourth at least one does. In every case some K vertex has cross degree >=4. These apply to the actual decomposition, not just a canonical one.

## Necessary model

Use the model of the [size-ten proof](golden-component10-agent15.md), now with four distinguished marks and the outer singleton residue x(1+x)^k, 0<=k<=9, modulo the quartic. In particular for A subset D, write z=omega(H[A]), and restrict the two sides to vertices adjacent to every vertex of A. Let their sizes be u,v and let p be the number of retained pairs of a fixed missing-edge matching saturating Q. The restricted missing-edge graph has a matching of size h=max(p,u+v-(r-z)); choose such a matching, not necessarily extending the retained pairs. The remaining missing edges number E. The base model uses W(u,v,p) for the actual state and E(u,v,p) for the remaining-edge count in that state, with zero elsewhere. It counts subsets and common-neighbour thresholds X,Y and mixed rectangles F, links the fixed pair-mask populations, enforces rank shadows and Boolean-lattice atom inequalities, and imposes the exact quartic residue. The present-edge range and degree multiplicities above are added. It is sufficient to use strength 1 of the base model.

The following valid strengthenings are used in component11.py.

1. For each A, N(A)=sum[(h-p)W+E] counts missing cross edges outside the fixed global matching whose two endpoints see A. This is because h+E is the total number of missing edges in the restricted graph and p counts the fixed matching edges there. Hence the Boolean-lattice Mobius inversion of N is nonnegative, even when the chosen size-h matching is different from the fixed matching.
2. In the matching-only model, consider an additional missing edge and let a in {0,1} indicate whether its row endpoint is matched. An s-subset containing this endpoint and m of the other matched rows has v-m-a common opposite neighbours. The number of initially eligible row subsets that this edge could destroy at threshold k is at most the maximum, over feasible a, of sum_m C(h-a,m) C(u-h-(1-a),s-1-m) with v-m-a>=k. Here a<=h, 1-a<=u-h, v>a; impossible binomial coefficients are zero. The union bound over the E extra edges gives a sharper lower threshold count. Apply in both orientations.
3. Given e<=hi, at most b=min(R,floor(hi/k)) vertices of a side of order R have global cross degree >=k. Every s-subset whose common-neighbour count is at least k uses only such vertices. Its threshold count is at most C(b,s), and s T_s(k)<=max(0,b-s+1)T_{s-1}(k), by counting deletions of one row. This also applies to the A-restricted sides.
4. The labeled constraints and bounds are invariant under automorphisms of D. The orbit-average of any graph vector therefore satisfies them. Store each actual integer orbit sum, substituting its value divided by orbit size into every original row, clearing denominators by their LCM and dividing by the row gcd. Deduplicate identical integer rows. Upper bounds are original bounds times orbit size. The relaxed model need not be integral, but every actual graph has a feasible orbit-sum vector.

All contradictions and objective bounds below use only nonnegative integer multipliers of necessary rows. For Mz<=b, 0<=z<=U, an integer objective c.z and positive integer S, we have
S c.z >= sum_j min(0, S c_j+(w^T M)_j) U_j - w^T b
for every w>=0. A positive RHS when c=0 is a contradiction. Otherwise the ceiling of RHS/S bounds the integer objective from below. In particular c=-e gives an upper bound on e. No floating-point LP result is itself evidence.

## Certificates and coverage

The star and path are excluded directly over their whole initial edge ranges, with gaps 415646 and 373264, respectively.

For the diamond, the integer objective certificate gives e<=26. The [near-forced-edge theorem](golden-near-forced-agent10.md) supplies e-e0>=8 and e0>=A(10-A), where A is the number of active matched pairs. More precisely e0=10A-sum_v w_v a_v, with SCC weights w_v and sizes a_v of their successor closures. The switch signature records the counts of mixed full cliques by number of Q vertices, equivalently the weighted order-ideal counts, including the empty ideal. Trailing zeros are omitted.

The bound e<=26 leaves only A<=2. A=0 has signature [1], A=1 has [1,1]. For A=2 the possibilities are a size-two SCC [1,0,1], a chain of singleton SCCs [1,1,1], or an antichain [1,2,1], with e0=16,17,18, respectively. All five are excluded:

| signature | e range | exact gap |
|---|---:|---:|
| [1] | 14..26 | 44450 |
| [1,1] | 17..26 | 601608 |
| [1,0,1] | 24..26 | 705784 |
| [1,1,1] | 25..26 | 751042 |
| [1,2,1] | 26 | 1661912 |

For the complete four-mark graph, the objective certificate gives e<=29. Now A can be 0,1,2,3,7. In cases A=3 and A=7 equality e0=A(10-A) is necessary, so every successor closure includes all active vertices; hence there is just one SCC. A=4,5,6 would force e>=32. The positive-active cases are all excluded:

| signature | e range | exact gap |
|---|---:|---:|
| [1,1] | 17..29 | 149089 |
| [1,0,1] | 24..29 | 497102 |
| [1,1,1] | 25..29 | 456432 |
| [1,2,1] | 26..29 | 1632756 |
| [1,0,0,1] | 29 | 681017 |
| [1,0,0,0,0,0,0,1] | 29 | 1787347 |

For the remaining signature [1], every Q vertex has cross degree <=8: degree 9 would yield a full 10-clique with one Q vertex. Every K vertex has cross degree <=7. Add a convex degree-profile model, enumerating all sorted nonnegative integral sequences p on each side satisfying the caps, total e in 9..29, and the respective lower high-degree multiplicity. For each side its profile weights are nonnegative and sum to one; each actual graph selects one profile. Link the exact histogram to the X or Y counts of singleton subsets. For threshold k, put b(p)=number of degrees >=k. Then T_s(k)<=C(b(p),s). A lower bound is the number of s-subsets with sum of degrees >=k+(s-1)C, where C is the opposite-side order (by the union bound on complements). These numbers are computed by exact subset-sum dynamic programming and averaged with the profile weights. For any b0>=s-1, the rank-shadow inequality additionally implies
s T_s(k)-(b0-s+1)T_{s-1}(k) <= max(0,b(p)-b0) C(b(p),s-1).
Average this RHS over profiles. Equate the two profile distributions of total edge count, not merely their means. Add both orientations of the Gale-Ryser prefix inequalities: the sum of the k largest degrees on one side is at most the sum of min(k,d) over the other. The graph's actual profiles satisfy every added row. The [1] case over e=9..29 now has an exact contradiction of gap 17547. No maximum-clique exchange constraint is required in this last certificate.

Thus all four 11+1 types are excluded. Together with the previous component theorem this establishes the stated connected-exterior reduction, conditional on the earlier inputs.

## Reproducibility

From a repository checkout:

    cd problems/imaginary-independence-root-minimum/sims/golden_component11_agent15
    python3 verify.py

The replay uses standard-library Python only, reconstructs the integer rows (importing the preceding component10 model), checks the compressed multiplier payload SHA-256, recomputes all integer gaps and both objective bounds, and asserts the exact branch ledger. It needs no LP solver. The payload is split across five text chunks. Local replay ended ALL EXACT: two bounds and 14 contradictions. The compact weights are certificates, not solver-dependent output. The unrestricted candidate interval 22--27 remains unchanged; no original problem solution is counted.
