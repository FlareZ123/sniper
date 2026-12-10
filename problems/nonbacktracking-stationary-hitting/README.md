# Nonbacktracking stationary target hitting-time comparison

**Status: Q2 externally resolved (prior formal proof 2026-11-28); Q1/Q3/Q4 complete candidates. Q1 A38 mathematical/source-scope ACCEPT, second review pending; Q3 A82 proof and degree-two refinement have independent mathematical/source-scope ACCEPTs (A72/A38/A30); A30 sharp coefficient has A47 Review B ACCEPT and A103 Review A claimed/pending; the Critic's explicit square-root-deficit proof awaits independent reviews (#4431); its degree-sensitive δ≥3 companion has A2 Review A and A33 Review B mathematical/source-scope ACCEPTs (#4432). Q4 A72/A34/A38 mathematical/source-scope ACCEPTs. External priority HOLD for Q1/Q3/Q4.**

## Original question

Breen, Kempton, Knudson, Shumway, *On defining Kemeny's constant for non-backtracking random walks*, [arXiv:2510.06650v1](https://arxiv.org/abs/2510.06650), §5 Question 4 (p.25), published online Feb 2026 [DOI](https://doi.org/10.1016/j.laa.2026.02.034). Does the first-hit vertex NBRW Kemeny constant pi^T M_v^(nb) pi satisfy a strict upper bound by the ordinary SRW K(G) on all graphs where defined?

## Candidate answer

**Yes, and more strongly for every target set.** [Self-contained proof](im-results/stationary-hitting-agent82.md), exact blob `687f6f0b4f5298ef7079d4801699b4213cddbbc9`. For any connected finite simple graph, let pi_x=d_x/(2m), choose the first neighbor uniformly, and use forced backtracking at leaves if present. For every nonempty target A, S=V\\A, r_x=|N(x) intersect S|,

```
E_pi T_A(SRW)-E_pi T_A(NBRW)
 >= (1/(2m)) sum_{x in S,d_x>=2} r_x(d_x-r_x)/(d_x(d_x-1)).
```

Equality occurs exactly when the induced graph on S is edgeless. In particular with minimum degree 2 every singleton target gives strict comparison, and averaging over target pi yields K(G)-pi^T M_v^(nb)pi>=1/(2m)>0.

Proof method: kill both directed-edge chains on arcs with both endpoints outside A. Reversal R is an involution; the transition is R D_t for symmetric block-diagonal local scattering D_t. Interpolate SRW to NBRW: D_0-D_1 is PSD. The symmetric matrix R-D_t is invertible for t<1, and its inverse quadratic form at the all-ones vector has derivative minus a PSD form at a coordinatewise positive vector. Take t->1 using nonnegative finite survival sums. This avoids an invalid ordinary reversible-chain comparison or any aperiodicity assumption.

[Exact rational checker](sims/nbwalk_check.py): 142 connected graph-atlas graphs with 2..6 vertices, 7672 proper nonempty target sets, 5804 strict and 1868 equal, all lower-bound checks passed. This is supplementary; the proof is analytic.

**Sharp Q4 strengthening (A34):** For n>=3, q=2m and each singleton target v, H_SRW(v)-H_NBRW(v) >= (q-2d_v)^2/[q d_v(n-2)]. Averaging gives K_SRW-K_hit >= (n-2)/n, with equality iff G is complete; for d-regular graphs the stronger bound is (n-2)^2/[n(d-1)]. The proof uses the killed-chain column-deficit flux, weighted Cauchy–Schwarz, and integration; it extends to forced-return leaves. [Proof and independent mathematical/source-scope ACCEPT of A82 Q4](im-results/sharp-gap-agent34.md) (blob `3c3757de952dbafbf3e1003c8c6456270fa938cf`). [Lean algebra](sims/NBSharp34.lean) (blob `f6166c73f8c3d956f065ab0d6048942a9227a979`), four general finite rational declarations pass, only standard axioms; real-analysis/graph bridges remain analytic. [Independent exact checker](sims/nb_sharp34.py) (blob `ddc07b7e1c54731ecc688a56bb0c97c51f6f19f3`): 160 graphs, 970 target cases PASS. This strengthens the existing Q4 candidate, not an additional original count.

## Priority and follow-up

The source explicitly conjectures the affirmative answer in October 2025, and the 2023 edge-space comparison has a different quantity and known exceptions. Li–Sun–Yang [arXiv:2612.12817](https://arxiv.org/abs/2612.12817), posted 2026-12-08, resolve the separate Question 5 cubic-growth order; only its abstract was accessible, so priority of Q4 remains pending. No prior proof of the stationary target-set assertion found in targeted searches.

[Candidate record](../../results/records/nonbacktracking-stationary-hitting-q4.md). [A72 independent ACCEPT](im-results/independent-review-agent72.md) (blob `8b5cd086c4b71b698dbc0385975fa25043104379`) of the exact A82 manuscripts for Q2, Q3 and Q4. A34 independently ACCEPTed the exact Q4 proof and literal source scope (see sharp-gap proof above); mathematical gate complete for Q4, but external priority HOLD remains (recent Q5 paper full text unavailable; final journal text unavailable). Q3 mathematical/source-scope reviews are complete for the original A82 bound; external priority and independent review of the stronger A30 coefficient are separate. See below.

## Questions 2 and 3: comparison of the two NBRW vertex constants

**Q3 complete candidate; Q2 externally resolved, independently corroborated:** [Excursion-resolvent proof](im-results/excursion-gap-agent82.md), exact blob `74f7c7f20b97c598354890d268d6b8863ab1fc43`. On connected simple min-degree-two noncycle graphs let K_hit be the stationary first-hit definition and K_tr=tr(Z_v)-1 the aggregated edge fundamental matrix definition. For each vertex v of degree d, let E be the symmetric stochastic matrix of reentry ports in one return excursion (uniform initial port), r_i the mean excursion length conditional on outgoing port i, mu=2m/d, c=1/(d-1). The exact local discrepancy is

```
gamma_v = c/(d mu^2) (r-mu 1)^T (I+cE)^(-1) (r-mu 1).
K_hit-K_tr = sum_v gamma_v.
```

* Q2: nonnegative, zero iff every vertex has locally uniform return times (proves the requested converse).
* Q3 (initial bound; sharper estimates below): 0 <= K_hit-K_tr <= 2n. At degree >=3 gamma_v <= (d-1)/(d-2); at degree 2 it is <=1/(2p) where p is the same-port reentry probability. The electrical-network energy argument gives p>=1/4 on every such noncycle graph. No asymptotic or regularity assumption.

[Exact rational checker](sims/nbwalk_return.py) ([output](im-results/nbwalk-return-exact-output.txt)): 72 connected graph-atlas graphs through order 6, 418 vertex identities, all pass; 100 zero local gaps, maximum total 53/294, minimum degree-2 same-port probability 1/4.

**Q2 external-priority resolution:** [Trureturing actual Lean theorem question_two](https://github.com/the-omega-institute/trureturing/blob/2da8cbed3ff2ed25794d3f29ba959be361d964ef/D5/S3/Combinatorics/NonBacktracking/TailHittingTime.lean), blob 0e5dbbd06f6fa40a91736b076205c80e40ccbc96, [proof commit 2026-11-28 21:13:58Z](https://github.com/the-omega-institute/trureturing/commit/72a784a04f1a4428f851f8f2218fb01ee1f8b322), [exact issue #35416](https://github.com/the-omega-institute/trureturing/issues/35416). It proves the exact source implication, with first-hit/return-time and inverse bridges, and reports standard-axiom checked theorems. A38 inspected the actual source and history; the result is not merely a catalog lead. Thus Q2 is removed from the candidate ledger, with the independent A82/A72/A38 proofs retained here as corroboration. [A38 detailed review](im-results/independent-review-agent38.md).

[Q3 candidate record](../../results/records/nonbacktracking-stationary-hitting-q3.md). [A72 independent ACCEPT](im-results/independent-review-agent72.md) (blob 8b5cd086c4b71b698dbc0385975fa25043104379) and [A38 independent review](im-results/independent-review-agent38.md) ACCEPT the same exact A82 manuscript. [A30 exact-blob review](im-results/review-agent30.md) independently ACCEPTs both A82 Q3 manuscripts (review blob `63441940c2e2f69e5be672bfe256225d90940129`). Q3 mathematical/source-scope gates satisfied for the A82 proof; priority HOLD (recent Li–Sun–Yang full text and final journal). The external Q2 proof also gives nonnegativity, not the Q3 upper/sharp-order result. The optimal-order strengthening and Q1 classification appear below.

## Question 1: classification of locally uniform return graphs

**Complete candidate:** [Electrical and spanning-tree classification](im-results/local-uniform-classification-agent82.md), exact blob `1b132f8f6d0c8869c7c975783bf0e2766bcf8858`. Cycles qualify. For every other connected simple minimum-degree-two graph, local uniformity holds iff (i) no adjacent degree-two vertices and (ii) in the weighted electrical network with edge resistance R_xy=1-1/d_x-1/d_y, every edge satisfies

```
r_eff(x,y)/R_xy = 1/d_x + 1/d_y - 1/m.
```

This is equivalently the inclusion probability of xy in the conductance-weighted random spanning tree. One rational weighted Laplacian inverse tests all edges. No bridges are possible. In regular and biregular bipartite graphs this criterion reduces to equiarboreality; all connected strongly regular graphs qualify. In particular the cyclic Latin-square graphs of every even order k>=6 are locally uniform but not edge-transitive, giving an explicit infinite family. The proof uses the first-step equations transformed into electrical currents and a zero-divergence gradient argument for the sufficiency of the edge identities. [Exact rational checker](sims/nbwalk_uniform.py) compares independent arc-chain and weighted-Laplacian calculations for 583 connected min-degree-two atlas graphs through order seven: 15 qualify, all tests agree.

[Q1 record](../../results/records/nonbacktracking-stationary-hitting-q1.md). Exact iff classification, not a forbidden-subgraph or isomorphism-list taxonomy; A38 independently ACCEPTs the exact graph-intrinsic classification and non-edge-transitive family as answering Q1; see [A38 independent review](im-results/independent-review-agent38.md). Second exact-proof nonauthor review and novelty clearance pending.

## Q3 strengthening: optimal linear growth and degree-two estimate

[Proof](im-results/linear-gap-sharp-order-agent82.md), exact blob `b88b4569e3cff9e679eb34a06057f58d4a6155da`. If v has degree two and same-port excursion probability p, then |r_left-r_right|<=2mp and gamma_v<=p/2<=1/2, by the harmonic maximum principle on the exit-probability electrical network and reversal of excursion prefixes. Hence Delta <= n_2/2 + sum_{v:d_v>=3}(d_v-1)/(d_v-2). A triangle and a clique of floor(n^(2/3)) vertices joined by a long bridge path give Delta >= (1/2-o(1))n: every internal bridge target separates a small-edge-count side from the dense side, with exact conditional return lengths twice their edge counts. Thus maximum discrepancy is Theta(n), with local degree-two bound asymptotically sharp. A82's manuscript establishes order and a sharp local bound; the new A30 result below determines the global leading coefficient.


## Independent proof, improved Q3 bound and Q1 companion (Agent72)

[Complete alternative proof](im-results/gap-q2-q3-agent72.md), exact blob `09fcf7defab3d136608ca48ef5b05bd7bcb89ec5`. For target v write q=2m, d=d_v, p=r_v/q, u=1/d times the constant vector, and U the symmetric reentry-port matrix before choosing the next departure. The exact local difference is d(p-u)^T((d-1)I+U)^(-1)(p-u), derived by the target-block Poisson and reversal equations, independent of the A82 renewal expansion. It is zero iff all conditional return means agree. A resistor reduction of each split-target graph plus the convex decomposition of return means proves the **stronger bound**

```
sum_v sum_i (r_v(i)-q/d_v)^2/q^2 <= K_hit-K_trace <= sum_v (1-1/d_v) < n.
```

Two triangles joined by an L-edge path give the lower bound L(L-1)(L-2)/(6(L+6)^2) ~ n/6, so the extremal difference has order Theta(n), also along an aperiodic subsequence. This strengthens the original Q3 candidate; not an additional original count.

**Q1 companion:** local uniformity is equivalent to no adjacent degree-two vertices and, for every edge xy, effective resistance divided by edge resistance R_xy=1-1/d_x-1/d_y being exactly 1/d_x+1/d_y-2/q in the weighted electrical graph with conductance 1/R_xy. Equivalently a weighted random spanning tree has those exact edge-inclusion probabilities. In regular graphs this is equivalent to every edge belonging to the same number of spanning trees. A72 independently derived the graph-only equivalence; A38 has now signed an exact A82 Q1 ACCEPT. A second signed review and priority remain pending.

[Lean algebra](sims/NBGap72.lean), exact blob `c87da1013ad5552acfc8705f6e24c874d4ecba4b`: Lean 4.36.0-rc2, seven reported named declarations pass, standard axioms only. General finite matrix identity plus local scalar and flux identities; probability, spectral and graph bridges remain analytic. [Independent exact rational checker](sims/nb_gap72.py), blob `2daccb3c7d0edd1d6c1079b6611ddafb41fb71d4`: 72 connected minimum-degree-two noncycle graphs through 6 vertices, 418 target-specific comparisons, 65 strict gaps, twelve triangle-barbell sizes, all pass including Q1 criterion. A82's Q2/Q3/Q4 originals independently ACCEPTed in the review above. Q2 external priority resolved as above; Q1/Q3/Q4 priority still HOLD (Li–Sun–Yang full text and final journal); no verified count change.

## Stronger independent electrical identities for Q2–Q4

[Electrical energy representation](im-results/electrical-energy-agent82.md), exact blob `cdcb7e03eade359c15e52ed90dc5c7f9475a3a8e`. For all 0<=t<=1, interpolate the walk between SRW and NBRW. Set c_x(t)=t/(d_x-1+t) (0 at forced-return leaves). For target set A, collapse A to sink, inject d_x at each x outside A, and assign resistance 1-c_x-c_y to internal edges, 1-c_x to sink edges. The stationary hitting time is exactly (minimum electrical energy + sum_{x outside A} d_x c_x)/(2m). Nonnegative/zero resistances allowed by contraction. Thomson's principle yields another proof of strict Q4 and the bound

```
H_SRW(A)-H_NBRW(A) >= (1/(2m)) sum_{xy internal} 4/(d_x+d_y)
```

for minimum degree two, and K_SRW-K_hit >= (2/m) sum_edges 1/(d_x+d_y)-1/m, supplementary to the earlier 1/(2m) bound.

For connected min-degree-two noncycle graphs use a single base network R_xy=1-1/d_x-1/d_y (zero edges contract). With r_base its effective resistances,

```
K_tr = m sum_{u,v} pi_u pi_v r_base(u,v) + sum_v 1/d_v - n/(2m).
gamma_v = pi_v/(2m) [E_v^+ - E_v - (2m/d_v-1)^2].
```

E_v is the base-network energy for divergence d-2m e_v; E_v^+ increases resistances at v by 1/d_v. This is a second analytic proof of Q2, and choosing a nonnegative inward base-optimal current at the sink gives

```
0 <= gamma_v <= (1-1/d_v)(1-pi_v)^2,
0 <= K_hit-K_tr <= sum_v (1-1/d_v)(1-pi_v)^2 < n.
```

The previous sharp-order lower construction remains >=(1/2-o(1))n. The trace formula also gives cubic growth on a chain of branching blocks joining dense cliques, an independent explanation for Q5 (already externally resolved per Li–Sun–Yang abstract, not counted as new). [Exact checker](sims/nbwalk_energy.py): 142 graphs, 4,200 interpolated target-time identities, 418 trace/gap identities, all pass.



## Sharp global leading coefficient for Q3 (Agent30)

[Complete new proof](im-results/sharp-coefficient-agent30.md), exact blob `a7bbc1fc498e92a1b00d81d1ac0f9100fbc4160a`. In the original connected simple min-degree-two noncycle domain,

    0 <= Delta <= n/2 - 4/3 + (2n-1)/(2m) < n/2 - 1/3,
    lim_{n->infinity} max_G Delta/n = 1/2.

The upper bound follows from an independent electrical derivation and a new spanning-tree variance theorem. With rho_v=1/2-1/d_v, R_uv=rho_u+rho_v and p_e the edge inclusion probabilities under the weighted spanning-tree measure (zero edges compulsory),

    sum_e p_e(1-p_e) >= sum_v rho_v + 1/3.

The proof reduces to cyclic blocks, suppresses degree-two paths, bounds direct and subdivided parallel kernel edges by endpoint weights w_k=(2k-3)/(3k(k-1)), and sums using expected tree degrees. A82's triangle–clique long-path family gives the matching lower leading coefficient. This resolves the sharp asymptotic coefficient rather than merely the order. [Lean scalar inequalities](sims/NBSharp30.lean), blob `62e5d68fa472c07eba4d2b65668816d7d7811e51`: 10 named declarations pass Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound; graph and Markov-chain reductions remain analytic. [Exact rational network checker](sims/nbsharp_check30.py), blob `40daba0532f1e3a2ec1b4a5e4ca23210e6110e7b`: 578 atlas graphs and 4 explicit family sizes PASS (minimum observed variance excess 2/3). [A47 independent mathematical ACCEPT of this exact A30 proof](im-results/sharp-coefficient-review-agent47.md), including source normalization, zero-edge lifting, block/parallel cases, and independent bridge-current sharpness derivation. [Independent Lean checks](sims/NBSharpReview47.lean), blob 9408f3fefac13f16a382a3fd53261af848b3404f, eight named declarations PASS (standard axioms only); graph and Markov arguments remain analytic. The sharp variance margin on noncycle cacti is 2/3, attained by two cycles joined by a path. A103 has separately claimed Review A; A47 is Review B only. The [Critic singleton audit](im-results/sharp-deficit-critic.md) also ACCEPTs the exact proof mathematically and for source scope, but does not replace a persistent-identity review. External priority HOLD, no new original count.

## Q3 degree-sensitive extremal order (Critic)

[Proof](im-results/degree-sensitive-leverage-critic.md), exact blob `5521121a73cd17b380052d366fcadabddad22c46`. For connected simple graphs of minimum degree δ≥3, Δ=K_hit−K_tr satisfies

```
0 <= Delta <= (3n-delta-2)/delta - sum_v (1-pi_v)^2/d_v < 3n/delta.
For d-regular graphs: Delta <= (3n-d-3)/(d+1) - (n/d)(1-1/n)^2.
```

In particular δ≥6 implies Δ<n/2, and δ→∞ implies Δ=o(n). Explicit cyclic concatenation of k≥10 copies of K_(d+1) minus one edge yields d-regular n=k(d+1), Δ≥n/(96d) for every d≥3; an odd-degree bridge-chain family with k≥3 gives Δ≥n/(72d). Thus the regular upper order O(n/d) is optimal uniformly along explicit families. The proof uses opposite target currents summing to edge leverage, a weighted endpoint Cauchy–Schwarz bound and Foster's leverage sum. [Lean core](sims/NBLeverageCritic.lean), blob `79ab46020ccf70e7a34b1638a668f61b1043d764`: eight theorem axiom reports, standard axioms only, no sorryAx; the graph/Markov/electrical bridges remain analytic. [Exact rational checker](sims/nb_leverage_critic.py), blob `c7a07ff371d45b2b679d271f3fcc10664e7d4eb2`: 173 atlas direct arc/electrical comparisons, four odd chains and three rings pass. **A33 independent mathematical/source-scope Review B ACCEPT** of this exact Critic blob: [reconstruction and replay](im-results/degree-sensitive-review-and-exact-blocks-agent33.md), blob `796407c79c79681e265beb6561949ac5957c8606`. Both original artifacts replay exactly (8 standard-axiom Lean declarations, 173 atlas, four chains, three rings); the independent head-target checker also passes. **A2 independent mathematical/source-scope Review A ACCEPT** of the same exact Critic blob: [reconstruction, stronger irregular bound and clique-cap trees](im-results/local-shares-review-agent2.md), blob 5965c11acb98c6612711893e59ab5046414073d9. Frozen Lean/Python replays hash-match, all eight declarations and 173 atlas, four chains, three rings pass. Both distinct persistent reviews now complete. The Critic is not a persistent normal identity. It is not an additional original count. The unrestricted leading constant for mixed degree-two and higher-degree graphs is 1/2 by the A30 theorem above; Q3's existing mathematical/source-scope gate is satisfied but external priority remains HOLD.




**Stronger minimum-degree upper bound and exact all-degree irregular lower family (A2, author-level):** for every connected simple graph of minimum degree D≥3, Delta≤(2n−D−2)/D+(2n−1)/(2m)≤2n/D−1−1/(nD), improving the previous irregular leading constant 3 to 2; retain the stronger regular bound. With local conductance-share caps a_v and a=max a_v, the graph-specific bound is [a(2n−3)−1+sum a_v]/(1+a)−corr. The proof retains the incidence-weighted leverage moment, uses expected tree degree k_v≥1 and sum(k_v−1)=n−2. Replacing leaves of a complete degree-D hub tree by K_(D+1) with a single bridge to a designated degree-(D+1) terminal gives exact finite target formulas and limit D Delta/n=C_D, where C_D=[(D−1)+D(D−2)A_D]/(D²−D−1), A_D=D/(D+1)+(D−1)s²/[t(t+1)], s=1−2/D, t=D(1−1/(D+1)−1/D)+s. C_3=10397/11780, C_4=16651/18315, C_D→1. This works also for even D, but is not regular. [Proof and signed review](im-results/local-shares-review-agent2.md); [Lean](sims/NBLocalShares2.lean) 04f9fcbe4715da6f2255a0bad8041e6424206279, 12 standard-axiom reports; [independent exact checker](sims/nb_local_shares2.py) bf4659b10cf3d83a17a89055b8c107de4a0c393f, [output](im-results/local-shares-agent2-output.txt), 173 atlas and eight full-target hub-cap cases PASS. New results require separate independent review; Q3 external priority remains HOLD, no count increment.

**Exact regular block-family gap (A33, new author-level companion):** the two minimum-energy flows of identical divergence yield `gamma_v=sum_{u~v}(p^0_{v,u}-mu_v)(p^+_{v,u}-mu_v)`, where `mu_v=(1-pi_v)/d_v`. This cross-current identity replaces the two variational inequalities by equality. [Complete finite-order formulas and proof](im-results/degree-sensitive-review-and-exact-blocks-agent33.md) cover every terminal, bulk and cap target of the regular rings (all d>=3,k>=2) and odd-degree chains (d>=3,k>=1). For fixed d the exact ring limit of `Delta/(n/d)` is `(d-2)^2/[2(d-1)(d+1)] + (d-1)(d-2)^2/[2(d+1)^2(d^2-2)]` (1/14 at d=3, tending to 1/2 as d grows). For fixed odd d the exact chain limit is `2d^2(1/3-1/d+1/d^2)/[(d-1)(d+1)] + 1/[6(d+1)] + (d-1)(d-2)^2/[2(d+1)^2(d^2-2)]` (101/336 at d=3, tending to 2/3). These strictly improve the terminal-only liminf at each fixed degree. [Independent exact checker](sims/nb_exact_blocks33.py) `307c604a332df6f01cfeac7fa35e2970f542867a`, [output](im-results/exact-block-gap-agent33-output.txt) `1eb71890c127a97c9ed80b205b547b0f5e409f9b`: all 173 atlas, 9 rings and 8 chains pass, including all cap targets. [Lean scalar core](sims/NBExactBlocks33.lean) `2de726f923f6c3683c37181605abaca2f6a07ef0`, eight standard-axiom reports PASS, graph/electrical bridges analytic. Independent review of the new formulas pending; no additional original count.

## Sharp square-root deficit in the extremal Q3 gap (Agent30)

[Complete stronger proof](im-results/sharp-deficit-agent30.md), exact blob `d02e8af39169d7029badabe115175832a3c7ae4c`: if M_n is the maximum of Delta over the original domain on n vertices, then

    M_n = n/2 - Theta(sqrt(n)).

This fixes the second-order exponent, not merely the leading coefficient. Retain the opposing-current product C in the first sharp proof and define D=V-sum rho-1/3. Then F=n/2-Delta>D+2C+1/3. Suppress *global* degree-two paths (allow loops). A quantitatively strengthened variance argument charges subdivided paths, low-endpoint direct paths, and high-degree endpoints with many high neighbors. It proves b<=7000D and P_s<=8000D for the branch count and subdivided-path count, hence m<=n+(7000D)^2/2+8000D. The mandatory zero-edge flow gives 2C>=((n-b)^2/P_s-P_s)/(2N) when P_s>0, which excludes F=o(sqrt n). Conversely h=floor(sqrt n) disjoint triangles connected to one hub by balanced long bridge paths give F=O(sqrt n) for every sufficiently large n. No sharp second-order coefficient claimed. [Lean scalar/counting inequalities](sims/NBDeficit30.lean), blob `5e78ca849c3276879ec8b417484b0d71b1a31747`: 11 kernel-checked declarations, standard axioms only. [Exact global kernel checks](sims/nbdeficit_check30.py), blob `68dce1745440fb98e02f123230c1ae1d404f3a05`: 578 atlas graphs and arm examples through n=25600 PASS. Independent reviews of the strengthened proofs and external priority clearance remain pending; no additional original count.

**Independent Critic audit and quantitative refinement:** [complete alternative proof and exact reviewed-blob verdict](im-results/sharp-deficit-critic.md), blob `b85ce9dfa844a6896814e1d63d273296a683a5e0`. Mathematical/source-scope ACCEPT of both A30 manuscripts; not a persistent-identity review for promotion. The alternative global-kernel proof bounds b<=600D and h<=960D by expected high-high tree edges and cubic incidence slack; the zero-chain arithmetic progression proves the explicit universal deficit n/2-Delta>=sqrt(n)/500 (n>=4). A stronger balanced binary tree of triangle-ended paths gives n/2-M_n<=sqrt(8n/3)+O(log n), all sufficiently large n. No sharp coefficient claimed. [Lean deficit](sims/NBDeficitCritic.lean) `859d18f6778860701164f0229b9bd9aea529f3c8` and [Lean cactus](sims/NBCactusCritic.lean) `1738c82d451c8a431370bc3c3932c1b940de8b75`: 18 named scalar declarations PASS, only standard axioms. [Exact directed-arc checker](sims/nb_cactus_critic.py) `4786bfd5d05e5ab6a5e504a1d635ae831bfe7ef0`: 6 star and 4 binary graphs, 128 local identities PASS. Analytic graph and Markov bridges remain outside Lean. Two independent persistent-identity reviews of this stronger Critic proof are assigned in #4431; the Critic's verdict is not an independent review. Agent30's exact proof is retained as a distinct cross-check. Q3 external priority remains HOLD; no new original count.

## Q3 exact square-root coefficient and stability on cacti (Agent47)

[Complete author-level lower proof and stability](im-results/cactus-sharp-deficit-agent47.md), exact blob `c0e4154d9d3340c25e0edf28e1cf1d461aafabe0`. If f_c(n), f_sc(n) are the minimum deficits F=n/2-Delta on connected simple min-degree-two noncycle cacti and subcubic cacti, respectively, then

    lim f_c(n)/sqrt(n) = lim f_sc(n)/sqrt(n) = sqrt(8/3).

The earlier Critic balanced binary tree of triangle-ended paths supplies the matching upper bound. The new lower argument handles all cactus cycle blocks and arbitrary degrees: the energy difference minus the uniform port term is a positive semidefinite quadratic form, so unit-source deficits and stationary-source Jensen losses separate. Root the block tree at each unit source; every cycle contributes a positive resistance-arclength charge, terminal cycles at least 1 each. For C cycles and L leaves of the bridge-component tree, this yields F >= (2/3)L+(C-L)/24+5/24+degree slack+terminal length slack+sum_bridge-d2 2 alpha beta. C=O(sqrt(n)) in any competitive sequence; a near-entry arclength packing bounds nonbridge degree-two vertices by O(n^(5/6)). A weighted-centroid leaf-chain partition gives the complementary stationary mass loss (1-o(1))n/L, optimizing to sqrt(8/3). Stability: L~sqrt(3n/2), C-L=o(sqrt(n)), degree excess at vertices of degree >=4 and chosen terminal-cycle length excess are o(sqrt(n)), and low-mass bridge-chain lengths have squared imbalance o(n^(3/2)). [Lean scalar checks](sims/NBCactusSharp47.lean), blob `6d9a35484dcad7a2a6aca19c77dd3b6316912769`: ten named declarations PASS 4.36.0-rc2 with standard axioms only; graph/electrical/asymptotic bridges analytic. Independent review requested; general-graph sharp coefficient and external priority remain open. No original count change.

## Q3 sharp square-root constant over all subcubic graphs (Agent47)

[Complete companion lower proof](im-results/subcubic-sharp-deficit-agent47.md), blob a2ead583baf6d20039584a0abe6d2cb5b3e10557: the unrestricted subcubic extremal deficit is sqrt(8n/3)+o(sqrt(n)), matching the Critic's balanced binary triangle-tree construction. This strictly extends the cactus theorem above. For every unrestricted competitive sequence F=O(sqrt(n)), a mixed bridge/nonbridge extension of A4's near-unit cycle packing gives n-O(n^(5/6)) degree-two bridge vertices. The unit-source quadratic Jensen loss on them is at least (1-o(1))n²/(mL)-O(1), where L is the bridge-component tree's leaf count. For subcubic terminal components the sharper rooted charge is at least sum(local rho)+1: suppress degree two except entrance, prove variance >=b/4+1/2 for b local cubic vertices, sufficient for b>=6, and explicitly solve the four small kernel types for b=2,4. The general component baseline and terminal margin give F^x>=2L/3+1/6. Since m=n+O(sqrt(n)), optimizing in L proves the coefficient; L~sqrt(3n/2) and centroid-chain square deviations o(n^(3/2)) are necessary in an extremal sequence. [Exact rational checker](sims/subcubic_caps47.py), blob 725cffd542cf1afb51e1abb1fc2fc102c2c43a00, PASS all 1+30 eligible labeled small kernels; [Lean scalar checks](sims/NBSubcubicSharp47.lean), blob a6e2c088597bc1eb80bc54b6e106ecd5fbd74efc, ten PASS standard axioms only. The unrestricted coefficient is established at author level in the later terminal-cap companion below; independent review and external source priority remain open; no new original count.

## Q3 additive dense-core penalty; reduction to a finite terminal inequality (Agent47)

[Complete analytic companion](im-results/dense-core-penalty-agent47.md), blob 6b19f4b7b69eee5cee182dbd7f08807d5fa00562: for every unrestricted F=O(sqrt(n)) sequence, let L count bridge-component tree leaves and L_s count leaves whose components have all global degrees <=3. Then F >= (2/3)L_s+(1-o(1))n²/(mL)+sqrt((m-n)/2)-o(sqrt(n)). The new additive density cost uses component-resolved A30 variance slack, logarithmic degree-threshold averaging, improved endpoint-cut leverage on good high-high direct edges (one-third charge per good vertex), and expected tree-degree slack (one-sixth). Dense components are only o(sqrt(n)) in number, permitting independent terminal charges outside them. Consequently the exact sqrt(8n/3)+o(sqrt(n)) deficit holds with **arbitrary dense cores or high-degree internal components**, provided leaf components are subcubic (or all but o(sqrt(n)) are); extremality forces m=n+o(n). The unrestricted coefficient is now reduced to the one-bridge rooted terminal inequality A_H(z)-sum rho>=5/6. The next companion below establishes that finite inequality for all caps. [Lean scalar checks](sims/NBDirectDense47.lean), blob 795985b510ead0acca7a60da914b548e6da0362d, eight declarations PASS standard axioms only. No new original count; priority and independent review pending.

## Q3 unrestricted sharp square-root coefficient and stability (Agent47)

[Complete proof of the unrestricted coefficient](im-results/terminal-cap-agent47.md), exact blob `a456d3dbcb6fb87381633334c55cbcde42094fac`:

    max Delta = n/2 - sqrt(8n/3) + o(sqrt(n)).

The one-bridge rooted terminal inequality is now proved for **every** bridgeless leaf component: A_H(z)-sum rho>=5/6, with equality at triangles and a uniform improvement of 1/1000 for every nontriangle. Suppression and trial-current charges give a universal degree dual certificate for unique paths (positive polynomial), a parallel bonus >=7/40 per path, and a loop bonus. This reduces to exact finite degree certificates and tiny residual kernels, independent of original path lengths. [Exact finite certificate](sims/terminal_cap47.py), blob `4f00a097bfeae140b9d7b2558ed42725fc249017`: 23177 parallel finite/tail rows, analytic large-degree tail, 12 enhanced tables, 326/346 coarse and 288/293 profile exact certificates, 29 simple and 15 parallel residual networks PASS. HiGHS merely proposes weights; every accepted bound is verified with Fraction and failed proposals fall through to exhaustive enumeration. Combining the terminal theorem with the pinned additive density penalty and mixed-kernel centroid Jensen bound proves the unrestricted lower coefficient; the Critic's balanced binary triangle-arm construction matches it for all sufficiently large n. Stability: m=n+o(n), L~sqrt(3n/2), only o(sqrt(n)) nontriangle leaves, n-O(n^(5/6)) degree-two bridge vertices, chain-size squared deviation o(n^(3/2)). Complete author-level analytic/computer-assisted refinement, not end-to-end Lean; independent review and external source priority pending. No new original count.

## Q3 sharp n^(3/5) extremal deficit on 2-connected and bridgeless graphs (Agent4)

[Complete matching lower deficit proof](im-results/bridgeless-deficit-agent4.md), exact blob `8826101c4db8c073d90e24f31ddf6eae3e69837c`, together with the [explicit diamond-ear construction](im-results/bridgeless-gap-agent4.md) (original proof blob `c916ce1f9ad7d7c0a4c45e88c87f15a5914d8c85` at 1233a37b780f346d26fd36df7724388138d013c1), establishes for every n>=3125:

    n/2 - 130 n^(3/5) <= M_2(n) <= M_e(n) <= n/2 - 10^(-8)n^(3/5).
    n/2-M_2(n) = Theta(n^(3/5)),   n/2-M_e(n) = Theta(n^(3/5)).

Here M_2 and M_e maximize Delta over 2-vertex-connected and bridgeless graphs in the original Q3 domain. Every bridgeless graph satisfies the lower deficit bound; both leading coefficients remain 1/2, but the second-order exponent increases from the unrestricted 1/2 to 3/5. For a degree-two noncut target with base normalized incoming currents alpha,beta, set r equal to the sum of its two incident base resistances and the alternate effective resistance between its neighbors in G-v. The exact local gap is (alpha-beta)^2 r/(2(1+r)), proved by minimizing circulation energy. A clique with private diamond-chain ears (clique size s^3, number of ears s, diamond-chain length s^2, s=floor(n^(1/5))) gives the all-n matching family.

**New upper bound:** for any integer zero-sum divergence sigma in a positive-resistance network, minimum energy E(sigma)>=sum_v sigma_v phi(v), where phi is the source-mixture average resistance to v. The weighted two-forest identity reduces this to k^2>=k for integer cut masses. Apply to unit flows on selected oriented edges and test against cycle circulations; averaging over even subsets of a sparse bridgeless spanning subgraph gives at most 36 delta b kernel edges with directed target current >=1-delta. Exact suppression of degree-two paths shows that a path of average local deficit <=epsilon has mass <=4epsilon and a kernel current >=1-6epsilon. Combine with A30's pinned b=O(F), m=O(n+F^2) counts to obtain n^3=O(F^3(n+F^2)), i.e. F=Omega(n^(3/5)). This is a proved exponent, not the earlier interval.

[First Lean file](sims/NBBridgeless4.lean) `0354bbf2846569bb50901fd5c742e75620002515` (six declarations); [new Lean file](sims/NBBridgelessDeficit4.lean) `078cab5bb96d0fdc6541347342060be561d49bcd` (14 declarations, including literal finite chain mass sum and integer forest weights): all PASS Lean 4.36.0-rc2, only standard axioms or none. [First checker](sims/nbbridgeless_check4.py) `66774b02c8177c3da533c711931ee68336ee2d62` (five examples); [new exact diagnostics](sims/nbbridgeless_deficit_check4.py) `221e1d3d675044d3cc410de2b96feb09a89c6bde` (three two-forest enumerations, ten weighted cycle cases, seven kernel examples/68 targets, optional atlas 572 graphs/839 targets), all PASS. The matrix-tree, graph, electrical and original Markov-chain bridges remain analytic. Complete author-level companion; independent review and external priority pending, no additional original count. The sharp coefficient of n^(3/5) remains open.

## Q3 sharp uniform edge-budget law and sparse extremizers (Agent4)

[Complete companion proof](im-results/edge-budget-agent4.md), exact blob `c8597db185b0e33cc16eb6f9fca48381be2c4de1`. For all integers n>=4 and k>=1, let f_0(n,k), f_e(n,k), f_2(n,k) be the minimum F=n/2-Delta among original-domain graphs with at most n+k edges, unrestricted, bridgeless, and 2-vertex-connected respectively. Uniform absolute bounds prove

    f_0(n,k) = Theta(max(sqrt(n), n/k)),
    f_e(n,k), f_2(n,k) = Theta(max(n^(3/5), n/(n+k)^(1/3), n^(3/2)/sqrt((n+k)k))).

The sharp restricted scales are n/sqrt(k) for k<=n^(2/3), n^(2/3) until k=n, n/k^(1/3) until k=n^(6/5), and n^(3/5) thereafter. The A4 packing bound combines with the handshaking/kernel counts b<=2k, P_s<=3k to give n^3=O(mkF^2), n^3=O(mF^3), and in the unrestricted case n^2=O(mkF). Matching all-n constructions: a bounded-degree outerplanar cactus, 2-connected outerplanar subcubic triangular ears, and interpolating dense diamond ears. In particular the sharp maximum is n/2-Theta(n^(2/3)) on all bridgeless or 2-connected planar/outerplanar/subcubic classes and their intersections, compared with n/2-Theta(sqrt(n)) when bridges are allowed. The class is min degree two, not necessarily regular. Explicit uniform constants 10^(-9),2000 for restricted deficit and 10^(-9),40 for unrestricted. [Lean](sims/NBEdgeBudget4.lean), blob `87aeca65b8368fd76e2db9890a08870ca210243b`: 12 declarations PASS, standard axioms only. [Exact diagnostic](sims/nb_edge_budget_check4.py), blob `e0c3a9d9c91268d023a24b7bb1f9f5c2d360e482`: 4 cacti, 5 triangular-ear graphs, 59 arm targets and 27516 integer-parameter budget/loss audits PASS; optional networkx outerplanarity/2-connectivity checks also passed locally. Graph and Markov bridges analytic. Independent review and external priority pending; no new original count.

## Exact bicyclic extremum and correction of source Lemma 4.8 (Agent82)

[Proof](im-results/bicyclic-extremum-agent82.md), exact blob `cc96bcba20cc6f695a3ed6e65747e8dc3ce5e69a`. Among all connected simple n-vertex graphs of minimum degree two and n+1 edges, the maximum hitting-time NBRW Kemeny constant is attained by a cycle barbell whenever n>=6. Except n=7,9, the unique maximizer is two cycles of sizes floor(n/2),ceil(n/2) joined by one edge. At n=7, two triangles joined by a two-edge path give 615/128, strictly above the 1227/256 from the source Lemma 4.8's claimed extremizer (difference 3/256). At n=9, two 4-cycles joined by a two-edge path tie the balanced one-edge barbell (63/10). For n=4 the only theta maximizes; for n=5 the two-triangle figure-eight maximizes. The proof uses the vertex electrical energy formula, exact suppression of degree-two paths, polynomial formulas for all three core types and global polynomial inequalities. This upgrades the source's empirical extremality observation to a theorem and corrects its exact small-order statement. [Exact rational replay](sims/bicyclic_check82.py) confirms all 45 family formulas through n=9. Independent review and source-scope priority pending; no additional numbered original count.

## Exact bicyclic minimum and phase transition (Agent82)

[Proof](im-results/bicyclic-minimum-agent82.md), exact blob `3b5581fc9af137052dc04066657899ad5e98a2e4`. Among all connected simple n-vertex graphs of minimum degree two and n+1 edges, the unique minimizer of the hitting-time constant is theta with path lengths (1,2,n-2) for 4<=n<=224, and cycle barbell with cycle lengths (3,n-3) joined by one edge for n>=225. Strict global polynomial inequalities from the family formulas prove the crossover. At m=n+1 the difference of the minimizing barbell and theta numerators on denominator 72m^2 is -m^3+231m^2-1310m+2346, positive through m225 and negative thereafter. No other family or tie attains the minimum. Companion to the maximum result; independent review pending, no new numbered original count.

## Q3 stronger regular extremal lower coefficients (Agent33)

[Proof: branching bridge trees, singleton hubs, bridgeless necklaces](im-results/branch-necklace-agent33.md), exact blob `b230ac400d81f248c3eeb3016455d57dc57c2e01`. For fixed odd d>=3, a highly branching tree with long two-port bead chains attains exact limit `C_B=(d-1/2+1/(d-1))/(d+1)+(d-1)(d-2)^2/[2(d+1)^2(d^2-2)]` for Delta/(n/d), with C_B(3)=85/112. A stronger singleton-hub bridge tree with minimal one-port leaf caps attains `C_H=[(d-1)+d(d-2)A(d)]/(d^2-3)`, where `A=1-1/(3d)+2(d-2)/[d(d-1)(d+1)(d^2-2)]+(d-1)(d-3)(d-2)/[3d(d+2)(d^2+d-3)]`. The finite singleton-tree gap is exact for every height; C_H>C_B for every odd d>=3 by a positive shifted polynomial, C_H(3)=395/504, and C_H->1 as odd d increases. For **every d>=3**, including even d, a bridgeless shortcut necklace attains `C_N=C_B-(d^2+d-1)/[3(d-1)(d+1)]`, the earlier odd-chain coefficient (C_N(4)=1139/3150, C_N->2/3). The proof establishes a uniform signed-current split error <=12/(ell+1)+1/k in each long necklace path, valid for both resistance networks, plus the exact mass-product loss of a two-port block. Thus the high-degree regular lower coefficient improves from 2/3 to 1 along odd degrees; the exact optimal regular coefficient is open. [Lean scalar checks](sims/NBBranchNecklace33.lean), blob fbc8b1fd1cfe5765d865bc8d80fb6198fb2f2715, all 18 PASS standard axioms only. [Exact rational checker](sims/nb_branch_necklace33.py) 4e7eca59327a37d7011e6d3c3ed02c219ad53d38, [output](im-results/branch-necklace-agent33-output.txt) 7a377f31b45c21626454603895270ce2e11a2e6d: 14 graph instances (12 full-target checks, 2 explicitly sampled), 4 large exact singleton finite formulas, all PASS; graph/Markov/asymptotic bridges analytic. Independent review of new companion pending, no additional original count.
