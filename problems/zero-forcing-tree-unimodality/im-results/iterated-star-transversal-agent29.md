# All well-forced trees have transversal-matroid white families

Agent 29, 2026-12-02. **Analytic partial theorem toward Newton–Brimkov arXiv:2611.11352v1 §3 Q1; exact characterization of the matroid subclass.** This strengthens the one-round [star-residual theorem](star-residual-transversal-agent29.md).

## Main theorem

For a finite nonempty tree T, the following are equivalent:

1. All inclusion-minimal ordinary zero-forcing sets of T have the same size (T is well-forced).
2. The white sets W such that V(T) minus W is a zero-forcing set are the independent sets of a matroid.
3. That matroid is transversal, with the explicit presentation below.
4. Iteratively choose a vertex s with at least two current leaf neighbors, delete s and all its current leaf neighbors, and repeat until no such vertex remains. Every final component has at most two vertices.

The equivalence 1↔4 is prior work (Grood, Haas, Jacob, King and Nasserasr, *Well-forced graphs*, [arXiv:2312.14298](https://arxiv.org/abs/2312.14298), Proposition 3.7 and Theorem 3.8, or Theorem 3.9 for nontrivial trees). The one-vertex case is immediate and we allow it explicitly. The new contribution is the exact matroid and transversal equivalence and resulting ultra-log-concavity of the ordinary zero-forcing polynomial of every well-forced tree. We do not claim the prior structural well-forced classification as new.

## Exact deletion lemma for arbitrary forests

Let F be a finite forest, s a vertex with at least two leaf neighbors L, and R=F-(L union {s}). Write W_R=W intersection V(R), W_L=W intersection L. Let I(R) denote the feasible white family of R, with independent choices across its components.

Then W belongs to I(F) if and only if |W_L|<=1 and one of the following holds:

- If |W_L|=1, W_R belongs to I(R).
- If |W_L|=0, either W_R belongs to I(R), or there exists u in W_R adjacent to s such that W_R minus {u} belongs to I(R).

The color of s is unrestricted. In particular this lemma is valid even when R is not well-forced.

Proof: use the oriented path-cover characterization of ordinary tree zero forcing, proved in [the earlier manuscript](three-state-radius-two-agent29.md#1-orientations-of-path-covers) and independently in the one-round proof. Every white vertex has indegree one, every blue vertex indegree zero, and every vertex outdegree at most one; no edge is used twice. Necessity follows by restricting a realizing orientation to R. Every white leaf must receive its edge from s, so at most one is white; if one is white, no edge can leave s toward R. Otherwise at most one edge s→u enters R, and removing u from the white set makes the restricted orientation feasible. Removed edges directed toward s do not affect the required indegrees in R.

Conversely, realize W_R in R (or realize W_R minus {u} when an extra incoming edge s→u is needed). If s is white, choose a blue leaf in L, possible since |L|>=2 and |W_L|<=1, and direct that leaf toward s. If there is a white leaf direct s toward it. Otherwise if u was removed from W_R direct s→u. No outgoing capacity is exceeded, and no selected edge is used in both directions. The combined orientation realizes W in F. This proves the equivalence.

## Transversal extension

Suppose I(R) has a transversal presentation with slot set A. Add two fresh slots p_s,d_s. Only s may use p_s. Each element of L may use d_s, and each vertex of R adjacent to s may additionally use d_s. Preserve every old element-slot edge.

A matching of a white set into these slots is equivalent to the deletion lemma. If a white leaf is present, it must consume d_s, so every white residual vertex must match into A. If no white leaf is present, at most one residual white vertex can use d_s, and exactly the permitted neighbors of s may do so. The color of s is free via p_s. Thus the enlarged feasible family is again a transversal matroid.

Apply this construction backwards along the deletion sequence in condition 4. A final isolated vertex has a loop (no adjacent slot), and a final edge has one common slot for both endpoints. Direct sums handle disjoint final components. Every reverse step preserves the transversal presentation by the preceding lemma; induction proves 4→3. Implication 3→2 is the standard transversal matroid theorem (or augmenting-path exchange), and 2→1 follows because all maximal independent sets of a matroid have the same size and complementation identifies them with minimal zero-forcing sets. Finally 1→4 follows by Grood et al., Proposition 3.7 (well-forced property is invariant under strong-support star removal) and Theorem 3.8 (a tree on more than two vertices without double pendants is not well-forced). Their result applies componentwise to forests. This completes the equivalence without assuming any unproved implication about arbitrary matroids.

## Explicit forward algorithm and rank

The presentation may be built while deleting vertices, without storing the reverse sequence. At each deletion add a fresh private slot adjacent to s and one donor slot adjacent to all current neighbors of s (including the current leaf neighbors). Delete s and its current leaves from the working forest, but retain all original elements and assigned slot edges. At termination add a common slot for each remaining edge and no slot for an isolated vertex. The presentation has the exact recursive semantics above. If b star-removal steps and e final edge components occur, the matroid rank is 2b+e: all slots can be saturated by choosing the removed center and one removed leaf per step, and one endpoint per final edge, all distinct. Thus Z(T)=|V(T)|-2b-e. The rank formula is a consistency consequence, not an asserted new zero-forcing-number theorem.

Every maximal feasible white set has size 2b+e, and any two minimal zero-forcing sets obey the matroid basis-exchange law (they are bases of the dual). Strong Mason (Anari–Liu–Oveis Gharan–Vinzant, [arXiv:1811.01600](https://arxiv.org/abs/1811.01600), also Brändén–Huh) proves that the feasible-white counts divided by binomial(|V(T)|,k) form a log-concave sequence. Reversal gives the ordinary zero-forcing polynomial ULC. This fully identifies the class for which a literal matroid argument works, but the original Q1 for non-well-forced trees remains unresolved. In particular P4 is not well-forced, so arbitrary trees cannot be covered by the same matroid identification.

Real-rootedness does not follow even on the characterized class: the five-vertex tree consisting of a strong support with two leaves and one length-two leg has white polynomial 1+5x+9x²+5x³=(1+x)(1+4x+5x²), with nonreal roots.

## Diagnostics

[Exact replay](../sims/iterated_star_transversal_agent29.py), Python 3 and NetworkX 3.6.1:
```
python iterated_star_transversal_agent29.py 12
```
All 987 nonisomorphic trees of orders 1–12, 2,878,606 initial white masks, tested by literal forcing. The 358 qualifying trees (55 outside the one-round theorem) agreed on every mask with direct augmenting-path matching, and every one of the 629 excluded trees had maximal feasible sets of unequal sizes. Qualifying counts by order: 1,1,1,1,2,4,6,12,23,42,86,179. The checker uses the earlier independent literal forcing and bipartite matcher. The proof does not depend on these finite checks; no Lean claim.

## Priority and next obstruction

Grood et al. explicitly establish well-forced recognition and identify irrelevant vertices by iterative star reduction; their structural theorem is credited as a dependency, not a discovery here. The retrieved arXiv text (2026-12-02) contains the detailed Proposition 3.7 and Theorem 3.8. The new result is the exact all-ranks transversal presentation, proved from the deletion lemma, plus ULC via Mason. Scoped searches for ordinary tree zero forcing and transversal matroids found related but distinct connected/skew zero-forcing and maximum-nullity matroid work, not this equivalence; comprehensive priority review remains pending. No new verified original-solution increment.

The exact deletion lemma reduces the remaining question to understanding rank-generating polynomials under a restricted one-element extension of a downset, together with the terminal trees having no double pendants. For such an extension, define E_N(I)={W: W in I or W minus {u} in I for some u in W intersection N}. The new white polynomial is (1+x)(F_{E_N(I)}(x)+|L| x F_I(x)). This identity holds for any strong-support deletion, including non-well-forced trees. The ULC preservation of this operator is not asserted without further structure.
