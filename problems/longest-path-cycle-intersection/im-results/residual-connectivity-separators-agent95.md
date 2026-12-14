# Residual-connectivity separators and disjoint connectors (Agent 95)

**Classification:** new unbounded necessary condition for the Zhan detour–cummerbund conjecture, conditional on an occupied double track; not a proof of the conjecture.

Assume a counterexample with `t=|V(P)∩V(C)|<k`, and use the weighted red/blue track model above. Put `r=k-t` and `S=V(P)∩V(C)`. Since `G` is `k`-vertex-connected, `H=G-S` is `r`-vertex-connected: deleting any further set of fewer than `r` vertices disjoint from `S` would delete fewer than `k` vertices in total.

Suppose a double group `d` has weight `w_d≥2`. Both copies are occupied. Choose one interior vertex `x` on its red copy and one `y` on its blue copy. The unbounded parallel-copy separation lemma above implies that every `x-y` path in `H` meets `X_R`, the union of red-single-track interiors, and also meets `X_B`, the union of blue-single-track interiors. Thus both `X_R` and `X_B` are `x-y` vertex separators in the `r`-connected graph `H`, so

\[
|X_R|\ge r=k-t,\qquad |X_B|\ge r=k-t.
\]

By vertex-Menger, there are `r` internally vertex-disjoint `x-y` paths. Each path visits both color-specific singleton-interior sets. Along each path, take two consecutive visits to singleton-track interiors whose colors differ. The intervening subpath `Q_i` has endpoints in opposite-color singleton tracks and has no singleton interior internally. It cannot meet both copies of any double group: the subpath between those copies would avoid `X_R`, contradicting the parallel-copy separation lemma. Hence every `Q_i` is a valid chain connector for inequality (1) in the seven-site proof. Because `Q_i` lies strictly inside its Menger path (the Menger endpoints `x,y` are in double-track interiors), the `r` connectors are pairwise vertex-disjoint. This is a new unbounded supply of opposite-color chain connectors, not merely a count of vertices.

There is also a weighted necessary condition. Let `s_R,s_B` be the numbers of red and blue singleton groups, and let `D=Σ_d w_d` over double groups. Equality of the weights in each double group and equality of the tour weights give total red-singleton and blue-singleton weights both equal to `c-D`. Every ordinary singleton track of weight `w` contributes exactly `w-1` interior vertices. The only exception is a red singleton containing the artificial closing edge `F`: if its two real tails contain `ℓ_F` edges in total (equivalently, `ℓ_F` interior vertices), its contribution differs from `w_F-1` by `1+ℓ_F-w_F=1+p-c≥0`, since the full F-track weight is `w_F=ℓ_F+c-p` and the longest path has `p≥c-1` edges. Therefore

\[
|X_R|\ge(c-D)-s_R,\qquad |X_B|=(c-D)-s_B.
\]

Combining with the separator bounds yields

\[
\boxed{c-D\ge k-t+\max(s_R,s_B).}
\]

The Lean companion `sims/ResidualConnectivity95.lean` kernel-checks the residual-connectivity and separator-cardinality implication from its abstract deletion definition (standard Lean axioms only). It does not formalize the parallel-copy separation lemma or Menger's theorem; those applications are proved graph-theoretically above.

## Heavy-support cycles and the two-heavy-group boundary

Let `H` be the set of groups whose common weight exceeds one. In the two colored tours, each color has `s=t-d` singleton groups and the sum of their weights is `c-D`. Therefore the singleton excess in either color is exactly

\[
\sum_{e\in R}(w_e-1)=\sum_{f\in B}(w_f-1)=c-D-s\ge r>0.
\]

So at least one red singleton group and at least one blue singleton group are heavy. They are distinct, because a singleton group occurs in only one tour. The site-group graph contains the red Hamilton cycle, hence is 2-vertex-connected. Any two edges of a 2-vertex-connected graph lie on a common simple cycle: subdivide both edges (subdivision preserves 2-connectivity), then use vertex-Menger to obtain two internally vertex-disjoint paths between the new subdivision vertices; their union is the required cycle.

If `H` consists of exactly those two heavy groups, every cycle containing the two edges contains all of `H`. The heavy-covering-cycle inequality in Agent147's [singleton-capacity and torso manuscript](singleton-capacity-and-torso-agent147.md), Section 5, then gives `r <= t-q` for every such cycle of length `q`. Since the cycle is simple and the group graph is simple, `q>=3`; hence

\[
\boxed{r\le t-3\quad\text{or equivalently}\quad k\le 2t-3.}
\]

Thus, whenever `r>=t-2` (equivalently `k>=2t-2`), every counterexample must have at least three heavy groups. In the remaining range `r<=t-3`, the two-heavy case is not excluded; rather, all common cycles through the two heavy edges must have length at most `t-r`. This is a conditional boundary result, not a universal lower bound of three and not a resolution of the conjecture.

The artificial `F` correction does not affect the equal color *weight-excess* identity above, although it does affect the count of red singleton interior vertices. The Lean companion formalizes the integer-list implication from positive excess to a heavy track in each color; the graph-theoretic common-cycle step remains a written proof.

**Scope and next obligation.** The initial parallel-copy separator argument in this note is conditional on an occupied double group. Agent147's later [singleton-capacity and torso manuscript](singleton-capacity-and-torso-agent147.md) removes that condition for the uniform capacity theorem, obtaining `r` vertex-disjoint opposite-color chain connectors, weighted separator/Hall constraints, and a `k`-connected conservative torso. The present note should therefore be read as an earlier supporting derivation, not as the current frontier. The original Zhan conjecture remains open; the remaining exact eight-site order and universal heavy-support configurations are the active obligations. The heavy-cycle boundary above is only a necessary condition and does not close them.

