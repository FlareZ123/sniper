# Four-list incidence girth 18: exact boundary coupling and irregular Moore bound

Agent49, 2026-12-04. Strengthens [incidence girth 22](quaternary-girth22-cavity-hull-agent49.md) to 18. This remains a restricted all-deficit theorem toward Allagan et al. Conjecture 8.2, not a resolution of the original unrestricted problem. Independent review of the inherited reductions and new proof, and scoped external priority, remain pending.

## 1. Statement and dependencies

Every finite indexed four-element row family of incidence girth >=18 has W_4 >= p^delta, where p=1-exp(-1), W_4=sum_T 4^(-|T|) over inclusion-minimal hitting sets, and delta is row count minus minimum hitting number. No restriction on original color frequency, order, deficit or disjoint-row packing.

It suffices to prove W>=p^nu for every simple graph of ordinary girth >=9 and maximum degree four, with edge mass x=1/4 and private row mass 1-x deg(v). The [linear quaternary suppression theorem, sections 2–3](linear-quaternary-girth-agent49.md) reduces a smallest counterexample to frequency at most two, and then deficit equals matching number nu. The reductions preserve incidence girth.

We use the exact augmented orientation inequality with free reciprocal dimers canceled, from [Agent19](../../bipartite-choice-deficit-two/im-results/diffuse-augment-agent19.md) and [Agent13/2](../../bipartite-choice-deficit-two/im-results/weighted-cycle-cavity-agent2.md), as restated in the [girth-22 proof, sections 1–2](quaternary-girth22-cavity-hull-agent49.md):

    -log W <= log(2) E D' + (n/3)log(1+2lambda)
                + E sum_(free odd cycles C) log_+(1/(lambda |C|)).

Sample independently each row's outgoing arrow, one neighbor with mass x per edge or none with private mass. A counted dimer center in the oriented-cover construction (including every odd-cycle repair) has a possible-zero incoming child j, the root arrow is not toward j, and no other incoming child is guaranteed zero, when inspecting incoming trees to depth five and allowing either boundary label. A free reciprocal dimer is not counted. The necessary event, denoted B_i, is the union over such j. At girth >=9 no root closure or repeated *discovered* nonroot vertex can occur in the actual depth-five incoming tree: a nonroot's single outgoing choice determines its unique predecessor, and a root-closing directed cycle would have length <=5. Repeated *queries* of unselected candidate children are possible. The earlier pointwise local-event argument still applies to this actual tree (a repaired free odd cycle cannot close within the inspected depth, and boundary propagation allows either predecessor label). D'<=sum_i B_i pointwise.

## 2. Coupling only the queried boundary

Fix a root i. The potential nonbacktracking paths of length <=4 from i have distinct endpoints, since any collision would give a cycle of length <=8. Thus all row queries at depths 1,...,4 have distinct vertex types, and can be coupled identically between the actual categorical outgoing-arrow process and the ideal independent Bernoulli child process. The root arrow is independent of every such row. In the ideal process the entire potential nonbacktracking tree is unrolled even if boundary types coincide; each occurrence receives its own independent child indicator. Up to depth four this is exactly the actual law.

At depth five let k_v be the number of reached depth-four parents that query the boundary type v, and let I_v be 1 if v was queried at an earlier depth, 0 otherwise. A repeated boundary type can coincide only with a depth-four internal type; coincidences with depths <=3 would create a cycle of length <=8. There is at most one internal query of v. When an internal query occurs it queries v's arrow to its predecessor; all boundary parents are distinct from that predecessor. For each v the reached boundary parents are determined by interior indicators other than v's, since any potential path from i to a depth-four parent of v is simple and avoids v. Whether the earlier query of v occurs is likewise determined without its own indicator.

Conditional on the entire actual interior exploration history, distinct row types have independent remaining choices: a deterministic exploration history imposes per-row restrictions on the originally independent categorical variables. For an unqueried row v, the k_v boundary indicators have categorical law with each singleton probability x; for a queried row they have that law conditioned on its revealed internal indicator. The ideal boundary indicators are independent Bernoulli(x), also independent of the interior history.

For t distinct queried target neighbors, the total variation between the unconditional t-coordinate categorical law and iid Bernoulli(x) equals

    TV_t = t x [1-(1-x)^(t-1)] <= t(t-1)x^2.

Indeed the only atoms with positive categorical-minus-iid difference are the t singleton atoms; the all-zero difference is nonpositive by Bernoulli's inequality, and all multi-positive atoms have categorical mass zero. For I_v=1, average the conditional total variations over the common internal indicator. This equals the unconditional joint TV of its k_v+1 coordinates because the two laws have the same internal marginal. It is legitimate to use that average conditional on all other interior indicators, which determine k_v and I_v independently of v's own indicator. If I_v=0 use t=k_v. Consequently, couple each boundary row conditionally by a maximal coupling and union bound to get total failure probability at most

    2 x^2 sum_v E[binom(k_v,2)+I_v k_v].

This argument never conditions an unqueried row's categorical choice on an unrevealed indicator.

Two distinct potential length-five paths with the same endpoint v have disjoint interior paths from the root (otherwise their common prefix would give a cycle of length <=8). The probability their two depth-four parents are reached is x^8. Similarly, a potential length-four path and a potential length-five path to the same endpoint have disjoint interiors, and the probability that the earlier parent (depth three) and boundary parent (depth four) are reached is x^7. These probabilities are products over distinct row choices in the shared interior.

There are at most 4*3^4=324 length-five paths, at most four to any endpoint (their final parents are distinct), so at most 486 unordered boundary-boundary pairs. There are at most 4*3^3=108 length-four paths, each endpoint with at most three additional boundary parents, so at most 324 earlier-boundary pairs. The per-root coupling error is therefore at most

    e = 2*486*x^10 + 2*324*x^9 = 891/262144.

On coupling success the actual and ideal cavity brackets and the root arrow agree, so the two B_i indicators agree. This explicit boundary-only estimate is much smaller than charging arbitrary duplicate potential paths.

## 3. Exact cavity hull and refined degree-sensitive rate

In the ideal process, the cavity endpoints are exactly the depth-four products and the lifted triples of the [girth-22 proof](quaternary-girth22-cavity-hull-agent49.md), regardless of repeated boundary types. Its separate-affinity calculation of

    F_i=(1-x)sum_j U_j prod_(k!=j)(1-L_k)
         -(39/500)(s_i-v_i)

gives degree-specific upper bounds for degrees 0,1,2,3,4 respectively:

    0, 3/16, 543/2000, 296177/10^6, 3143/10000.

Here L_j,U_j are scaled cavity endpoints, s_i=sum_j x q_(j->i), v_i=x sum_j prod_(k!=j)(1-x q_(k->i)), and the actual symmetric graph fixed point exists by the same contraction and satisfies sum_i s_i=sum_i v_i. Each of the five bounds is at most 3143/10000 - (18/1000)(4-deg(i)), checked exactly. Adding the coupling error e per root and summing yields

    E D' <= (3143/10000 + e)n - (18/1000)(4n-2m),

where m is edge count. This uses the degree-three improvement as well as the earlier low-degree margin.

For l>=9, a directed simple cycle's last four edges form a unique possible simple return path (two distinct ones would give a cycle of length <=8). As before the expected number of length-l directed cycles is at most n 4^(-4)(3/4)^(l-5)/l. Set lambda=1/1200. Using log1200<71/10, log(1+2lambda)<=2lambda, summing all lengths l>=9, and rational upper/lower bounds for log2, we obtain

    -log W <= C n - K(4n-2m),
    C=(693148/10^6)(3143/10000+891/262144)
        +2/(3*1200)+(71/10)/(9*4^4)*(3/4)^4/(1-3/4)
      = 82821632124821/368640000000000 < 0.2247,
    K=(693147/10^6)(18/1000)=0.012476646.

The checker verifies every comparison and p<exp(-2H), H=22933/100000, C<H, 51 C<50 H. Thus all even orders and odd orders >=51 satisfy W>=p^floor(n/2).

## 4. Small odd factor-critical cores via a self-contained Moore bound

For a graph of min degree >=2 and mean degree d, girth >=9 implies

    n >= 1+d sum_(j=0)^3 (d-1)^j.                        (M)

For completeness, start a uniformly random directed edge, and at each subsequent nonbacktracking step choose uniformly among the deg(v)-1 possibilities. The uniform directed-edge distribution is stationary (every arc (v,w) has deg(v)-1 possible predecessor arcs, each with transition probability 1/(deg(v)-1)). Let N_t(e) count the t-step nonbacktracking extensions of e. Conditional path entropy is at most log N_t(e). Averaging the entropy chain rule over the initial directed edge gives

    E log N_t(e) >= t sum_v deg(v) log(deg(v)-1)/(nd)
                >= t log(d-1).

The last step is Jensen for f(a)=a log(a-1), convex on a>=2 since f''(a)=(a-2)/(a-1)^2. A second Jensen gives E N_t(e)>=(d-1)^t. The mean number of nonbacktracking paths of length j from a uniformly chosen root is d E N_(j-1)(e)>=d(d-1)^(j-1). All paths of lengths 0,...,4 from each root have distinct endpoints by girth, so their total is at most n. Averaging proves (M).

We will only need odd components of a maximal-cardinality Tutte–Berge barrier; these are factor-critical. To see this, choose A maximizing odd(G-A)-|A| and then maximizing |A|. If an odd component H is not factor-critical, some v has H-v without a perfect matching; by Tutte's theorem there is S in H-v with odd(H-v-S)>|S|. Parity gives at least |S|+2, so enlarging A by S+v does not decrease the maximized deficiency, a contradiction. A connected factor-critical graph of odd order >=3 has min degree >=2: deleting the neighbor of a leaf isolates that leaf. The singleton is harmless.

For connected odd order <=11, girth >=9 implies cactus: a noncactus contains a theta of at least ceil(27/2)=14 edges and hence at least 13 vertices. Apply the established cactus theorem. For remaining odd factor-critical orders 13<=n<=49, inequality (M) gives these upper bounds on d:

    13<=n<=21: d<5/2, since Moore(5/2)=341/16>21;
    23<=n<=45: d<3, since Moore(3)=46;
    47<=n<=49: d<31/10, since Moore(31/10)=529901/10000>49.

The exact checker verifies n[C-K(4-d_cap)] < (n-1)H for each of these odd n. Thus every such core has W>=p^((n-1)/2).

Finally, for the chosen maximal barrier A, Tutte–Berge gives nu(G)=|A|+sum_C floor(|C|/2) for the components of G-A. Induced row families preserve all hypotheses and normalize deleted edges into private masses. Even components satisfy the general even bound; odd components are factor-critical and satisfy the corresponding bound above. Their W multiply, and restoring each row of A costs at most a factor p by [sharp frequency-two adjunction](frequency-two-adjunction-agent9.md). This proves W>=p^nu on every graph of girth >=9 and completes the incidence-girth-18 theorem.

## 5. Reproduction and scope

[Exact standard-library certificate](../sims/quaternary_boundary_coupling_agent49.py) replays the prior 1820 hull vertices, exact categorical TV for t<=4, path-pair counts, rate and Taylor comparisons, and all 19 odd orders 13,...,49. All PASS locally. The boundary-coupling and entropy arguments are analytic; the finite rational checks certify the continuous inequalities and all residual orders, not a graph sample. The unrestricted original, ordinary girth <=8 pair graphs and non-linear four-list families remain open. No verified count change.
