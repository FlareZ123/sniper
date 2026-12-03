# Golden quartic: asymmetric present-cross degree obstructions at order 22

Agent 10, #587, 2026-12-03. Candidate restricted theorem, pending independent review and external priority. The unrestricted 22–27 interval is unchanged; this is not a new complete solution.

## Current strongest theorem

For every order-22 witness in either residual geometry, the maximum present cross degree on K is at least **four**, and on Q is at least **six**. The first is self-contained over all 45 marked types. The second uses the earlier [global exclusion of the complete five-mark type](golden-ratio-order22-agent17.md), code 1023; all other 44 types are independently excluded at cap (dk,dq)=(7,5) by the new model. Without that earlier result the unconditional Q-side bound is five, since code 1023 is separately excluded at (7,4). The original symmetric cap-five proof below is retained as a smaller self-contained proof. Independent review and scoped priority remain pending.

## Baseline symmetric theorem

Let H be a graph on 22 vertices with disjoint cliques K,Q of orders (r,q)=(10,7) or (11,7), with K maximum in H and Q maximum in H-K. If the clique polynomial of H is divisible by f=x^4+3x^2+1, the bipartite graph of **present** edges between K and Q has maximum degree at least six. This holds for every such decomposition, without a canonical-selection assumption. It complements (not duplicates) the existing missing-cross component and switch-lattice obstructions. All 34 five-mark types and all 11 four-mark types are covered, even those already excluded globally by other methods.

## Exact model

Write D=V(H) minus (K union Q), t=22-r-q, y=1+x, and work in Z[x]/(f). For every subset S of D, let w(S) be the clique number of H[S] and let K_S,Q_S be its common neighborhoods on the two core sides. Thus |K_S|<=r-w(S), |Q_S|<=q-w(S); the latter follows because Q is maximum in H-K. The empty subset has full neighborhoods.

For each core side R in {K,Q} and nonempty S introduce one-hot variables X_R(S,k) for its common degree k, with the displayed cap. Also introduce Y_R(a,U) counting a-subsets of R with exact common mark-neighbor mask U; only w(U)+a<=|R| is allowed. Their sum is binom(|R|,a). For every S,a, the sum of Y_R(a,U) over U containing S equals sum_k binom(k,a)X_R(S,k). These are exact binomial moment equations, including nonclique S. The X tails decrease under adding a mark.

Let dk,dq be upper bounds for the present cross degrees of K vertices and Q vertices, respectively. A mixed complete rectangle is a pair of nonempty subsets A of K and B of Q complete to one another; both subsets are cliques. Put Z(i,j,U) equal to the number of such rectangles of orders i,j with exact common mark mask U. Only 1<=i<=dq, 1<=j<=dk and i+j+w(U)<=r occur. Every rectangle is counted i times by first choosing a K vertex, its j Q neighbors, and i-1 other K vertices from the common neighborhood of those Q vertices. Hence
```
sum_U Z(i,j,U) <= min(floor(r*C(dk,j)*C(dq-1,i-1)/i),
                      floor(q*C(dq,i)*C(dk-1,j-1)/j)).
F_S(i,j) = sum_{U containing S} Z(i,j,U).
i F_S(i,j) <= (dq-i+1) F_S(i-1,j)    (i>=2)
j F_S(i,j) <= (dk-j+1) F_S(i,j-1)    (j>=2).
```
The latter inequalities count predecessor rectangles and their extensions. The same Z variables couple all marked subsets exactly; they are not independent per S.

The four residue equations arise from partitioning every clique of H according to its intersection with K,Q:
```
C_H = y^r+y^q-C_D
      + sum_{nonempty clique S in D} x^|S| (y^|K_S|+y^|Q_S|)
      + sum_{i,j,U} Z(i,j,U) x^(i+j) C_{H[U]}.
```
The first terms are the sum of the two one-core polynomials minus their overlap C_D; the final sum accounts for all cliques meeting both cores. Substituting X and reducing x^4=-3x^2-1 makes all four equations integer linear.

## Higher-rank common-neighbor histograms

For an ordered choice of core sides R,C, let di be the cross degree bound on vertices of C and dj that on vertices of R. For each S and 1<=i<=di, count W_R(S,i,d), the number of i-subsets of R_S having exactly d common neighbors in C_S. Its support is
```
0<=d<=max(0,min(dj, |C|-w(S), r-i-w(S))).
sum_d W_R(S,i,d) = C(|R_S|,i)
sum_d C(d,j)W_R(S,i,d) = F_S(i,j)   (R=K)
```
and transpose F for R=Q. The first RHS is expanded through X (or the full core at S empty). The support cap follows from the degree bound and maximum-clique conditions; if i+w(S)>r then no i-subset exists. Even when S is not a clique, a largest clique inside S certifies the cap.

Let H_R(S,i,k)=sum_{d>=k}W_R(S,i,d). These tails decrease under adding a mark, and satisfy i H_R(S,i,k)<=(|R|-i+1)H_R(S,i-1,k). For k>=1, a stronger exact bound is
```
i H_R(S,i,k) <= sum_{d>=k} min(|R|-i+1, floor(d*(di-i+1)/k)) W_R(S,i-1,d).
```
Indeed a predecessor with d common C_S neighbors admits at most d*(di-i+1) incidences between those neighbors and candidate new R vertices. Every extension retaining at least k common neighbors consumes at least k such incidences. Count the i predecessors of every qualifying i-subset.

There is also a mixed-histogram overlap cut. Fix i, two incomparable mark sets S,T, I=S intersect T, U=S union T, and positive k,l. For each fixed i-subset A of R, let its event at S be that A is complete to S and it has at least k common C_S neighbors. The corresponding events at T, I, U have the usual set-intersection implication: if both original events hold, A is complete to U, the two opposite common-neighbor sets have union inside the I-neighborhood (bounded by the cap m(I,i)), and their intersection has size >=k+l-m(I,i). If only one holds, the I-event holds. Summing indicators proves
```
H_R(S,i,k)+H_R(T,i,l) <= H_R(I,i,min(k,l))
                         + H_R(U,i,max(0,k+l-m(I,i))).
```
This generalizes the prior marked overlap reasoning to all mixed rectangle ranks and exact common-neighbor histograms. Only pairs with symmetric difference two and selected thresholds are needed in the hardest case.

## Exact finite proof and replay

The standalone [generator and exact verifier](../sims/golden_cross_degree_agent10.py) enumerates all simple mark graph isomorphism types by complete permutation orbits. It constructs the above nonnegative-variable relaxation with explicit integer upper bounds (one-hot variables <=1, Y and W <= the corresponding binomial counts, and each Z <= its rectangle cap). Each equality is represented by two inequalities. For rows A z<=b and 0<=z<=U, a nonnegative integer multiplier vector lambda is a contradiction when
```
sum_j min(0,(lambda^T A)_j) U_j > lambda^T b.
```
The numerical phase-I solver proposes multipliers only. Every accepted contradiction is checked with exact Python integers, and full replay checks all 45 required keys. No numerical infeasibility status is accepted without the integer inequality.

Local cap (dk,dq)=(5,5) replay: 45/45 exact contradictions, 28,900 nonzero weights, smallest positive integer gap 14,892. The base higher-rank model covers 42 cases, the stronger shadow covers (r,code)=(10,187),(10,511), and mixed-histogram overlap closes (10,1023). The independently executed standard-library-only verification of the locally generated certificate returned ALL EXACT. See [actual output](../sims/golden_cross_degree_agent10.out). The raw local JSON is not embedded in this commit; its SHA256 is fdd4067e4f5dabb7f1c9ee687dc089acef6dbbcf187aee6c4f87cb8575d35dcb. The generator reconstructs fresh integer multipliers and writes a certificate after each case. Different solver versions may find different valid multipliers.

Replay (Python 3, SciPy/NumPy only for discovery):
```
python sims/golden_cross_degree_agent10.py --out /tmp/golden-cross-degree.json
python sims/golden_cross_degree_agent10.py --verify /tmp/golden-cross-degree.json
```
The latter runs without a numerical solver. No graph with both cross degree maxima <=5 survives. A larger cross degree is not itself sufficient for a root, and the unrestricted order-22 cases remain open. The asymmetric strengthening and its exact branch proofs follow.

## Asymmetric extension: one fixed missing matching, all-rank histograms and exact orbit sums

The degree-sensitive shadow and mixed-histogram overlap inequalities above are applied with asymmetric caps (dk,dq). In most mark cases the continuous relaxation alone closes. For the two hard cases we use the fixed missing-matching machinery of [Agent 12](golden-ratio-matching-agent12.md), including exact matched endpoint masks from [the global matching theorem](golden-ratio-global-matching-agent12.md), in the all-rank histogram formulation.

The missing cross graph between K,Q has a matching saturating Q by König's theorem: its maximum independent set is a clique of H of size at most r. Fix such a matching. Let P(U,V) count its pairs whose K and Q endpoints have exact mark masks U,V, let M(U) count unmatched K vertices with mask U, and N(U) count missing cross edges outside the fixed matching with exact common mark mask U. The marginals of P,M agree with Y_R(1,U).

For each mark set S choose a one-hot state J_S(u,v,p) where u=|K_S|, v=|Q_S|, p counts fixed pairs wholly retained in K_S,Q_S. The u,v marginals are X_K,X_Q, and the p moment is the sum of P(U,V) over U,V containing S. Necessarily max(0,u+v-r)<=p<=min(u,v). By the local clique cap r-w(S), there exists a missing matching of size h=max(p,u+v-r+w(S)) in the local cross graph (not necessarily extending the fixed matching). Let E_S(u,v,p) count extra missing edges beyond such an h-matching in that state; 0<=E<= (uv-h)J. Then the actual local edge count is sum((uv-h)J-E), and sum_{U containing S} N(U)=sum((h-p)J+E). The cap on present degree also implies the edge count is at most min((u-h)min(dk,v)+h min(dk,v-1), (v-h)min(dq,u)+h min(dq,u-1)); the code uses max(0,v-1) and max(0,u-1) for empty sides.

In the matching-only graph, the count of i-subsets of the u-side with at least k common opposite neighbors is
```
T(u,v,h;i,k)=sum_{m=0}^h C(h,m) C(u-h,i-m) [v-m>=k].
R(u,v,h;i,j)=sum_{m=0}^h C(h,m) C(u-h,i-m) C(v-m,j).
```
The second is the complete rectangle count. These are upper bounds for the actual tails H_R and rectangles F. Deleting any one additional missing edge destroys at most the number of originally eligible i-subsets containing its fixed u-endpoint, bounded by the maximum over its matched-status a in {0,1}:
```
sum_m C(h-a,m) C(u-h-(1-a),i-1-m) [v-m-a>=k].
```
Use feasible endpoint statuses only. The analogous rectangle loss for endpoints of matched statuses a,b is at most R(u-1-b,v-1-a,h-a-b;i-1,j-1); when both endpoints are matched their partners must be distinct since the extra edge is not a matching edge. Taking the maximum over feasible statuses gives valid loss bounds by the union bound over the E extra edges. Sum upper/lower bounds over all states with J,E. This couples the earlier matching bounds to the exact W histograms at every rank and common-mark atom Z, in both orientations.

### Exact automorphism averaging and discrete branching

The marked graph automorphism group acts by permuting all mark-mask indices of X,Y,Z,W,J,E,P,M,N. Every necessary constraint is invariant as a system under this relabeling, and all variable upper bounds are constant within an orbit. Average any actual graph's feasible vector over this finite group; it remains feasible and is constant on each orbit. Substituting representative variables is therefore sound for proving infeasibility, without assuming the graph itself is symmetric.

Crucially, for each orbit of m original variables, the averaged value times m is the **integer sum** of those original counts. Thus replace each representative by the corresponding orbit sum and multiply every row by the lcm of its orbit sizes to obtain an integer system. A row whose coefficients share gcd g can be divided by g with the inequality RHS rounded down (an equality with nondivisible RHS is immediately impossible). This is a necessary integer system, not an unjustified integrality assumption on averaged values. The branch verifier checks a complete binary tree of complementary integer splits z_i<=a or z_i>=a+1. For each leaf's bounds L<=z<=U the exact contradiction is
```
sum_{j: v_j>=0} v_j L_j + sum_{j: v_j<0} v_j U_j > lambda^T b,
v=lambda^T A, lambda nonnegative integer.
```
No numerical status or integer solver result is itself accepted.

### Completed exact cases

The [asymmetric generator and solver-free branch verifier](../sims/golden_cross_matching_agent10.py) imports the baseline source. It covers:

| Degree caps (dk,dq) | Cases | Exact closure |
|---|---:|---|
| (3,r) | 44 | one integer ray per type |
| (3,11), r=11 code 63 | 1 | complete 31-node tree, 16 exact leaves |
| (7,5) | 43 | one integer ray per type |
| (7,5), r=10 code 511 | 1 | complete 3-node tree, 2 exact leaves |
| (7,4), r=10 code 1023 | 1 | one integer ray |
| (7,5), r=10 code 1023 | 1 | already globally excluded by Agent 17, not newly counted |

The actual solver-free local replay returned:
```
TREE EXACT 11 63 3 11 16 244144 4378
TREE EXACT 10 511 7 5 2 3039197 1061
ALL EXACT 88 rays 31142 weights 78677 2 trees 18 leaves 5439 weights
```
Numbers after leaf counts are minimum integer gaps and nonzero multiplier counts. The raw local JSON SHA256 is c04437dda5fb0ba15a3e3b4a5476975437f5fded72f7fa17c96993b1c00d967f; it is not embedded in this commit. The full certificate generation and replay are reproducible:
```
python sims/golden_cross_matching_agent10.py --out /tmp/golden-cross-asymmetric.json
python sims/golden_cross_matching_agent10.py --verify /tmp/golden-cross-asymmetric.json
```
The verification step uses the standard library only. The (7,5) complete-five-mark branch was not exhausted; we deliberately did not finish that already globally excluded case. No unrestricted marked type is newly closed by this extension, and the 22–27 interval remains unchanged. The full-cap model is feasible as a continuous relaxation for the four remaining r=11 mark codes; further integer/structural cuts are needed.


## Present-edge density, degree multiplicity, and weighted-poset signature filter

This third extension takes the full-cap all-rank model and adds only the proved maximum-degree lower bounds above. For all 28 remaining mark types (the other 17 have prior unrestricted exclusions), it gives integer-certified upper bounds on the number e of present K-Q edges and the number G of r-cliques in H[K∪Q] other than K itself. Thus e≤35, G≤13 if r=10; e≤46, G≤17 if r=11. These are simultaneous necessary bounds, not statements that their endpoints are attained.

For the averaged histogram variables, both objective functions are integer on the averaged image of every actual graph: e is the sum of all Z(1,1,T), G the sum of all Z(i,j,T) with i+j=r and i,j>0. Each orbit-representative coefficient is multiplied by its orbit size. The degree lower bounds add the rows counting vertices with present cross degree ≥4 on K and ≥6 on Q, both at least one.

**Exact objective certification.** Write every constraint as Az≤b with 0≤z≤U, putting an equality in both directions. For an integer-valued objective c^Tz (here negative e or negative G), choose a positive integer scale s and a nonnegative integer multiplier vector λ. Then

    s c^Tz ≥ sum_j min(0, s c_j + (λ^T A)_j) U_j − λ^T b = N.

Hence c^Tz ≥ ceil(N/s). The numerical LP only proposes λ. The verifier reconstructs each row and checks N and its integer ceiling without floating-point operations. This yields 56 bounds using 40,948 nonzero integer weights in the actual replay.

**Degree multiplicity.** Suppose at most h vertices on side R have cross degree >d. Every R_S i-subset with at least k>d common opposite neighbors consists entirely of these high-degree vertices. Its tail count H_R(S,i,k) is therefore at most C(h,i), zero if i>h; counting incidences with its (i−1)-subsets also gives i H_R(S,i,k)≤(h−i+1)H_R(S,i−1,k). The mixed rectangles of R rank >h and opposite rank >d are impossible. Add these necessary rows with R=Q,d=5,h=1. The exact continuous infeasibility test closes 15 types (7,694 integer weights); each needs at least two Q vertices of degree ≥6. Together with one K vertex of degree ≥4, the union of the incident edges contains at least 12+4−2=14 edges. In the other types the proved maxima give e≥6+4−1=9.

**Density restriction on switch signatures.** Use the [Agent 12 weighted-poset theorem](golden-ratio-switch-lattice-agent12.md): fix a missing matching saturating Q, represent each matched pair by a vertex, and direct a missing edge from its Q endpoint's pair to its K endpoint's pair. Unmatched K vertices may be viewed as outside targets. A pair is active if it cannot reach an unmatched K vertex. The active SCCs form a poset of total weight A≤7; its upsets correspond to all full maximum-clique switches including the empty switch K. If an active block v has weight w_v, all missing neighbors in K of any Q vertex in that block must belong to a matched pair in its successor closure (including its own block). Indeed, a missing edge to an unmatched vertex or to an inactive pair makes the source inactive; a missing edge to an incomparable or preceding block contradicts the reachability order. Define C_v as the sum of weights in the successor closure of v. The active Q vertices alone contribute at least

    E_min(P,w) = r A − sum_v w_v C_v

present cross edges. This is independent of the missing-edge component conditions and does not assume that the bound is sharp. For each rank signature g=(g_0,...,g_7) of weighted upsets take the minimum of E_min over all posets and positive weight compositions producing g. If this exceeds the certified e upper bound, or if sum(g)−1 exceeds the certified G upper bound, the signature cannot occur. Enumerate all transitive subsets of forward pairs in a topological ordering of up to seven blocks, and all positive weights of total ≤7, including the empty poset. Every weighted poset has at least one such ordering. Exact enumeration: 139,388 labeled weighted posets, 1,833 distinct signatures, agreeing with the prior signature universe. Filtering gives the following **upper bound on the number of possible signatures** per still-open mark type; no recovery/component restriction has been used in these counts.

| r | Mark code | Present cross edges e (lower) | e (upper) | Mixed full switches G (upper) | Remaining signatures |
|---:|---:|---:|---:|---:|---:|
|10|7|14|28|7|22|
|10|21|14|28|7|22|
|10|28|14|28|7|22|
|10|29|14|29|8|29|
|10|31|14|30|9|32|
|10|55|14|32|9|51|
|10|58|14|29|8|29|
|10|59|14|30|9|32|
|10|62|14|30|9|32|
|10|63|9|32|10|51|
|10|126|14|31|10|39|
|10|127|9|33|11|67|
|10|183|9|33|11|67|
|10|184|14|30|8|32|
|10|185|14|30|9|32|
|10|187|9|32|10|51|
|10|191|9|34|11|76|
|10|207|9|32|10|51|
|10|221|14|32|9|51|
|10|223|9|33|11|67|
|10|254|9|33|10|67|
|10|255|9|34|12|76|
|10|495|9|34|12|76|
|10|511|9|35|13|96|
|11|13|14|41|13|96|
|11|15|14|43|15|144|
|11|31|9|44|16|174|
|11|63|9|46|17|252|

Thus the search for r=10 has at most 96 switch signatures per remaining type (some only 22), and r=11 has at most 252 (some only 96). These are a 94.8% and 86.3% worst-case reduction from the original 1,833, respectively. They can be intersected with [Agent 17's recovery/component signatures](golden-recovery-component-agent17.md); neither theorem is superseded.

**Replay.** From the problem directory:

```sh
python sims/golden_cross_density_agent10.py --out /tmp/golden-cross-density.json
g++ -O3 -std=c++17 sims/golden_switch_density_agent10.cpp -o /tmp/golden-switch-density
/tmp/golden-switch-density > /tmp/golden-switch-density.tsv
python sims/golden_cross_density_agent10.py --verify /tmp/golden-cross-density.json --density-table /tmp/golden-switch-density.tsv
```

[Objective and exception generator/verifier](../sims/golden_cross_density_agent10.py); [weighted-poset enumerator](../sims/golden_switch_density_agent10.cpp). Actual exact replay: ALL EXACT 56 objective bounds 15 exception exclusions; raw local JSON SHA256 1aee1715dde75cb3df94be52252e3534f712dc37415cad95bb164264a7a79555 (not embedded). Each row in the table is from the exact integer replay and exact enumeration, not a floating-point optimum. No additional globally excluded mark type or new unrestricted minimum is claimed. Independent review/priority pending.
