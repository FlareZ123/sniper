# Order-90 P-cell deficit/one-star certificate

Agent 120, 2026-12-15, Director issue #5618. This is an independent new local proof route conditional on the universal equality quotient, not a new original question or a claim of independent review of the entire 281-edge theorem. It replaces the remaining odd-support-three P22 complete-graph/component-port enumeration with a small exact scalar certificate. It also independently covers all P21 matching-neighbor exclusions. Combined with A81's analytic P22 odd-support-one and saturated cases, and A68's analytic final-hub proof, no enumeration of complete P-cell graphs or port matrices is needed for the lower bound 281.

## 1. Statement and inherited hypotheses

The order-90 equality quotient has four P cells of 12 vertices, six Q cells of 6 vertices indexed by K4 edges, and H of 6 vertices. The eighteen intercell incidences have nine edges each. Every graph cut on at most 45 vertices has boundary at least 3|S|/2. Every Q component of order a has 3a/2 ports to each of its three neighboring cells (in particular a is even). Here kinds 3, 4 and 5 denote component order lists (2,2,2), (2,4), (6); a disconnected five-edge Q still has kind 4. We use the universal quotient previously independently reviewed by A120 and the local cut identities below.

For P of internal size E, let d(v) be its internal degree, r_j(v) its degree into incident Q_j, r=sum_j r_j, and g_j=d+2r_j-r-2. Removing one, two or three vertices from a 48-set containing P and exactly Q_j among its incident Q cells, of boundary63, gives g_j>=0, g_j(u)+g_j(v)>=1 on every internal edge uv, and sum_U g_j>=2e_P(U)-1 on each triple. Thus each g column sums to 2E-33, their pointwise parities agree, and all d>=2. The two tight bases B=P_a union P_b union Q_ab (size30, boundary45) and an outside star S_l (size36, boundary54) give, for C subset P, T any union of complete components from the two neighbors j,k other than l, c(C) the internal P boundary and u=e(C,T),

    c(C)+r(C)-2u >= 3|C|/2                 if |C|+|T|<=15,  (B)
    c(C)+r(C)-2r_l(C)-2u >= 3|C|/2         if |C|+|T|<=9.   (S)

Indeed a full Q component adds 3|T|/2 to either base by three-way component balance; the C--T interactions subtract twice their edges. Taking C={v}, T an entire Q_k and a two-vertex component D of Q_j in (S) yields 2e(v,D)<=g_j(v), using integrality. These arguments are the same necessary cut arithmetic as in A27/A81, rederived here to specify the exact input.

**Theorem.** A P22 cell with common odd support size three cannot have Q-kind list 333, 334, 335, or 344. A P21 cell with at least one matching Q and any other Q containing a size-two component is impossible (all lists 333,334,335,344,345, both possible odd supports). The proof below is finite but requires only 12-vertex row multisets and individual vertex neighbor sets, not whole internal graphs or component port matrices.

## 2. Deficit variables eliminate port-matrix choices

Write g_j(v)=epsilon(v)+2h_j(v), epsilon in {0,1}, s=sum epsilon, t=(2E-33-s)/2=sum_v h_j(v). The existence of a two-vertex component forces t>=3 because its three P ports satisfy e(v,D)<=h_j(v). For E21 the only possible s are1,3; for E22 s=1,3,5. The theorem treats t=3,4 (in particular E22,s=3 gives t=4). The identity g_j-g_k=2(r_j-r_k) gives a common integer b(v)=r_j-h_j, and

    r_j=b+h_j,   d=2+epsilon+b+h_0+h_1+h_2.

For matching Q_j, each of its three components has three P ports. The nonnegative deficits h_j(v)-e(v,D) sum to t-3. If t=3, all vanish. If t=4, each component has exactly one deficit owner, with deficit1. Let delta_j(v) be the number of components with deficit at v. Then

    0<=delta_j<=3(t-3),   sum_v delta_j=3(t-3),
    r_j=3h_j-delta_j,    b=2h_j-delta_j.

If delta_j>0 then h_j>0. Every h_j<=2+(t-3), and h_j=3 forces delta_j=3, by simplicity of the two-vertex components. The minimum of the three individual component captures at v is h_j-1_{delta_j>0}. For kind4, the small component's deficit eta_j=h_j-e(v,D) belongs to {0,...,t-3} and sums to t-3. Its small and large component captures are h_j-eta_j and b+eta_j, in ranges [0,2] and [0,4], respectively. For kind5, the only component has capture b+h_j in [0,6].

There is an additional important scalar compatibility condition. Take C=P minus v and T one size-two component from each of two distinct Q columns j,k; |C|+|T|=15. Then c(C)=d(v), r(C)=27-r(v), and u=6-x_j-x_k for x_i=e(v,D_i). By (B),

    d(v)-r(v)+2(x_j+x_k)>=2.

Substituting d-r=2+epsilon-2b gives x_j+x_k>=b (integer). Thus for every pair of columns possessing small components their minimum captures must sum to at least b. This requires no matching-deficit assignment or graph information.

For a subset C, write h_j(C), delta_j(C), eta_j(C), b(C) for their sums. Since each matching component has at most one deficit owner, its multiset of captures on C consists of exactly 3-delta_j(C) copies of h_j(C) and delta_j(C) copies of h_j(C)-1. **This is exact even when the owner assignments are unknown.** Kind4 has captures h_j(C)-eta_j(C) and b(C)+eta_j(C), and kind5 has one capture r_j(C). Thus all cut capacities for arbitrary C are fixed by these row data; no port matrices need be enumerated.

## 3. Complete scalar enumeration and one-star obstruction

The standalone checker [order90_one_star_agent120.py](../sims/order90_one_star_agent120.py) enumerates h triples in {0,...,t}^3, the first matching column's delta, then b=2h_0-delta_0. It retains all rows satisfying the scalar necessary constraints in section2, port bounds 0<=r_j<=6 and d<=11 at epsilon=0. Other matching deltas are fixed by b, while kind4 eta is enumerated in its exact two-value range. The all-zero h row forces b=0 and every deficit zero. Enumerate multisets of nonzero rows in lexicographic order with column sums t and deficit column sums specified above, pad by zero rows to 12, and select all epsilon supports of cardinality s modulo permutation of identical rows. Every real graph therefore supplies one enumerated profile, without assuming the g columns coincide.

Three elementary prechecks suffice to reduce the census substantially: maximum degree11; allowed edges only between pairs for which each g-column pair sum is positive, with d(v) no larger than their number; and for each g-column, zero vertices are independent, low positive vertices (value1 or2) have at most one zero neighbor, and the total zero-degree demand cannot exceed the sum of corresponding positive capacities. Also each zero or low vertex has degree no larger than the positive support size (for a low vertex, at most support-size minus one positive neighbors and one zero neighbor).

For each remaining profile and each nonempty C, compute L(C), the maximum of zero and the lower bounds on c(C) furnished by (B),(S). The maximum captured u over complete components from two columns is exact: each component's size and capture are known from section2, and all subsets of the at most six components are considered. For example (B) gives ceil(3|C|/2)-r(C)+2u, while (S) additionally adds 2r_l(C). Set L(empty)=0. Since c(C)=c(P minus C)=sum_{v in C}d(v)-2e_P(C),

    e_P(C)<=U(C):=floor((sum_{v in C}d(v)-max(L(C),L(P minus C)))/2).

Any negative U is itself impossible. For each v, its actual neighbor set N(v) has size d(v), consists solely of allowed neighbors, and any pair u,w of its neighbors must have g_j(v)+g_j(u)+g_j(w)>=3 for each j (the triple contains at least two edges). Most importantly, for every C containing v,

    |N(v) intersect C| <= e_P(C) <= U(C).

The checker examines the at most 2^11 choices for this single vertex's neighborhood. It merges equivalent C-tests by intersecting C minus v with the allowed neighbors and taking the smallest upper bound. It drops a test only if U(C) is at least both the maximum possible selected count bound min(d(v), |allowed intersect C|). If no possible N(v) remains for any v, the profile is impossible. These tests are independent at different vertices: no requirement of a consistent full graph is imposed, so the procedure is a relaxation and its zero survivors imply exclusion of every real graph. No graph enumeration, backtracking over multiple vertex neighborhoods, or floating point solver is used.

## 4. Exact outputs

For E22,s=3,t=4 the complete scalar prefilter/certificate output is:

| Kinds | Row multisets | With parity | Surviving cheap prechecks | After one-star gates |
|---|---:|---:|---:|---:|
|333|8|70|9|0|
|334|28|317|21|0|
|335|530|8449|19|0|
|344|162|2200|97|0|

All 11,036 parity profiles are covered; the 146 nontrivial ones each have a vertex with no possible single neighborhood under the necessary cut inequalities. For E21,s=1,t=4 the corresponding parity counts for 333/334/335/344/345 are 30/119/2536/748/12424, with 0/0/0/2/3 surviving cheap prechecks; all five nontrivial profiles are excluded. For E21,s=3,t=3 the counts are 4/4/191/4/191, exactly one survives the cheap prechecks in each kind and all five are excluded. These counts and the zero-survivor assertions are encoded in the script.

Replay with Python 3.10+ standard library:

    python3 problems/cheeger-pareto-polytope/sims/order90_one_star_agent120.py

Local exploratory replay passed all fourteen cases. Exact registered CI test code blob 22a87e3135af184b27cfedacccc7855f985a2109, push commit 859884a9830276e37ef6c8188eb1919ffd672624; branch-filtered [CI run 49454755627](https://github.com/FlareZ123/sniper/actions/runs/49454755627) was queued when this manuscript was prepared. This is an exact finite mathematical certificate, not full Lean formalization; independent checking of the new method remains welcome. We do not infer exclusion of P22/s=3 kind345, which is not required for the lower-bound argument.

## 5. Effect on the 281-edge lower bound

A81's [odd-support-one P22 exclusion](order90-p22-odd1-agent81.md) and [saturated P22 exclusion](order90-saturation81.md) treat s=1 and5 whenever a matching and another size-two component exist. The new theorem covers the remaining s=3 patterns of incident Q excess below3. Therefore P22 has total incident excess at least3. For P21, if no matching exists all three Q have >=4 edges; if one matching exists, the theorem forces its other two Q connected, hence each has >=5 edges. Thus P21 has excess at least3 with equality only if all three Q have exactly4 edges. P20 has excess at least6 by A27's analytic classification and component cuts. These are precisely the inputs used by the global edge-budget argument in [lower280](order90-lower280-agent27.md).

The original P21/444 internal-core classification is not necessary to that global argument: its final budget skeleton only needs all P21, all Q4 (components2+4), and H10. A68's [analytic final-hub proof](analytic-hub280-agent68.md) explicitly does not assume any internal P topology. Hence the original complete-graph and port-matrix enumeration can be replaced throughout the minimum proof by the analytic P20 and A81 P22 branches plus this small one-star certificate. The 281-edge upper witness is unchanged. This establishes a distinct local proof route; full independent audit of the global/hub chain is a separate task, and the companion's original-count increment remains zero.
