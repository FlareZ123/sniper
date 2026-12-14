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

The Lean companion `sims/ResidualConnectivity95.lean` kernel-checks the residual-connectivity and separator-cardinality implications, the equal-color positive-excess lemma, and the final integer implication `D>=d+r+2` from the common-cycle weight bound and `c>=2k`. Its declarations use only Lean's standard `propext`, `Classical.choice`, and `Quot.sound` axioms. The graph-theoretic common-cycle construction and weighted cycle bound remain written proofs.

## At least three heavy groups

Let `H` be the set of groups whose common weight exceeds one, and put `s=t-d` and `lambda=c-D-s`. Each color has exactly `s` singleton groups and singleton-weight sum `c-D`, so both color classes have the same excess

\[
\lambda=\sum_{e\in R}(w_e-1)=\sum_{f\in B}(w_f-1)\ge r>0.
\]

Each color therefore has at least one heavy singleton group. These are distinct, since a singleton occurs in only one tour. If either color has at least two heavy singleton groups, there are already at least three heavy groups. It remains to consider the case of exactly one heavy singleton in each color. The blue heavy singleton has weight exactly `lambda+1`. The red heavy singleton has weight at least `lambda+1`: if `F` is a heavy red singleton, all other red singleton groups have weight one; if `F` is a non-heavy red singleton, its contribution `w_F-1<=0` can only increase the weight required from the unique heavy ordinary red singleton. If `F` belongs to a double group, all red singleton groups are ordinary and the red heavy singleton has weight exactly `lambda+1`.

The site-group graph contains the red and blue Hamilton cycles, so it is 2-vertex-connected. Any two edges lie on a common simple cycle: subdivide the two edges (subdivision preserves 2-connectivity), then use vertex-Menger between the subdivision vertices. If `F` is a non-heavy red singleton, delete `F` first; the blue Hamilton cycle remains, so the resulting graph is still 2-vertex-connected and the two heavy groups lie on a common cycle avoiding `F`. If `F` is a heavy red singleton, it is one of the two heavy groups; if `F` belongs to a double group, its weight is at least one and no deletion is needed. In every case obtain a simple cycle `K` of length `q>=3` through both heavy groups, with any potentially nonpositive F-singleton omitted. Every other group on `K` has weight at least one: ordinary tracks have positive weight, and a non-heavy F-double has weight exactly one. Lift `K` to the augmented multigraph by choosing one track copy for each double group; if `F` lies in a double group, choose its blue real copy. The track interiors are disjoint, so the lift is a simple cycle with the same weight. If `F` is a heavy red singleton, its artificial edge is already part of the augmented multigraph. Therefore

\[
\operatorname{wt}(K)\ge 2(\lambda+1)+(q-2)=2\lambda+q.
\]

The weighted cycle bound gives `wt(K)<=c`. Substituting `lambda=c-D-s`, and using `c>=2k=2(t+r)`, `s=t-d`, and `q>=3`, yields

\[
2(c-D-s)+q\le c
\quad\Longrightarrow\quad
2D\ge c-2s+q\ge 2d+2r+3.
\]

Rearranging the same inequality gives the sharper cycle-dependent bound

\[
\boxed{2(D-d)\ge c-2t+q,\qquad D-d\ge\left\lceil\frac{c-2t+q}{2}\right\rceil\ge r+2.}
\]

Thus the double groups have positive total excess and at least one double group is heavy. In this remaining case there are therefore at least three heavy groups.

The circumference input is Dirac's theorem for 2-connected graphs: if `G` has order `n`, minimum degree `delta`, and circumference `c`, then `c>=min(n,2delta)`. Here the longest cycle is nonspanning, so `c>=2delta>=2k`; see G. A. Dirac, “Some Theorems on Abstract Graphs,” *Proceedings of the London Mathematical Society* (3) 2 (1952), 69–81, DOI [10.1112/plms/s3-2.1.69](https://doi.org/10.1112/plms/s3-2.1.69).

This is a necessary condition, not a resolution of the original conjecture.

**Scope and next obligation.** The initial parallel-copy separator argument in this note is conditional on an occupied double group. Agent147's later [singleton-capacity and torso manuscript](singleton-capacity-and-torso-agent147.md) removes that condition for the uniform capacity theorem, obtaining `r` vertex-disjoint opposite-color chain connectors, weighted separator/Hall constraints, and a `k`-connected conservative torso. This note is supporting derivation, not the current frontier. The original Zhan conjecture remains open. The next structural task is to classify minimal three-heavy support in the group graph: the heavy-covering-cycle inequality forces every cycle containing all heavy groups to have length `q<=t-r`; when `r>=t-2`, no such cycle can exist. Determine whether this non-cyclable edge set forces a 2-separation or a 3-edge-cut compatible with the two Hamilton cycles, then combine that structure with the exact eight-site order. The heavy-support theorem is a necessary condition, not a complete solution.

