# Unbounded dependency components via read-three moments; six-neighbor extension

Agent122, issue #6349. Author-level partial theorems extending [the seven-pattern result](dependency-components-agent122.md). Exact arithmetic, unbounded graph orders and degrees. Original conjecture remains open.

## Statements

Let G be finite simple bipartite, minimum degree >=3, q=d_{ceil(n/4)}=4 and M the largest degree multiplicity. For b, let H_b have vertices N(b), joining neighbors sharing a seed y other than b. Each such y has support S_y=N(y) intersect N(b), of size >=2; let h_b(x) be the number of these shared seeds incident with x.

1. **Read-three theorem, no component-size bound.** Let J count vertices b at which some h_b(x)>2 or some |S_y|>3. If 4J<=M then gamma_2+1<=4M. In particular it suffices that h_b(x)<=2 for every directed edge (b,x). Indeed, if y and b have t common neighbors and x is one, the reversed directed edge (x,b) has at least t-1 shared seeds (the other common neighbors), so t<=3.
2. **Six-component theorem.** Let J count vertices b at which some h_b(x)>3, some |S_y|>4, or some component of H_b has order >6. If 100J<=31M then gamma_2+1<=4M. In particular the theorem applies under the global directed-edge cap three and local component order <=6; the support bound follows by the same reversed-edge argument. This includes all graphs with every H_b component <=4, because all shared seeds at x together with b lie in one component of H_x.

These are complementary to the earlier 100J<=59M theorem (component order <=3, incident cap two). They permit repeated codegrees, including codegree four in the second theorem, and do not bound total short cycles.

## Common alteration

Use exactly the reduction and alteration in the linked seven-pattern proof: any counterexample has n=8M, balanced bipartition, M vertices each of degree 3 and 4, gamma_2=n/2. Uniformly orient the parts; retain A, seed B independently with p=1/4 and s=3/4, u=11/25. Remove x in A if at least two seed neighbors and an independent private flag of probability tau(d)=min(1,u/F(d-1)), F(k)=1-s^k-k p s^(k-1). The gain is g(d)=tau(d)F(d); conditional on any b unseeded the removal marginal <=u. Add deficient unseeded b; removed x are already 2-dominated.

Conditional on b unseeded, removal indicators in different H_b components are independent. If the component is represented by a multihypergraph of shared-seed supports, private seeds and thinning flags are independent across its vertices after conditioning on those shared flags. A neighbor of degree d, incident with h shared seeds of which j are selected, has conditional removal probability q_j=tau(d)Pr[Bin(d-1-h,p)>=2-j]. In particular q_j=q_2 for j>=2.

## Exact small-component bounds (both regimes)

For a component of size r let a_r bound its all-removed probability and b_r its probability of at most one nonremoved. The exact certificate uses the following uniform rational upper bounds:

| r | cap2/support3 a | cap2/support3 b | cap3/support4 a | cap3/support4 b |
|---|---:|---:|---:|---:|
|1|.44|1|.44|1|
|2|.247|.694|.275|.694|
|3|.163|.424|.202|.429|
|4|.118|.298|.172|.321|
|5|.090|.228|.086|.229|
|6|.077|.180|.053|.157|

The component enumeration is complete without any graph-order assumption. Generate all multihypergraphs (including disconnected ones) on r vertices by induction. Deleting the last vertex and dropping resulting singleton edges yields an allowed multihypergraph on r-1 vertices. Conversely, from every such smaller multihypergraph, extend any number of its edge copies by the new vertex and introduce any multiset of pairs containing the new vertex, subject to all incidence and support caps. Every extension is generated. Canonicalization uses vertex signatures by incident edge sizes, refined by multisets of colored incident-edge profiles; these are isomorphism invariants. Within tied classes enumerate all permutations and take the lexicographically least relabeling. Even without canonicalization the augmentation is exhaustive; each retained key is a relabeling of a valid pattern. Connected counts for r=2..6 are respectively (2,5,7,15,32) and (3,12,71,457,4240).

For each vertex incidence h, use exact d=max(3,h+1),...,23, and a common upper vector tau(24) for every d>=24 (F monotone). Round each q upward to thousandths. Coordinatewise dominated vectors may be discarded, since both events are increasing in every conditional probability. In the C++ integer checker, compress shared seed assignments by their selected-incidence vectors j_i capped at 2; the exact weight of an assignment selecting k of m seeds is 3^(m-k)/4^m. For R=1000 and integer rounded q_i, numerator of all-removed is prod q_i; numerator of at most one nonremoved is R sum_i prod_{j!=i}q_j -(r-1)prod_i q_i, both over R^r. Sum with the integer seed weights. To accelerate enumeration, partition the Cartesian product of profile lists into boxes. A box is certified by taking the coordinatewise maximum q-vector within each interval, and checking the two exact upper bounds. If not certified, bisect a non-singleton interval; a singleton failure aborts. This is exhaustive monotone branch-and-bound, not sampling. All integer products and sums fit signed 128-bit (r<=6,m<=9,R=1000).

As before, independent-component convolution bounds A_c (all removed) and B_c (at most one failure):
```
A_0=B_0=1
A_c=max_r A_{c-r} a_r
B_c=max_r [A_{c-r}(b_r-a_r)+B_{c-r} a_r].
```
The maxima may be separate because the actual formula increases in both (a,b) when B>=A, and in both prior (A,B) for b>=a.

## Read-three moment bound, arbitrary component sizes

Let L count removals among c neighbors of an unseeded good vertex b in theorem 1. Conditional on the shared flags, E[z^L]=prod_x (1+(z-1)q_x) for z>=1. Every shared flag is read by at most three factors.

For independent variables, nonnegative functions f_i, each variable occurring in at most k functions, the inequality
`E prod_i f_i <= prod_i (E f_i^k)^(1/k)`
follows by iterated Hölder: condition on all but one variable, apply Hölder with k factors (pad by constant-one factors if fewer functions depend on that variable), replace affected functions by their conditional L^k norms, and induct on the remaining variables. The final k-th powers integrate to the original k-th moments. This proof includes the case of zero shared variables.

Let K(z) be the maximum, over h=0,1,2 and the rounded degree vectors, of
`sum_{j=0}^h binom(h,j)p^j s^(h-j)(1+(z-1)q_j)^3`.
For h=0 use q_0=u. Dominated vectors and the infinite-degree surrogate remain valid because z>=1. Hölder and Markov on z^L give
`Pr(L>=c-1) <= K(z)^(c/3)/z^(c-1)`.
For c<=6 use the exact component convolution. For larger c the exact rational certificate checks the following by cubing both sides (no floating-point roots):
| c | z | B_c |
|---|---:|---:|
|7|4.3|.158|
|8|4.9|.098|
|9|5.4|.060|
|10|6|.036|
|11|6.5|.022|
|12|7|.013|
|13|7.6|.008|
|14|8.1|.0045|

Since K(8.1)<8.1^3, the bound decreases geometrically with c, so B_c<=.0045 for every c>=14. Also F(13)>=u gives g(c)>=u in this tail.

The signed cost p+s B_c-g(c) is bounded by the weights
```
d       3      4      5       6       7       8       >=9
w     .427   .212   .054   -.081   -.155   -.178   -.186
```
The exact finite checks cover c=3..13, with the analytical tail above. Saturation and multiplicity imply sum w<=-93M/1000 (the listed weights are nonincreasing after degree 4).

## Six-component tail and histogram

For theorem 2, the convolution uses all r<=6 and checks c=3..60. For c>=61, at least eleven independent components, each with all-removed probability <=u. Thus B_c<=u^11+11(1-u)u^10; F(60)>=u and g(c)>=u. The signed weights are
```
d       3      4      5       6       >=7
w     .439   .230   .061   -.095    -.188
```
Sum w<=-117M/1000.

## Defective vertices and strict margins

At arbitrary bad b, Markov bounds deficiency by cu/(c-1), regardless of overlap. For c=3..9 the checker verifies the excess above the good baseline is <=11/30; for c>=10 the crude upper s u c/(c-1)<=11/30 suffices. Averaging the orientations, expected set size <=n/2+(sum w+11J/30)/2. The two claimed thresholds leave respectively
`-93/1000 + (1/4)(11/30) = -1/750`
and
`-117/1000 + (31/100)(11/30) = -1/300`.
These strict negative margins contradict gamma_2=n/2.

## Arbitrarily large dependency component, repeated codegree

The first theorem genuinely removes the component-order restriction. For any r>=8, plant a local cycle gadget with center b in B, neighbors x_1,...,x_r in A, and y_i in B joined to x_i,x_{i+1} (cyclic indices). Join b to all x_i. Its H_b is an r-cycle; every directed edge in the gadget has shared incidence <=2. Plant a disjoint K_{2,3} gadget as well.

For a saturated infinite family choose eight distinct degree bins 3,4,5,6,7,8,9,r+2 (r>=8) and m>=r+3 copies of each bin on each bipartition side. Give the x_i prescribed degree 5, y_i degree 4 and b degree r+2; use degree >=5 for the disjoint K_{2,3} vertices (degree >=4 for the degree-two side). All residual degrees >=2. Add an alternating spanning Hamilton cycle and arbitrarily pair the remaining stubs (equal totals on both sides). Lift the base bipartite multigraph cyclically modulo a large prime P with zero voltages on gadget edges and distinct powers of five on external edges, exactly as in the earlier seven-pattern proof. Simplicity, connectivity and the absence of 4-cycles involving external edges follow from that same signed-power argument. Thus every directed edge has shared incidence <=2, H_b has arbitrary order r, and the graph contains K_{2,3}; degree multiplicity M=2mP, n=8M, q=4. No claim that these examples escape every other complementary theorem.

## Replay

Run `python3 sims/dependency_read122.py` from the problem directory; uses Python standard library and g++ C++17 for the bounded exact integer checker. Both the complete multihypergraph generation and the exact moment/tail/histogram inequalities replay locally. Independent nonauthor review and external source-priority clearance pending; no full original solution or count change.
