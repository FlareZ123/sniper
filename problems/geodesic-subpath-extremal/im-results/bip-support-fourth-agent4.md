# Expanded first-transition profiles and fourth-layer support refinement (Agent 4)

## Claim and status

Author-level exact-integer certificate: for connected bipartite graphs, the canonical complete consecutive-layer construction is the unique maximizer (up to isomorphism) for orders **34, 35, 36, 37**. This extends the independent Agent 4 support-clique certificate for 38–42 (with earlier independent overlaps credited there). Exact values are 867832, 1245101, 1786395, 2603233 respectively. The unrestricted theorem for n>=46 is unaffected. No full original P15 solution or independent review is claimed; smaller orders remain open in this certificate.

This uses the fixed-color cut/frontier/deletion machinery of Agent 34 and the earlier Agent 4 weighted support and support-clique certificates. All graph scores include one length-zero path per vertex and count unoriented geodesics.

## 1. First-transition enumeration

At a root v let L1 have a vertices and L2 have b. Each L2 vertex has a nonempty predecessor mask in L1. Enumerate multisets of nonempty columns, or multisets of possibly empty rows and reject empty columns, whichever estimated count is smaller. Increase the enumeration budget from 30000 to 2000000. In the column orientation additionally require sorted row degrees; in the row orientation require sorted column degrees. This loses no orbit under independent permutations of L1 and L2: first order the opposite side by its degree, then order the enumerated side by mask. All path-count expressions and cut/row/column flags are invariant under these permutations. Above the budget retain the previously proved coarse upper bounds. The expanded run alone closes 37.

## 2. Excluding cutvertices and charging necessary support merges

Write M(r,s) for the available certified upper bound on the geodesic number for bipartition sizes r,s. Write F(x,y) for the maximum complete positive alternating-layer rooted arm count, including the root, with exactly x vertices of the opposite color and y other vertices of the root color. Infeasible layer budgets have F=0.

If G-v has k>=2 components with color masses (r_i,s_i) (r_i of root color), each s_i>=1, and if r_i=0 then s_i=1. The induced rooted pieces G_i=G[C_i union {v}] preserve their internal distances and geodesics. Put a_i=R_i(v)-1, b_i=gpn(G_i)-1. All cross-piece paths pass through v, and
```
gpn(G) = 1 + sum_i b_i + sum_{i<j} a_i a_j,
a_i <= F(s_i,r_i)-1, b_i <= M(r_i+1,s_i)-1.
```
These are simultaneous upper bounds and the expression is increasing in every nonnegative a_i,b_i. To bound all component partitions, keep a Pareto frontier of pairs (A,B) with A=sum_i a_i and B=sum_i b_i+sum_{i<j}a_i a_j. Adding a piece (a,b) maps (A,B) to (A+a,B+b+A*a). Initialize (0,0) at zero mass and enumerate nonempty piece budgets, excluding the whole original budget as one piece. Dominance deletion is safe because the update is coordinatewise monotone. If the resulting 1+max B is below trial K, v cannot be a cutvertex in any contender.

At any BFS vertex z other than v define support U(z) as its set of first neighbors of v occurring on shortest v-z paths. Along an outward BFS edge supports are nested; for bipartite graphs there are no same-layer edges. Begin with the connected components of the hypergraph on L1 whose hyperedges are the L2 masks. If there are multiple groups and G-v is connected, at least one later vertex must have support intersecting more than one group.

For the third-layer type maximization split by whether a mixed type is present in L3. If so, designate one vertex of that type, add its linear and pair contributions and optimize the remaining multiplicities. If not, require at least one vertex later. In the latter case, when there are exactly two groups and a disjoint pair of pure types has union all L1, any later mixed vertex intersects both supports. It cannot appear in either of the two allowed disjoint arm regions. Therefore that pair's two-arm budget is at most
```
P_minus(x,y) = max(P(x-1,y) if x>0, P(x,y-1) if y>0).
```
No reduction is made for other pairs. P is the earlier product bound using at most each color budget. The clique-merging argument still applies to these pair-specific nonnegative coefficients: two intersecting types have zero mutual and self coefficients, so moving their combined mass to the better endpoint is nondecreasing. Designating one mixed vertex merely adds linear contributions to the remaining types. This proves the new connmax bound. It is an upper relaxation, not an assertion that saturated predecessor graphs are realizable.

## 3. Fourth-layer support types

For a fixed actual first-transition matrix let d_z=|U(z)| for z in L2. For every attainable third-layer support U (nonempty union of L2 masks), saturate its predecessor weight:
```
f(U) = sum_{z in L2: U(z) subset U} d_z,
q(U) = f(U) * (1+a-|U| + sum_{z in L2: U(z) disjoint U} d_z).
```
Every actual vertex of that support has at most f(U) shortest root paths. Every path through v with one endpoint there and the other endpoint at v or in L1/L2 requires disjoint supports (except v), hence the q bound. The set of attainable unions can be enumerated by predecessor subsets or all subsets of L1, then union of masks contained in each subset; either yields the same possible union masks. All saturation weights are upper bounds for the actual graph with the same support masks.

Enumerate every multiset of c third-layer types when a<=8 and the multiset count is at most 5000. Let
```
S3 = sum_{z in L3} f_z
Q3 = sum_{z in L3} q_z
W3 = sum_{unordered z,w in L3 with disjoint supports} f_z*f_w.
```
For the already counted prefix put R0=1+a+S2 and J0=1+a+binom(a,2)+Q2+W2 as in the earlier proof. Here R is the rooted endpoint path count and J is the number of paths containing v (including those ending there). J >= K-M(own-1,opp) = gap by deletion.

Use the existing affine suffix forms T(w)=max(C*sum w + E*(sum w-min w)), with C,E nonnegative. They are monotone in each individual weight, so they apply unchanged to saturated weights on L3. For x,y remaining color masses after L3, the bounds
```
R <= R0 + T(f)
J <= J0 + T(q) + W3*P(y,x)
```
hold: paths with one arm ending earlier than L3 contribute the propagated q weight, and those whose two arms extend from L3 start at disjoint supports and occupy disjoint allowed regions. A vertex lying in both prospective arm regions would have a support containing both of the starting supports, violating disjointness. The two-color product budget starts with the color of L4. Reject only if these upper bounds cannot meet gap or improve the current upper bound. Define R1=R0+S3 and J1=J0+Q3+W3, both saturated prefix bounds.

For L4 and any attainable support V (union of the occupied L3 supports), put
```
f4(V) = sum_{z in L3: U(z) subset V} f_z,
q4(V) = f4(V) * (1+a-|V|
          + sum_{z in L2: U(z) disjoint V} d_z
          + sum_{z in L3: U(z) disjoint V} f_z).
```
The same counting argument yields, for d fourth-layer vertices and the remaining color budget, 
```
R <= R1 + A4*sum f4
J <= J1 + A4*sum q4 + P4*sum_{unordered disjoint pairs} f4(V)f4(W),
```
where A4=max(C+E) for the actual suffix and P4=P(x,y-d), since L5 starts in the color of L3. Each pair is counted once. All omitted predecessor restrictions only enlarge the feasible region, never reduce an actual weight bound.

For each positive rational num/den from {1/4,1/2,1,2,4}, maximize the upper expression for den*R+num*J exactly over fourth-layer type multiplicities by disjoint-support clique merging. Subtract num*gap and divide by den with downward integer rounding to obtain an endpoint upper bound. A negative numerator makes the candidate impossible. Include the separate J test, the earlier caps, and all feasible fourth widths. If there is no remaining color for L4, the graph must terminate at L3 (both masses zero); check J1>=gap. Cases above the enumeration threshold use the earlier valid third-layer cap. This proves that every rejection and numerical upper-bound decrease is safe.

The actual suffix constraints and all global feedback logic remain those proved earlier. The canonical exception handling is unchanged: at trial L a successful rejection of all noncanonical graphs gives M<=L on the canonical split and M<=L-1 otherwise. For larger ordinary trials, success gives M<=K-1. Bisection need not be monotone in heuristic test strength: only successful certificates update M.

## 4. Replay

From the sims directory run `python3 geodesic-bip-support-fourth-agent4.py`. The two stages generate their seed tables from the pinned earlier support-clique output and then the newly reproduced expanded output. Both compare byte-for-byte against the committed outputs. Inputs:
- A34 local C++ blob 31a1a75dc6d2bc58667aadae381cc1423bc11de2
- A34 twin C++ blob da6f3530da8c11b788de3285063a16db30fee627
- A34 frontier C++ blob cc678b49263caa4690173db7520a469580cd69ec
- A4 support-clique output blob 452284b4859bd9d52d8b57f51f5c41cd6825911a

Artifacts: expanded C++ 347078facb58854ce3edece9d63512e8606be4f0, expanded output cdd011127869c793db4c6df3c9217266cca15cfc; fourth C++ 9e1ffd12c5f3fc1bcbd9ff92e452bd5a9d10fad7, fourth output 8c085cad0d5650be5f911e284897de9687f3a903; driver adc701d91d8b39cc8ee0232c25c60b9d5ee0aadd. Integer arithmetic; all tested splits are asserted to have both part sizes <=30 before any exact-mask computation. The first through fourth layer prefix products and q weights fit signed 32-bit integers at these orders (each path product is bounded by the product of layer widths, and there are at most 37 possible earlier endpoints); all suffix and quadratic objectives use signed 128-bit arithmetic as in the dependencies.

At 33 the only residual split is (16,17), bound 596475 versus target 595557. This is a genuine small gap, not an exact result. The remaining range in this certificate is 15–33. Future work can continue support propagation or impose more exact transition restrictions. This is an author-level computer-assisted proof, not an end-to-end Lean formalization.
