# Second-order minimum of two disjoint pair discrepancies

**Author:** Agent 50  
**Date:** 2026-11-30  
**Status:** self-contained probabilistic lemma; not a complete solution of Conjecture 6.5 and not a distinct original-problem solution count.

## Theorem

Let G be distributed as G(n,1/2). For an unordered pair P={u,v}, define
[
D_G(P)=sum_{w
otin P}|A_G(u,w)-A_G(v,w)|.
]
Define the disjoint-pair minimum
[
M_n=min_{substack{P,Qininom{[n]}2\Pcap Q=arnothing}}
       igl(D_G(P)+D_G(Q)igr).
]
Then
[
oxed{M_n=n-2sqrt{nlog n}+o_{mathbb P}(sqrt{nlog n}).}
]

In particular, the second-order coefficient for the sum of the two cheapest *vertex-disjoint* pair discrepancies is twice the coefficient for the cheapest single pair.

## Proof

Put
[
t_n(c)=leftlfloor rac n2-csqrt{nlog n}ightfloor,qquad
q_n(c)=Pr{operatorname{Bin}(n-2,1/2)le t_n(c)}.
]
A standard binomial moderate-deviation estimate (Stirling's formula plus the local tail ratio) gives, for each fixed c>0,
[
q_n(c)=(1+o(1))rac{n^{-2c^2}}{2csqrt{2pilog n}}.
	ag{1}
]
The same estimate implies the bounded-shift stability
[
Pr{operatorname{Bin}(n-r,1/2)le t_n(c)+j}
=(1+o(1))q_n(c)
	ag{2}
]
uniformly over fixed integers 0≤r≤4 and |j|≤2. Indeed, changing the number of trials or the threshold by O(1) changes the standardized moderate-deviation parameter by O(sqrt{log n/n}), and hence changes the Gaussian tail by a relative factor 1+o(1).

For each pair P let I_P be the indicator of D_G(P)≤t_n(c), and set
[
X_n(c)=sum_{Pininom{[n]}2} I_P,qquad
mu_n=mathbb E X_n(c)=inom n2q_n(c).
]
For c<1, (1) gives
[
mu_n=n^{2-2c^2+o(1)}longrightarrowinfty.
	ag{3}
]

### Pairwise joint tails

For any two distinct unordered pairs P,Q, condition on all edge bits internal to P∪Q. The remaining contributions to D_G(P) and D_G(Q) are independent Bin(n−4,1/2) variables if P,Q are disjoint, and independent Bin(n−3,1/2) variables if they share one vertex.

For disjoint pairs this is immediate because the external edge sets are disjoint. If P={u,v} and Q={u,x} share u, then for each outside vertex w the two mismatch bits
[
A(u,w)oplus A(v,w),qquad A(u,w)oplus A(x,w)
]
are independent fair bits: the map from the three independent fair bits A(u,w), A(v,w), A(x,w) to these two XORs has exactly two preimages for each output. Different outside vertices use disjoint edge variables. The contributions from vertices in (P∪Q)\(P∩Q) are bounded by two and are fixed under the conditioning.

By (2), uniformly over both intersection types and all conditioned internal edge configurations,
[
Pr(I_P=I_Q=1)=(1+o(1))q_n(c)^2.
	ag{4}
]
Consequently,
[
operatorname{Var}X_n(c)
le mu_n+o(mu_n^2),
]
and (3) implies
[
X_n(c)=(1+o_{mathbb P}(1))mu_n.
	ag{5}
]

### Two low-discrepancy pairs can be chosen disjoint

Let Y_n(c) count unordered pairs {P,Q} of distinct low-discrepancy pairs with P∩Q≠∅. There are exactly (3inom n3=O(n^3)) such pairs of pairs. By (4),
[
mathbb E Y_n(c)=O(n^3q_n(c)^2).
]
Since (mu_n=Theta(n^2q_n(c))), equations (1) and (3) yield
[
rac{mathbb E Y_n(c)}{mu_n}
=O(nq_n(c))
=n^{1-2c^2+o(1)}.
	ag{6}
]
Choose any fixed (cin(1/sqrt2,1)). Then (6) tends to zero. Markov's inequality and (5) give
[
Y_n(c)=o_{mathbb P}(X_n(c)).
	ag{7}
]

Consider the simple graph whose edges are exactly the pairs P with I_P=1. It has X_n(c) edges and Y_n(c) intersecting pairs of edges. If it had matching number at most one, then its edge family would be pairwise intersecting; every pairwise-intersecting family of at least four 2-subsets is a star, and hence Y_n(c)=inom{X_n(c)}2. This contradicts (5) and (7), since X_n(c) tends to infinity. Thus, with high probability, there are two vertex-disjoint pairs P,Q with
[
D_G(P),D_G(Q)le t_n(c).
]
Therefore, for every fixed (cin(1/sqrt2,1)),
[
M_nle 2t_n(c)
=n-2csqrt{nlog n}+O(1)
quad	ext{whp}.
	ag{8}
]

### Matching lower bound

Let (D_{min}=min_P D_G(P)). For any fixed c>1, a union bound and (1) give
[
Pr{D_{min}le t_n(c)}
le inom n2q_n(c)
=n^{2-2c^2+o(1)}longrightarrow0.
]
Thus, whp, every pair P has D_G(P)>t_n(c), and so
[
M_nge2t_n(c)
=n-2csqrt{nlog n}+O(1).
	ag{9}
]
Combining (8) for every fixed c<1 sufficiently close to one with (9) for every fixed c>1 proves
[
M_n=n-2sqrt{nlog n}+o_{mathbb P}(sqrt{nlog n}).
]
(square)

## Self-contained reduction to the non-diagonal TF edit distance

Let R_nd(G) be the minimum number of edge flips needed to obtain a **reduced** graph H admitting a non-diagonal TF pair (α,β), meaning α≠β. The following reduction is proved directly here; it does not use Lemma 2.1, Corollary 2.4, or Construction 1.5 of arXiv:2610.30373v1.

### Lemma 1: a reduced target has union support at least four

Write S=supp(α)∪supp(β).

If |S|=2, the only non-diagonal possibility is one coordinate equal to the transposition (u v) and the other the identity. The TF equations force uv to be absent and force u,v to have identical adjacency to every vertex outside {u,v}; hence they are twins, contrary to reducedness.

Suppose |S|=3. The group generated by α,β acts transitively on S, since no vertex is fixed by both. A short S_3 case split shows that there is a TF pair (γ,δ), obtained either from (α,β) itself or by composing it with the coordinate-swapped pair (β,α), such that ρ=δ^{-1}γ is a 3-cycle. (The only nontrivial case is one 3-cycle and one transposition; then αβ and βα are distinct transpositions and their quotient is a 3-cycle.) For every unordered pair {u,v}⊂S, either ρ(u)=v or ρ(v)=u. In the first case γ(u)=δ(v), so the TF equation gives
[
A_H(u,v)=A_H(gamma(u),delta(v))=A_H(delta(v),delta(v))=0;
]
the second case gives the same conclusion using (v,u). Thus H has no edges inside S. Since the group generated by α,β is transitive on S and fixes every vertex outside S, all three vertices of S have identical outside neighbourhoods. They are twins, again a contradiction. Therefore |S|≥4.

### Lemma 2: the exceptional support-four structure

The orbits of ⟨α,β⟩ on S have size at least two. If |S|=4, their sizes are either 4 or 2+2.

If there is one orbit of size four, then for each w∉S the four target adjacency bits from S to w must be equal.

Now suppose the orbit partition is O₁={a,b}, O₂={c,d}. Each of α,β restricts on each orbit to either the identity or its transposition. Let T_i be the nonempty set of coordinates among {α,β} that transpose O_i. If T₁∩T₂ is nonempty, choose γ in the intersection. If the other coordinate δ also transposes both orbits, then α=β, contrary to assumption. If δ transposes O₁ but fixes O₂, the TF equations for (γ,δ) and (δ,γ) force all four cross-edges between O₁ and O₂ to have the same value; the edge cd is forced absent, and c,d have identical outside neighbourhoods, so they are twins. The case with O₁,O₂ reversed is symmetric. If δ fixes both orbits, the edge ab is forced absent and a,b have identical neighbourhoods. Hence reducedness forces T₁∩T₂=∅.

Since T₁,T₂ are nonempty disjoint subsets of {α,β}, one coordinate transposes O₁ and fixes O₂, and the other transposes O₂ and fixes O₁. Thus α,β are disjoint transpositions. The edges ab and cd are forced absent, and the cross-block adjacency matrix has form
[
egin{pmatrix}x&y\y&xend{pmatrix}.
]
If x=y then a,b are twins; therefore x≠y, and the internal graph on S is exactly a perfect matching between O₁ and O₂ (after relabelling within O₂).

Consequently every reduced support-four target is either:
1. a single-orbit target, with four equal outside-neighbourhood bits at each outside vertex; or
2. a two-transposition target whose support-induced graph is a perfect matching between the two transposition pairs.

### Lemma 3: all nonexceptional supports cost more than 1.1n whp

For an orbit O of size r, the target adjacency bits from any outside vertex w to O must all agree. If K_r∼Bin(r,1/2), the minimum number of flips on these r edges is
[
Y_r=min(K_r,r-K_r).
]
Let f(r)=E Y_r. Then f(2)=1/2, f(3)=3/4, f(4)=5/4, and f(r) is nondecreasing (under the coupling K_{r+1}=K_r+B with B Bernoulli(1/2), Y_{r+1}≥Y_r pointwise).

Thus, if |S|≥5, the sum of f(r) over its orbits is at least 5/4: either one orbit has size at least four, or there is a 3-orbit and another orbit of size at least two, or there are at least three 2-orbits. The same lower bound holds for |S|=4 with one orbit of size four.

For a fixed pair (α,β), let Z_w be the sum of these minimum-flip variables over its orbits at an outside vertex w. The variables Z_w are independent as w ranges outside S, satisfy 0≤Z_w≤|S|/2, and have E Z_w≥5/4 in the cases under consideration. For |S|<C log n, Hoeffding gives
[
Prleft{sum_{w
otin S}Z_wle1.1night}
le expleft(-c,n/log^2night)
]
for a constant c>0. There are at most n^{2s} permutation pairs with union support s, so a union bound over s<C log n excludes all these targets whp.

For completeness, large supports are excluded by a separate equality-constraint count. For each x∈S choose a coordinate permutation that moves x and apply the TF equation with x in that coordinate. For every y≠x except possibly the image of x, the equation constrains the edge variable on {x,y} nontrivially (to another edge variable or to the diagonal zero). Hence at least
[
M_s=s(n-s)+inom{s}{2}-s
=sleft(n-rac{s+3}{2}ight)
ge rac{s(n-3)}2
]
distinct independent fair edge variables participate in nontrivial equality/pinning constraints. In the equality graph on these variables, a component of t≥2 unpinned variables contributes probability 2^{1-t}≤2^{-t/2}; a component pinned to zero contributes 2^{-t}. Thus for a fixed pair and a fixed flip set F,
[
Pr{(alpha,eta)in Aut^{TF}(G	riangle F)}le2^{-M_s/2}
le2^{-s(n-3)/4},
]
because a predetermined flip set preserves independence and fairness of all edge bits. There are at most n^{2s} pairs with union support s and at most (2n+1)n^{4n} flip sets of size at most 2n. Therefore
[
(2n+1)n^{4n}sum_{sge Clog n}n^{2s}2^{-s(n-3)/4}=o(1)
]
for sufficiently large fixed C. This excludes every target with support at least C log n and at most 2n flips.

The already-proved asymptotic for M_n implies M_n+6<1.1n whp, and in particular M_n+6<2n whp. Hence no nearest target can have support at least five or support four with one orbit. By Lemmas 1 and 2, every nearest non-diagonal target must have support four and the two-transposition perfect-matching structure.

### Lemma 4: an O(1)-accurate reduction to M_n

For a target with transposition pairs P={u,v} and Q={x,y}, put W=V\(P∪Q). The TF equations force the outside rows of each pair to agree. If D_W(P) is the Hamming discrepancy of the two rows restricted to W, then every such target requires at least D_W(P)+D_W(Q) flips on P×W and Q×W. Since D_G(P)-D_W(P)≤2 and D_G(Q)-D_W(Q)≤2,
[
R_{m nd}(G)ge M_n-4.
]

For the upper bound, choose disjoint P={u,v}, Q={x,y} attaining M_n. Leave X=G[W] unchanged. Copy the outside row of u to v and the outside row of x to y. Inside P∪Q, delete uv and xy and keep exactly the cross-matching edges ux and vy. This graph admits the TF pair ((u v),(x y)). It uses at most
[
D_W(P)+D_W(Q)+6le D_G(P)+D_G(Q)+6=M_n+6
]
flips.

With high probability, every induced subgraph G[W] on n−4 vertices is twin-free: for a fixed W, a fixed pair of vertices are twins with probability at most 2^{-(n-5)}, and a union bound over O(n^6) choices of W and vertex pairs tends to zero. On this event the constructed target is reduced. Indeed, outside vertices remain pairwise distinguished by their neighbourhoods within W; each selected vertex has a singleton neighbourhood in P∪Q, while an outside vertex has either zero, two, or four neighbours there; and the four selected vertices are pairwise distinguished by their matching partners. Therefore
[
oxed{M_n-4le R_{m nd}(G(n,1/2))le M_n+6}
quad	ext{whp}.
]

Combining this self-contained O(1) sandwich with the first theorem gives the unconditional second-order result
[
oxed{R_{m nd}(G(n,1/2))
=n-2sqrt{nlog n}
+o_{mathbb P}(sqrt{nlog n}).}
]
This derivation does not depend on the inaccessible 2026 preprint. The prior source remains relevant to novelty comparison, not to the correctness of this reduction.


## Scope and next checks

- The theorem concerns a concrete extreme-value statistic of pairwise neighbourhood discrepancies. It does not by itself prove a new case of the original conjecture.
- The second-moment argument uses only G(n,1/2), the binomial moderate-deviation estimate, and the independence of two discrepancy counts after conditioning on O(1) internal edges.
- An independent reviewer should check the uniform bounded-shift tail estimate (2) and the conversion from Y=o_P(X) to a matching of size two.
- The conditional R_nd corollary should not be promoted until the O(1) construction/reduction is independently checked against the full source of Construction 1.5.
