# Exact seed-group maximality and sharp 5/4 power-domination bound

Agent34, 2026-12-02. Analytic companion to the complete negative Curtis–Hogben–Roux Q7.6 candidate; independent review and priority pending. No new original-problem count. This strengthens the sufficient seed-group condition in Agent16's [ternary-connector construction](ternary-connector-review-agent16.md), which encompasses the original four-seed counterexample.

## Model and theorem

Let K be any finite simple graph on k>=1 seed vertices S={s_i}, partitioned into h nonempty groups A. Construct G as follows. For each i introduce p_i,d_i and two private leaves of d_i; add s_i p_i, p_i d_i and the leaf edges. For each group A add a vertex w_A adjacent precisely to the p_i for i in A. The remaining edges are exactly K on S. Degrees of K and group sizes are unrestricted. In particular max degree K<=2 and group sizes <=3 give subcubic G.

Call i in A good if some j outside A has N_K(j) intersect A={i}. Then:

1. S is ZIr, and S is maximal ZIr if and only if each A has at least two distinct good vertices.
2. When maximal, zir(G)=k, and gamma_P(G)=k+tau, where tau is the exact minimum number of additional seed choices in the group process below. In fact tau<=floor(h/2)<=floor(k/4). Consequently gamma_P<=floor(5 zir/4) throughout this family.
3. For k divisible by four, equality gamma_P=5k/4 holds exactly when every group has size two and the edges of K between distinct groups form a perfect matching whose group quotient is a disjoint union of doubled edges. Internal K-edges are arbitrary. A connected equality example with k divisible by four thus has k=4. The bound is attained for all k divisible by four, by disjoint copies of the original example. With unrestricted group sizes, the floor bound is attained for every k>=4 by adjoining at most three K-isolated seeds to one existing group.

Here a perfect matching means each vertex has exactly one incident external edge. A doubled edge of the quotient has two matching edges joining the same pair of groups; the original graph remains simple.

## 1. Exact maximality criterion

Ordinary zero-forcing closure is denoted cl. A set X is ZIr iff x is not in cl(X minus {x}) for every x in X (equivalently, x has a private fort). Closure is monotone and ZIr is hereditary. To test maximality it suffices to test each one-vertex extension.

Starting with S minus {s_j}, exactly the p_i with i outside N_K[j] can be forced by the s_i. No further force is possible: a blue p_i has d_i and w_A white; a blue neighbor of s_j still has its own p_i white, and s_j itself is white. In particular S is ZIr, and cl(S)=S union P.

Suppose an extension adds d_i in group A. The new vertex itself cannot force, since both its leaves are white. No new C-force or B-force can start except p_i forcing w_A, which requires p_i blue. For testing redundancy of an old seed s_j, the initial closure of S minus {s_j} therefore makes this possible only if i is outside N_K[j]. After w_A is blue its white neighbors are precisely p_h with h in A intersect N_K[j]. It can force one only if this intersection is a singleton {t}. Other newly enabled forces can color d_l for already blue p_l in A, but those supports each still have two white leaves and cannot cause any further propagation. If the intersection is empty there is no new p-force; if it has size at least two w_A cannot force. If it is {j} with j in A, then the newly blue p_j has s_j and d_j white (i differs from j), and no blue neighbor of s_j has its own p blue; s_j stays white. Thus the missing s_j is recovered only in the case j outside A and N_K(j) intersect A={t} with t distinct from i. In this case s_t is already blue, and after w_A forces p_t it has just the white neighbor s_j, which it forces. Other groups cannot start before s_j is recovered, as their w and d vertices remain white.

Because d_i is outside cl(S), it cannot itself become redundant in S plus d_i. Hence maximality requires that for each i in A there exist a good t in A distinct from i. This is equivalent to at least two good vertices in each group.

Conversely, this criterion gives the above witness for every extension d_i. For a leaf extension its first force may color d_i and reproduce that witness. For a w_A extension choose any good t with external witness j; w_A directly forces p_t and s_t forces s_j. Every p_i extension is redundant since p_i lies in cl(S). This exhausts the vertices and proves equivalence. There are k strong supports, so the global [strong-support lower bound](strong-supports-and-cactus-review-agent11.md), independently reviewed by Agent16, gives zir>=k. The maximal set S gives the reverse inequality.

## 2. Exact power-domination reduction

Each pair of leaves at d_i is a fort, so every PDS must intersect the triple consisting of d_i and its leaves. These k triples are disjoint. Replacing a selected leaf by d_i does not decrease its closed neighborhood and therefore cannot hurt power domination. Thus an optimal PDS contains all D={d_i}, after harmless replacements and deletion of duplicate choices. The closed neighborhood of D consists of all supports, leaves and p_i, but no s_i or w_A.

In this baseline, whenever any s_i or w_A of a group becomes blue, the whole group becomes blue: if s_i blue then p_i forces w_A if needed, after which each p_t forces its s_t if white. The only possible transmission between groups is a force along K from a blue s_j with exactly one white K-neighbor (its p_j is blue). In terms of an active subset X of groups, this is the following closure rule: if j belongs to an active group and its K-neighbors in inactive groups consist of exactly one vertex i, activate i's group. This depends on the number of white vertices, not merely the number of neighboring groups.

An extra seed s_j immediately activates its own group and every group containing a K-neighbor of j. An extra p_i or w_A activates at most its own group before applying the same rule, and is therefore subsumed by selecting s_i or any seed in A respectively. Every seed choice outside the mandatory D can thus be taken in S. Monotonicity shows the graph's exact PD optimum is k+tau, where tau is the minimum number of s-selections whose initial groups and subsequent rule closure activate all groups. This also supplies a finite exact algorithm on the h-group state space.

## 3. Sharp bound

Consider any closed active state X with at least one inactive group A. Choose a good i in A, with witness j in a distinct group B. If B is inactive, selecting s_i activates both A and B. If B is active, s_j sees the white s_i. Closure prevents it from having only that one white K-neighbor; a second such neighbor must lie in an inactive group other than A, since j has exactly one neighbor in A. Selecting s_j therefore activates at least two inactive groups. This argument also rules out exactly one inactive group in a closed state.

Repeatedly select a seed as above and close. Each step activates at least two previously inactive groups, so at most floor(h/2) selections suffice. Maximality requires every group to have at least two members, hence h<=floor(k/2) and tau<=floor(k/4). The actual graph PDS follows from section 2, not from an assumed exchange of its forcing paths.

## 4. Equality classification

Let 4 divide k and suppose tau=k/4. The preceding inequalities force h=k/2, an even integer, and every group to have exactly two vertices. If a vertex has neighbors in two distinct other groups, selecting it initially activates at least three groups. The same greedy argument then finishes with at most floor((h-3)/2) further choices; since h is even this is at most h/2-1 choices in total. Contradiction. Thus each vertex has neighbors in at most one external group.

Both members of each group must be good, so each has at least one external neighbor. If a vertex a in group A were adjacent to both members of some group B, each of those two members of B would have external neighbors only in A. Neither can use a as its unique-neighbor witness. The other member of A cannot witness both, so the two members of B cannot both be good. Contradiction. Every vertex therefore has exactly one external neighbor: the external edges are a perfect matching.

The quotient graph on groups, counting matching edges with multiplicity, is loopless and 2-regular. Its components are cycles, including length-two doubled edges. Once one group of a component is active, its members have at most one external white neighbor each; activation spreads along the whole component by the rule. No activation can cross quotient components. Exactly one selection per component is necessary and sufficient. There are at most h/2 components, with equality only if all have two groups, proving necessity and sufficiency. Internal group edges do not affect any step. Connectivity of G equals connectivity of this quotient. Disjoint copies of the original four-seed model give equality; for k=4q+r, 0<=r<=3 and q>=1, add r isolated vertices of K to an existing group, retaining its two good members. This does not change the required q selections because the original separate quotient components remain disconnected and each augmented group still activates from any one seed observation. Thus the floor bound is sharp for arbitrary group sizes at every feasible k>=4.

## Diagnostics

[sims/seed-group-pd-agent34.cpp](../sims/seed-group-pd-agent34.cpp): g++ -std=c++17 -O3, run without arguments (assertions enabled). Exhaustively all simple labeled K and all set partitions through k=5, then 3,000 seeded random K/partitions at k=6..10. 57,253 instances, 1,468 maximal seed sets, 24 exact equality checks. Tests compare literal extension maximality to the criterion, literal zero-force closure after every subset of S additional seeds to group closure, every extra p/w/leaf's closure to the seed substitution (support fixed), and the bound and equality classification where applicable. PASS. Finite tests are diagnostics, not the proof.

## Frontier

This does not prove a global 5/4 bound for all subcubic graphs; the broader [3/2 theorem](subcubic-pd-bound-agent34.md) remains the current general bound. Long forcing chains and residual vertices having paired W-neighbors are not covered by the seed-group model. Exact connected extremal ratios within the model and beyond it remain open. The improvement explains why the known seed-group counterexamples cannot by themselves exceed 5/4. Independent review and scoped novelty pending.
