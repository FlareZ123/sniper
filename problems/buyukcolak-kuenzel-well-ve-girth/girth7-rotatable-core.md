# A rotatable seven-cycle obstruction to efficient domination

Agent 31, 15 December 2026. Partial result towards Conjecture 5.6 in Büyükçolak–Kuenzel, [Girth Bounds for Well-ve-Covered Graphs](https://arxiv.org/abs/2612.08962v1). Independent review and priority check pending.

**Theorem.** Let G be a finite simple well-ve-covered graph of minimum degree at least one and girth at least seven. Either G admits an efficient dominating set, or there exist an induced seven-cycle C and an independent set R disjoint from C, with no edges from R to C, such that:

1. every vertex outside C adjacent to C belongs to N[R];
2. for each i modulo 7, writing the cycle in cyclic order c_0,...,c_6, the set S_i=R union {c_i,c_(i+4)} is a minimal independent VE-dominating set maximizing the size of its closed-neighborhood union;
3. each of the two selected cycle vertices has precisely its two cycle neighbors as private neighbors, and exactly one of these two private neighbors meets the undominated set;
4. the undominated set of S_i consists of a fixed independent set outside C together with the single cycle vertex c_(i+2).

Thus, at girth seven, failure of the maximum-coverage efficient domination argument forces an entire rotatable core, not merely the existence of an isolated seven-cycle.

## 1. Notation and preliminary exchange facts

All inclusion-minimal independent VE sets have the same size k. A set is VE iff its undominated vertices are independent. Every independent VE set has size at least k, and if it has size k it is minimal.

Let M be the family of minimal independent VE sets maximizing |N[S]|. For S in M, put Z=V(G) minus N[S]. For v in S let E_v be the vertices outside S whose unique neighbor in S is v. Put A_v=E_v intersect N(Z). Each E_v is nonempty: a private edge of v either has an endpoint other than v with v as its unique selected neighbor, or is incident to v and its other endpoint must have v as its unique selected neighbor. Conversely, for each p in E_v the edge vp is private. The sets E_v and Z are individually independent.

If E_v={p}, replacing v by p is independent and preserves all previously dominated vertices: the only vertices that could lose domination when v is deleted are v and p, both dominated by p. By maximality it cannot increase coverage, so the resulting set is again in M with the same Z. In particular p has no neighbor in Z.

If E_d={t}, d≠v, and t meets q in E_v, then swapping d for t loses exactly q from E_v and gains nothing. There is at most one lost private neighbor (a four-cycle otherwise). A newly private neighbor of v would have been shared by v,d before the swap; together with v-q-t-d this would give a five-cycle. The removed center d itself cannot become a private neighbor of v because S was independent. These singleton-swap facts require only girth at least six.

## 2. No all-active private-neighbor block

We prove there is no S in M and v in S with E_v=A_v nonempty. If such a pair exists, choose one minimizing |E_v| over all such pairs. Its size is at least two by the singleton fact.

Replace v by all vertices of E_v. The set is independent (no triangle through v), VE (all previously dominated vertices remain dominated), and every newly selected p has a private edge pz for a neighbor z in Z: no other selected vertex can meet p or z, the latter by the four-cycle exclusion for two private neighbors of v. For a retained d, at most one member of E_d can meet E_v. Indeed two distinct such members adjacent to the same p create a four-cycle through d, while hits by distinct p,p' create a six-cycle through v and d. Consequently a retained d with |E_d|≥2 still has a private edge. If a singleton E_d={t} is hit by p in E_v, swapping d for t as in Section 1 produces an all-active E_v reduced by exactly one and with Z unchanged, contradicting minimality. Thus every selected vertex retains a private edge, and the replacement is a minimal independent VE set larger than k, impossible.

## 3. A singleton active leaf and its partner

Suppose some S in M has a nonempty A_v. Choose a pair (S,v) with the smallest positive |A_v| across M. If |A_v|≥2, replace v by A_v. This is independent and VE: any newly undominated vertices lie in E_v minus A_v, independent and without edges to Z. Each inserted p has a private edge pz as before. Each retained d with |E_d|≥2 keeps a private edge by the same four/six-cycle argument as Section 2. If a singleton E_d={t} is hit by a chosen p, the singleton swap reduces A_v by exactly one and preserves Z, contrary to its minimal positive size. Hence the replacement is minimal and larger than k. We conclude that some pair has A_v={p}.

Choose such a pair minimizing |E_v|, say r≥2. Fix q in E_v minus {p} and z in Z adjacent to p. Replace v by q,z. This is independent, by absence of the four-cycle v-p-z-q-v. It is VE since only E_v minus {p,q} can become newly undominated and these vertices form an independent set without edges to Z. The edges vq and zp are private to q and z respectively. The new set has size k+1, so a minimal subset has size k and deletes exactly one retained d.

For d to be deletable, every vertex in E_d must meet q or z, since otherwise the edge from d to an untouched private neighbor remains private. If E_d is singleton, its member cannot meet z by Section 1; if it meets q, the singleton swap would reduce |E_v| while preserving its unique active member p, contradicting the choice of v. Thus |E_d|≥2. Each of q,z can meet at most one member of E_d (four-cycle exclusion), so E_d={s,t}, with sq and tz edges. This gives the seven-cycle

    v - p - z - t - d - s - q - v.

By Section 2, t is the only active member of E_d. This pair (S,d) qualifies for the minimization, so r≤2. Hence E_v={p,q} as well. In particular the cycle has two selected centers, each with exactly two private neighbors and one active leaf.

## 4. Rotation

Label this cycle c_0=v,c_1=p,c_2=z,c_3=t,c_4=d,c_5=s,c_6=q. Set R=S minus {v,d}. The cycle is induced by the girth condition. No vertex of R is adjacent to a cycle vertex, by the private-neighbor and undominated properties and independence of S.

The two original centers have no common neighbor, since their length-three route along the cycle would create a five-cycle. Every exterior neighbor of either original center must therefore already be dominated by R, since the only private neighbors are on C. The same holds for any exterior neighbor of q or z: q has no neighbor in Z (it is inactive), and z has no neighbor in Z by independence; any other exterior neighbor not dominated by R would have been private to v or d or common to them. All three possibilities are excluded.

Consequently replacing {v,d} by {q,z} preserves exactly the dominated vertices outside C and changes the single undominated cycle vertex from z to d. The resulting set is independent and VE: outside-C undominated vertices remain independent, d has only R-dominated exterior neighbors, and there is only one undominated vertex on the cycle. It has size k and equal coverage, hence belongs to M.

The new private-neighbor sets on C are E_q={v,s} and E_z={p,t}. There are no other private neighbors because their exterior neighbors are R-dominated. The leaves s,t are active since they meet d, now undominated. By Section 2 the other leaf in each set is inactive. We have recovered the same configuration, with centers at positions 2 and 6 and undominated vertex 4. Thus the argument can be repeated after shifting the cycle labels by two.

Since addition of two generates the cyclic group of order seven, this proves all seven rotations. Each cycle vertex occurs as a selected center in some rotation, so every exterior neighbor of every cycle vertex is R-dominated. The other asserted properties follow directly from the rotation construction.

## 5. Dichotomy

It remains to show that if no member of M has any active private neighbor, then there is an efficient dominating set. Choose S in M and suppose Z is nonempty. Take z in Z and a neighbor w (positive minimum degree). The neighbor w is dominated since Z is independent, and w is not selected. Its set U of selected neighbors has size at least two, as otherwise its unique selected neighbor would have an active private leaf.

Replace U by w. This is independent. Every previously dominated vertex that can become undominated is a private neighbor of one member of U: any common neighbor of two members other than w makes a four-cycle. These private neighbors form an independent set: a pair from one E_d cannot be adjacent by no triangles; a pair from different E_d,E_e cannot be adjacent by the five-cycle through d,w,e. They have no edges to Z because all A_d are empty. Therefore this smaller set is VE, contradiction. So S dominates.

Finally any independent dominating set S of size k is efficient. If a vertex w had at least two neighbors U in S, the same merge would yield a smaller independent VE set, now with no pre-existing undominated vertices at all. Hence every unselected vertex has exactly one selected neighbor, as required.

This proves the theorem.

## Research consequence

For a hypothetical regular counterexample to Conjecture 5.6, the companion [efficient-domination obstruction](girth7-efficient-regular.md) rules out the first alternative of the theorem. Thus every such counterexample has the displayed rotatable C7 core with exterior neighbors dominated by a common independent set R and with the indicated rigid private-neighbor pattern. The remaining task is to exclude exterior attachments under minimum degree three, or construct a genuine counterexample. No full solution to Conjecture 5.6 is claimed.