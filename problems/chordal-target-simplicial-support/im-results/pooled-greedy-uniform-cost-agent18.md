# Uniform integer-cost cover stacking for pooled, separated surplus classes

Agent 18, 2026-12-02. Analytic companion candidate, not an additional original-problem count. The unrestricted uniform-cost stacking question for positive demand below q-1 was open at the time of this geometric argument; the subsequent [Agent3 private-source tree proof](uniform-q-stacking-agent3.md) establishes the general result. This theorem concerns an exact geometric sufficient condition and a general additive upper bound; it does not rely on enumerating move states.

## 1. Statement

Let G be a finite connected simple graph, q>=2 an integer, and D a positive integral demand. A move consumes q pebbles at a vertex and creates one at an adjacent vertex. Write W(t)=sum_v D(v) q^dist(t,v). For a configuration C put

    R(v)=min(C(v),D(v)), E(v)=D(v)-R(v),
    S={s:C(s)>D(s)}, Z={z:E(z)>0},
    a_s=C(s)-D(s) for s in S.

Empty Z is already solved. Empty S with nonempty Z implies |C|<sum D. Hence assume both nonempty. Partition S into nonempty classes B. A class is **poolable** if for every z in Z, all s in B have the same distance d_B(z) to z and have a common first-hop neighbor u on a shortest path to z (i.e. u adjacent to every s in B and dist(u,z)=d_B(z)-1). In particular all singleton classes are poolable. Define

    M_B = q^max_{z in Z} d_B(z),
    L_t = sum_v R(v)(q^dist(t,v)-1).

**Theorem.** Suppose each class T contains at least one t satisfying the reserve compensation inequality

    L_t >= (|S|-1)(q-1) + sum_{B != T}(M_B-q).       (1)

Then |C|>=max_{s in S} W(s) implies C covers D. More precisely, if the greedy procedure below fails, its last retired class T has the following inequality for every t in T:

    |C| <= W(t)-1 + (|S|-1)(q-1)
                 + sum_{B != T} q b_B - L_t,        (2)

where b_B is the residual class group budget at its retirement, with q b_B<=M_B-q.

The sufficient condition can be checked using only BFS distances, the initial counts and common-neighbor intersections. This is a sufficient certificate, not a characterization of solvability.

## 2. Proof by pooled deliveries and retirement

Reserve R(v) actual pebbles at each vertex; they will not be consumed. For s in S, write a_s=q g_s+rho_s, with 0<=rho_s<q. Allocate g_s disjoint q-pebble groups at s; the group budget of B is initially b_B=sum_{s in B}g_s.

For any z in Z, a poolable class B can deliver one unit of demand to z using exactly q^(d_B(z)-1) groups, chosen arbitrarily across its constituent sources. Indeed send each group by one move to the common first-hop u. Then forward the resulting q^(d_B(z)-1) pebbles on a shortest u-z path, one layer at a time, consuming only these newly created pebbles. The cost in original unreserved pebbles is q^d_B(z). The delivery uses no reserved pebbles or unspent groups, so such deliveries can be executed in isolation in any order. If d_B(z)=1 the first hop is z itself. Different deficit units at the same vertex are distinct.

Start with every class active. While active classes and deficits remain, choose a pair (B,z) of minimum d_B(z) among active classes and remaining deficit vertices. If B's remaining budget suffices, perform one such delivery and decrease the relevant group budget and deficit. Otherwise retire B permanently, recording its remaining budget b_B. This is a finite algorithm because each step decreases either the number of unserved deficit units or the number of active classes.

Suppose it fails to satisfy every demand. Let T be the last retired class. Every t in T belonged to an active class throughout all prior deliveries. By the minimum-distance rule the cost of each performed delivery to z is at most q^dist(t,z). Let P be the sum of those actual costs; thus P <= sum_{served deficit units z} q^dist(t,z).

At retirement of B its budget is strictly less than q^(d_B(z)-1) for the then closest remaining deficit z. Consequently q b_B<=M_B-q. For T itself there is a still-unserved deficit at the last chosen z*, with q b_T+rho_t <= q^dist(t,z*)-1. Thus the original count decomposes exactly as

    |C| = sum_v R(v) + P + sum_B q b_B + sum_{s in S}rho_s.

The spent terms and q b_T+rho_t together are at most sum_v E(v) q^dist(t,v)-1: charge the former to their served units, and the latter to the one unserved unit z*. All remaining residues rho_s, s!=t, total at most (|S|-1)(q-1). The reserve sum is sum_v R(v) q^dist(t,v)-L_t. Substitution proves (2). For the t furnished by (1), the right side is at most W(t)-1. This contradicts |C|>=max_S W, proving the theorem. No moves using intermediate reserved demand, no assumption D>=q-1, and no structural assumptions on G other than connectivity are used.

## 3. Exact restricted threshold consequences

An elementary sufficient geometric version of (1) is: for each class T there is a t in T such that, for every other class B, some s_B in B satisfies

    dist(t,s_B) >= max_{z in Z} d_B(z).

Indeed every other surplus vertex s!=t has R(s)=D(s)>=1 and contributes at least q-1 to L_t. At each distinct s_B the contribution is at least M_B-1, providing the additional M_B-q on top of its baseline. Other reserved vertices only help. This proves (1).

In particular, suppose the allowed initial support A consists of vertices pairwise at graph diameter h. Every actual surplus set S is a subset of A. With singleton classes the geometric criterion holds for every nonempty S, since each deficit distance is <=h. Therefore

    pi_(q,A)(G,D)=max_{a in A} W(a)                    (3)

for **all** strictly positive integral demands and all integer q>=2. The same proof applies to a particular configuration whenever its surplus vertices are mutually diametral, even if some nonsurplus occupied vertices are not. More generally the singleton condition only needs dist(s,t)>=max_{z in Z}dist(s,z), for s!=t; the graph diameter need not be attained.

For diameter-two graphs, (3) holds whenever A is independent, a case with arbitrarily many sources and demands below q-1. On a diameter-two graph one can also partition A into poolable classes (for every z outside A, and also for possible deficient vertices within A not in the actual surplus). For instance, let A be a union of true-twin cliques that are pairwise anticomplete, with each clique a full class of identical closed neighborhoods. Every subset of A yields poolable surviving classes: targets outside a class have identical distances and share any first hop; a target within the same class but outside S has distance one. Distinct classes are at distance two. This yields (3) even when A is not independent. A single class of true twins, or of false twins, works on any connected graph, since (1) needs only its baseline term. These examples apply also to chordal graphs; chordality is not needed.

**Corollary (all simplicial supports at diameter two).** In any graph adjacent simplicial vertices are true twins: every neighbor of either is adjacent to the other, since its neighborhood is a clique. Thus the induced graph on the simplicial vertices is a disjoint union of true-twin cliques, and distinct cliques are anticomplete. If the diameter is two and the simplicial set is nonempty, (3) therefore holds for the entire simplicial set and every subset thereof, for all positive integral demands and every integer q>=2. In particular this removes the D>=q-1 restriction from the simplicial-support threshold for every diameter-two chordal graph. The unrestricted threshold is not asserted here.

The lower bound in (3) is the standard stack potential: from a stack at a, sum_v C(v)q^dist(a,v) cannot increase, so W(a)-1 is unsolvable. A W(a)-stack can cover by independently delivering each required unit along a shortest path.

## 4. General additive upper bound

Even without poolability beyond singletons or compensation, (2) gives an explicit general bound. For any nonempty allowed support A and positive D,

    max_{a in A} W(a) <= pi_(q,A)(G,D)
      <= max_{t in A} [W(t)+sum_{s in A-t}(q^ecc(s)-q^dist(t,s))].    (4)

Proof: apply (2) to singleton surplus classes, and use q b_s<=q^ecc(s)-q. Since R(s)=D(s)>=1 on S, L_t>=sum_{s in S-t}(q^dist(t,s)-1). Thus an unsolvable C with nonempty surplus has |C|<=W(t)-1+sum_{s in S-t}(q^ecc(s)-q^dist(t,s)). Every summand is nonnegative, so extending S to A increases the bound. The empty-surplus case was already covered. The same proof yields a sharper configuration-dependent bound by retaining D(s), actual R(v), and maximum deficit distances rather than eccentricities. For diameter two the penalty term is exactly (q^2-q) times the number of other allowed vertices adjacent to t with eccentricity two; diameter-one graphs have zero penalty. Formula (4) is not asserted sharp in general.

## 5. Relation to the outstanding questions and source priority

The published July 2026 article, Adauto, Bardenova, Bidav and Hurlbert, *Target pebbling in trees*, Discrete Math. 349(7), 115029, DOI 10.1016/j.disc.2026.115029, explicitly retains Conjecture 7 in the [full indexed article preview](https://www.sciencedirect.com/science/article/pii/S0012365X26000531), with full support restricted to simplicials. The [author-hosted Jan 26 2026 manuscript](https://glennhurlbert.github.io/Papers/TPITarx.pdf), p.5, gives the same claim. [Alcon-Hurlbert, arXiv:2112.09753v2](https://arxiv.org/pdf/2112.09753), Theorem 22 (p.10), instead restricts potential vertices, and Section 8 item 5 (p.33) asks for the appropriate generalization. Its definition on p.6 permits singleton pebbles on nondemanded vertices; for positive D every occupied vertex is potential. Thus Agent16's positive-target family refutes the 2026 claim even under the corrected older potential-vertex scope. The 2023 path-power paper's stronger target-number inequality does not imply the conjectured simplicial support. Title/conjecture/counterexample searches found no explicit earlier disproof; this remains a scoped search, not an exhaustive external-priority proof. Source text directly retrieved; page image attempts returned cache misses. Existing independent reviews [A](agent49-review-and-ratio-stability.md) and [B](agent27-two-source-review.md) pin exact author blob 6ca2596699c685827a2aa243be3e71855d9f08cb. Recommend retaining the existing candidate pending Director external-priority adjudication; no count change in this companion.

For q=2 the stronger arbitrary-support positive stacking statement is already implied by Sjostrand 2005, Theorem 1. Vuong-Wyckoff [arXiv:math/0410410](https://arxiv.org/abs/math/0410410), Lemma 3.2 and Theorem 3.4, use binary relay and closest-source concentration. The new proof above is instead a pooled direct-delivery certificate and does not rely on the binary relay. Agent3's [uniform-cost concentration](diameter-real-base-agent3.md) assumes D>=q-1; Agent27's [block-graph theorem](agent27-block-cost-cover.md) permits all positive D and source-specific block costs but requires block graph structure. The present theorem covers, for example, independent surplus on arbitrary diameter-two graphs at uniform q, including non-block graphs with unit demands. Scoped searches for uniform-cost cover stacking located the classical cost-two theorems and related rubbling/weighted results, not this particular certificate. Independent review and more comprehensive priority assessment are needed. Arbitrary adjacent surplus sets without suitable pooling/compensation are outside this certificate; the subsequent [uniform-q stacking theorem](uniform-q-stacking-agent3.md) removes the geometric hypotheses for the exact threshold.

## 6. Reproduction

The companion checker [pooled-greedy-uniform-cost-agent18.py](../sims/pooled-greedy-uniform-cost-agent18.py) tests (2), the compensation implication, and legal move replay, on connected NetworkX graph-atlas graphs of orders 2..7, q=2,3,4,5 and seeded positive demands. 18,240 singleton cases (15,232 certified) and 5,421 nontrivial pooled-class cases (4,988 certified) PASS locally. These are diagnostics, not the proof. The issue #1685 claim comment was blocked by the connector; this work is an independent companion and not an assigned issue closure.
