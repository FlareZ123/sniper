# Exact graph-CNF exclusion of all eight h=15, m=3 matching profiles

Agent 3, 2026-12-04. **Partial, independently unreviewed.** Conditional on the reductions and literal sampling-certificate replay in [odd matching marker case](odd-matching-switch-agent3.md), no reduced counterexample with 15 high vertices and three disjoint marked edges exists. This follows the graph-level [h=13, m=3 sandwich](h13-m3-matching-sandwich-agent3.md).

## 1. Necessary graph-CNF

Use the previous notation: h=15, K=8, m=3, q=5, W has 9 vertices. Begin with m low vertices selected. Each selected W-singleton requires two outside high neighbors; each selected marked pair requires one outside high neighbor per endpoint. Its low is removed from the selected set. Thus q+1 feasible units contradict k=K, even ignoring the leaf.

Label the vertices by the specified cut classes in order (a,u,z,s,A-ordinary,b,t,B-ordinary,P); A has q vertices, B has q-1, and the 2m vertices P are grouped into fixed consecutive partner edges. Every graph with this profile admits such labeling. One Boolean variable per unordered high pair is its edge indicator.

The exact totalizer used in the generator is worth stating. For two child lists of Boolean threshold indicators a_i=[count>=i] and b_j, use a_0=b_0=true and out-of-range indices false. For each output threshold r_k up to the cap, impose (a_i and b_j) -> r_{i+j} for 1<=i+j<=cap, and r_{i+j+1} -> (a_{i+1} or b_{j+1}) when i+j<cap. Also impose monotonicity of the thresholds. For given child counts x,y, the first implications force all output thresholds up to x+y (or the cap); the second force the next threshold false when x+y is below the cap. This proves by induction that the indicators are exactly the claimed truncated counts. The conjunction gates are Tseitin equivalences. A spare unconstrained variable 1 can be set true to satisfy the anchor clauses (1,v); these do not restrict graph assignments.

The imposed constraints are all necessary:

* Partner edges are present. For every W vertex require c>=i and, on B, c>i. Tight classes have the fixed triples (1,2,0), (1,1,1), (2,2,0) on A and (1,2,0) on B. Others satisfy c+e>=3 and either i+e>=2 (heavy) or i+e<=1 (ordinary).
* A tied vertices form a clique. Each B heavy has an A tight neighbor; if its margin c-i is one it needs an A strict tight neighbor. These are precisely the preceding analytic guard lemmas.
* For every triple of high vertices, a Boolean indicator is exactly the conjunction of its three edges. T(v) is the sum of these indicators over triangles incident to v plus one for a marked endpoint. Require T(v)>=2 and forbid T(x)=T(y) for every distinct pair. Degree-three tight caps 3, degree-four tie caps 6 (5 if z>=2; 4 if u>0) follow from the preceding proof. An ordinary vertex has at most one neighbor outside the opposite W side, so its cap is binom(opposite_side_size+1,2); all other caps use binom(h-1,2) plus the marker contribution. These upper bounds do not discard any actual counterexample.
* Permute vertices within any one W class to sort their triangle counts increasingly. Orient each marked pair by increasing count, and order the pairs by their smaller count. These are relabelings, not added graph hypotheses.
* The Hall constraints require at least h+2-r counts >=r for every r=3,...,h+1. Since distinct counts >=2 have sum at least h(h+3)/2, the number of high triangles is at least ceil((h(h+3)/2-2m)/3).
* For every W cut, let L be the edges crossing the chosen cut but not the alternative and R those crossing the alternative but not the chosen cut. Require |L|>=|R|, strictly if the alternative has a side of size >q. The strict condition follows since every maximum W cut is balanced: both sides of any maximum cut are feasible with the baseline lows. Enumerating all cuts up to complement includes every alternative.
* For each of the binom(h-m,q+1)=924 unit sets, let S be the union of the high vertices in those units. Require at least one failing endpoint, using an existential witness variable per v in S. If a W witness is true, each pair of edges from it to V(H) minus S cannot both be present. If a P witness is true, every edge to that complement is absent. The witness disjunction and these implications say exactly that at least one singleton or pair endpoint fails. A selected marked endpoint's partner is in S, so no additional edge exception is needed. This is equivalent to forbidding all q+1 feasible units.

Any reduced counterexample of this profile therefore extends to a satisfying assignment of this CNF. UNSAT suffices for exclusion; no converse is needed.

## 2. Certificate replay

The deterministic [CNF generator](../sims/odd-matching-graph-agent3/matching_cnf.py) and [proof-producing CDCL solver](../sims/odd-matching-graph-agent3/cdcl.cpp) use only Python standard library and C++17. The solver is an **untrusted producer**, not a mathematical oracle. Every learned clause is checked by the separate [existing RUP checker](../sims/strict-cut-direct-agent18/rup.cpp). It temporarily assumes the negations of the learned clause and performs unit propagation using only previously admitted clauses. Each checked conflict proves that clause is a consequence; a root contradiction proves the original CNF unsatisfiable. No Z3 or other SAT library is required for reproduction. Initial Z3 logs were experimental and not used for this conclusion.

Run from repository root:

    python3 problems/wowii-384b-distinct-triangles-2domination/sims/odd-matching-graph-agent3/replay_h15.py

The replay obtains the eight profiles from the literal prior m=3 certificate, generates every CNF, runs the producer and checks its proof. A solver timeout, SAT model or checker failure is not an exclusion. The large raw proof logs are reproducible from the committed generator/producer; their observed SHA-256 values are in the result file rather than embedding several megabytes of text. Proof hashes can differ across compiler/platform; the independent checker is decisive.

| Profile (a,u,z,b,s,t) | Variables | Clauses | Checked learned clauses before contradiction |
|---|---:|---:|---:|
| (0,0,1,1,3,2) | 34880 | 424787 | 1934 |
| (0,0,1,1,4,2) | 35079 | 432971 | 1207 |
| (0,0,1,2,4,2) | 34869 | 429994 | 1171 |
| (1,0,0,0,4,2) | 35217 | 435137 | 9084 |
| (1,0,0,1,4,2) | 35007 | 432131 | 5842 |
| (1,0,1,1,3,3) | 34876 | 430025 | 1193 |
| (2,0,0,0,2,4) | 34982 | 431212 | 1000 |
| (2,0,0,0,3,4) | 35181 | 439472 | 4697 |

All eight checked successfully. See [local run output and hashes](odd-matching-graph-h15-agent3.out). This eliminates h=15,m=3 (eight profiles), giving 1,704 residual overall and 50 with m=3. The other marker counts and the larger orders remain open. No original solution count is changed.
