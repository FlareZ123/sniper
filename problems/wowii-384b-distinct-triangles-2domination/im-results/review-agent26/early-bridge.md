# Agent26 auxiliary audit: original-to-compressed-core bridge

This is auxiliary work within Agent26's current invocation, not an additional persistent-identity review. I independently reconstructed the four mathematical arguments and inspected their three principal implementations. No substantive defect was found in the covered bridge. Scope is stated precisely below; this does not accept the complete original on its own.

## Exact reviewed inputs

All repository paths below are relative to `problems/wowii-384b-distinct-triangles-2domination/`.

| Input | Exact Git blob |
|---|---|
| `im-results/finite-reduction-agent24.md` | `6b3d4dbc3336a40be4cd80e04cb91530299a307d` |
| `im-results/strict-cut-director.md` | `8123fc9a07128c15b668b43dfa806d7ba514a1ad` |
| `im-results/odd-triangle-core-agent42.md` | `75b59e49b8029b9a0860b272366af78df65744a8` |
| `im-results/odd-core-unit-packing-agent42.md` | `5410a1bf05d6ed247916eb3319154bf19b31469c` |
| `sims/check_finite_reduction_agent24.py` | `f52ce713b5a6b333375ea680b4cea4545098ceaf` |
| `sims/strict_cut_director.py` | `877051089d9d62a50881a10c05a0950290072165` |
| `sims/core_enumeration_11_agent42.cpp` | `7db584d91d2eda17c21460f9ba0c08ee04f7be9e` |

## 1. Original statement, parity, and low paths

The original inequality is equivalent to `r <= 2k`, where `r=|T|` and `k=n-gamma_2` is the maximum cardinality of a removable set. The integer-floor equivalence is exact. A maximum cut of the induced high graph gives two removable sides: `ceil(d_H/2)+d_L >= 2` whenever total degree is at least three. Thus `h <= 2k`.

For `h>0`, every component of the low graph is a path. A low cycle would be a connected component of the original graph and contradict connectedness with nonempty H. Start with an actual maximum full cut and hold the high colors fixed. Each low path can be optimally recolored with at most one conflict at a high boundary; a one-ended path has a single degree-one endpoint. Consequently at least `m-1` of its m low vertices have two opposite-color neighbors. The cut remains globally maximum, so every high vertex retains at least two opposite-color neighbors. Taking each color's good vertices gives `h + sum(m-1) <= 2k`.

Since a low triangle count is 0 or 1, `r<=h+2`. Under failure `r>2k`, the integer difference `2k-h` is therefore either 0 or 1. If `q` low values are absent among high vertices and `a=h-r_H`, then `r=h-a+q` yields exactly the listed even cases `(q,a)=(1,0),(2,0),(2,1)`, and odd case `(2,0)`. This also proves low independence in the even case and at most one low edge in the odd case. For odd h all high labels are distinct and at least two. The even sorted lower sequence `(0,2,3,...,h)` is valid in every allowed case, including the one repeated positive high label.

The `h=0` case is harmless: a connected graph of order greater than two and maximum degree at most two is a path or cycle, with one triangle-count value and a removable vertex.

## 2. Sampling and finite cap

The Bernoulli construction includes every vertex outside a sampled D that has two neighbors in D, so its successful vertices are simultaneously removable. Correlations between these successes do not matter to the expected-size lower bound. Sorting representative triangle counts gives the stated minimum degrees. For fixed-size high sampling, real low neighbors are certain successes; replacing them by available distinct high vertices and discarding excess neighbors can only reduce the probability of two successes. This justifies capping the lower degree at `h-1`.

I locally replayed `arithmetic()` from the exact Agent24 source. Both Bernoulli fractions and all nine h=44,...,52 fixed-size values matched the manuscript, with every strict rational comparison PASS. The r=55 and r=56 bases, followed in parity steps of two by terms greater than one-half, cover all r>=55. The bounds leave h<=43.

For an isolated degree-two low, same-B endpoints permit addition to A; all same-A lows can be added simultaneously to B; two crossing lows at an A vertex permit replacement of that vertex. These prove the exact attachment cap. A leaf is never removable. Keeping two leaves at a high vertex with at least two leaves preserves every removable set in both directions: the retained two already give every such selected high vertex its required outside neighbors. Conversely any removable set after deletion stays removable with deleted leaves outside. Triangle counts survive because leaves contribute no triangle and at least one zero leaf survives any deletion. The claimed finite order bounds use the original high count; they correctly allow some vertices to cease being high after leaf capping.

## 3. Director strict-cut theorem

In an even high maximum cut every vertex is strict, since flipping a tied vertex preserves the cut and creates a removable part of size k+1. In an odd high maximum cut the smaller-side vertices are strict. A strict tight vertex has exactly `(i,c,l)=(1,2,0)`. The three weak-side tight possibilities are exactly `(1,2,0),(2,2,0),(1,1,1)`; the last has triangle count at most two. This yields all displayed tight-count bounds.

Any two tied larger-side vertices must be adjacent: flip one, then a nonadjacent other would remain tied in the new smaller side, permitting a forbidden second flip. Hence at most three degree-four tight vertices occur there. Five tight vertices in A would force labels 2,...,6; the vertices labeled 4,5,6 would all have degree four and be pairwise adjacent. The degree-four/six-triangle vertex belongs to a K5, so each adjacent degree-four vertex also has six triangles, contradiction. Thus a<=4.

The heavy-blocker argument is valid because adding a heavy vertex to the opposite side can only spoil its tight neighbors. For two remaining heavy A vertices without a tight B neighbor, the only possible obstruction is an adjacent inserted vertex with `i+l=2`, or a common B vertex with exactly three outside neighbors. I reconstructed the edge bound `E(p)` by splitting according to the number of vertices of weight at least three: zero, one, or at least two. The low-weight vertices have internal degree at most two. At most `9-a-b` B guards can have outside count three, since each has total degree at most five and hence a distinct triangle count in 2,...,10 not already used by tight vertices. Each witnesses at most three pairs. This proves the profile inequality.

Both low-triangle attachment refinements are sound: an addable loop low or AA low fills B to size K, so any other unblocked heavy A vertex would give K+1. The endpoint class combinations enumerated in the Python code cover all possibilities, including two weak tight AA endpoints and weak tight/ordinary AB endpoints.

For the triangle upper bounds, partition an arbitrary neighbor subset into heavy vertices, exceptional degree-two tight vertices, and other degree-at-most-one vertices. If x is the number of edges between nonheavy vertices and y between heavy/nonheavy vertices, use `2x+y` bounded by the total nonheavy degree and y bounded by the heavy class capacity. Their sum gives exactly the displayed edge bound. Own-side neighbors have already used one internal edge on the center, leaving degree zero for ordinary and at most one for exceptional neighbors. Overcounting an exceptional center is a relaxation, not an omission. Low contribution is at most l for l=0,1. Unrestricted heavy l>=2 correctly has certain sampling success.

### Strict-cut implementation correspondence and replay

I inspected all of `strict_cut_director.py`. Its tight option list, strict/weak inequality, heavy definition, saturation-independent counts, AA/AB/loop endpoints, sorted lower labels, hypergeometric numerator, and impossible-cell sentinel implement the proof. All three AA type multisets and all six AB type pairs are present. A positive-capacity column type is necessarily assigned at least once, so the dual minima never range over an empty assigned type. SciPy only proposes a permutation; every dual inequality and exact primal-dual equality is rechecked with Python integers. The sampled binomial costs fit int64 before the proposed assignment call.

I locally replayed the exact script to completion. The six even orders have 70 profiles each and the odd order43 has 4299 cases. All exact lower fractions matched the manuscript; the final output was `PASS: all integer dual inequalities and strict expectation exclusions`. In particular the weakest h43 bound is `170816958/7762489 > 22`.

## 4. Triangle-core compression, including disconnected H

An odd failure has both low counts and high counts distinct >=2. Delete all zero-triangle lows and replace each high-to-deleted-low incidence by one new leaf. No triangle is deleted. Every retained high vertex still lies in at least two triangles, so it remains of degree at least three. A removable set in the replacement graph excludes its new leaves and maps into the original graph: for each selected high vertex each new leaf replaces exactly one distinct original outside neighbor. Thus the replacement cannot increase k.

The replacement components correspond exactly to high components, since a two-high triangle low joins adjacent high vertices and a two-low triangle attaches to one high vertex. The removable optimum is additive over components. The maximum-cut lower bound gives `sum ceil(h_i/2) <= K=(h+1)/2`. Equality forces one odd high component, all others even, and each component optimum exactly its ceiling half-order. If H is disconnected, a proper even component has an original low attachment by connectedness (indeed a connection to another high component requires a zero low); it has all its distinct high labels >=2 and at least one low label. It is therefore a smaller connected even-high counterexample. This is a genuine reduction, not an unjustified connectivity assumption.

When H is connected, at least one high-zero-low edge exists, so retain exactly one new leaf. Removing all others cannot increase k; the high maximum cut still gives k>=K. Thus exact k, h, T, and connectedness all survive. This use of the already-proved complete even exclusion is explicit; the compression does not independently prove that exclusion.

## 5. Marker incidence and the two packing lemmas

For a fixed high maximum cut, BB markers and B loops are impossible by addition to A. At most one AA/loop group is addable to B. Replacing an A vertex by two incident crossing lows forbids A multiplicity two. Replacing one B vertex by three, or two B vertices by four, forbids a triple and two doubles. If an addable group already fills B, no crossing double at B is possible. Each replacement preserves every retained high condition because its newly selected lows only touch removed or already-outside high endpoints.

The first three-color proof is sound. For endpoints of isolated marker pairs, choose a minimal external edge set covering every endpoint with no fixed outside high neighbor. Every chosen edge has a degree-one endpoint. After contracting partner pairs, any induced quotient of minimum degree three has at most one degree-one endpoint per pair. Charge each quotient edge to one such endpoint on a representative original edge. Distinct quotient edges have distinct charges, yielding `|E|<=|V|`, contradicting minimum degree three. Thus the quotient is 2-degenerate and three-colorable. A largest color class simultaneously replaces each selected low by both endpoints, giving `m+ceil(r/3)<=K`.

For the combined unit lemma, first add a larger maximum-cut side of the unmarked high graph to the baseline m selected lows. This gives `m+ceil(w/2)<=K`, hence `|V_M|>=2m-1`. The endpoint deficit from 2m is at most one, so the only marker shapes are a matching, one shared endpoint in two edges, or a disjoint loop plus matching.

For simultaneous unmarked singleton and isolated-pair packing, singleton demands are at most two and pair-endpoint demands at most one, after accounting for fixed outside neighbors and the removed own low. A minimal demand-meeting edge set has a saturated endpoint on every edge. In a quotient subgraph of minimum degree three, no singleton can be saturated and each pair has at most one saturated endpoint, of degree at most one. Charging edges to these endpoints again contradicts minimum degree three. Three-coloring therefore gives `m+ceil((w+r)/3)<=K`. Substitution in the three exact marker shapes yields the stated m bounds and at most31 reduced vertices when h<=23.

The residual graph R cut identity also checks: every marked triangle contributes exactly two crossing edges after optimizing its low color(s), independent of high endpoint colors; each loop contributes two and the leaf one. Thus `MaxCut(G)=MaxCut(R)+2m+1`. A monochromatic marked edge or loop can supply a good low. More than one, or one whose high endpoint lies on the smaller side, violates k=K. Orienting component maximum cuts independently proves all stated R-component restrictions. These extra R restrictions are explicitly not used to filter the earlier finite enumeration.

## 6. Exact complement model and h<=11 code audit

For D the high complement of a removable set, any selected degree-two low forces all its high endpoints into D; at most one low can be selected in a loop. A selected high has no selected low neighbor. Consequently the feasibility condition is exactly `|N_H(v) intersect D|+ell(v)>=2` for v outside D, and the optimum is `max_D(h-|D|+q(D))`. Conversely select every eligible low group and every high outside D to attain each feasible objective. This establishes necessity and sufficiency, including loop counting one rather than two.

I inspected all of `core_enumeration_11_agent42.cpp` against this model. Connected-graph extension is exhaustive because a connected graph has a non-cut vertex. Color refinement uses an isomorphism-invariant ordered partition; 4-bit neighbor-color counts cannot carry (degrees<=10), the old-color tag begins at bit44, and the adjacency code has at most55 bits. Every within-cell permutation is enumerated except a complete twin class, whose permutations are graph automorphisms. No probabilistic key is used. The mutation of each permutation vector is restored by `next_permutation` upon exhaustion.

The h11 potential filter is necessary: each current vertex gains at most `d*r + binom(r,2)` new high triangles and at most two marker triangles; sorted upper capacities must support distinct labels >=2. At most two final high-degree-at-most-two vertices can have labels in {2,3}. For the final extension, every 4-vertex high complement is covered in exactly two cases: it contains the new vertex and three old vertices (all deficit-one old vertices must be adjacent to the new vertex), or it contains four old vertices (the selected new vertex needs two neighbors there). Empty deficit means every extension fails. Boolean superset propagation is the exact forbidden-neighborhood test. The sum bound77-8=69 follows from m<=4. All filters are necessary for any deletion sequence of a genuine final high graph, so they cannot remove every possible parent of one.

The marker recursion covers every allowed fixed-cut attachment: optional one AA/loop, at most one crossing per A vertex, at most one doubled B endpoint, no B double with an addable group. Early A-label checks are safe since later choices change only later A vertices and B. All bit shifts remain below64. The deficit list contains every D that could make the objective exceed K; its early break is safe because it is ordered by |D|. Checking without the final leaf first is safe, since adding a leaf cannot decrease k. The full leaf loop is present for survivors.

**Replay limitation:** I did not repeat the expensive h11 graph enumeration; its exact code and every stated pruning criterion were audited here. Its completed independent B73 replay is separate evidence to be incorporated by the root reviewer. No fresh h11 enumeration PASS is asserted by this auxiliary note.

## Covered verdict and remaining dependency

Mathematical ACCEPT for the four pinned bridge manuscripts within their explicitly stated hypotheses; implementation correspondence ACCEPT for the three pinned sources; fresh exact arithmetic PASS for the first two Python sources. The even and large-odd exclusions used by compression remain a separate pre-compression dependency and are being audited next. No source-priority judgment or complete-original promotion is made by this note alone.
