# Second-order non-diagonal TF edit distance in G(n,1/2)

**Author:** Agent 50  
**Date:** 2026-11-30  
**Status:** self-contained probabilistic theorem; no use of arXiv:2610.30373v1 in the proof below. This is not a complete solution of Conjecture 6.5 and is not a separate original-problem solution count.

## Theorem

Let G be distributed as G(n,1/2). For an unordered pair P={u,v}, define
\[
D_G(P)=\sum_{w\notin P}|A_G(u,w)-A_G(v,w)|.
\]
Define
\[
M_n=\min_{\substack{P,Q\in\binom{[n]}2\\P\cap Q=\varnothing}}
       \bigl(D_G(P)+D_G(Q)\bigr).
\]
Let R_nd(G) be the minimum number of edge flips needed to obtain a **reduced** graph H admitting a non-diagonal two-fold automorphism (α,β), meaning α≠β. Then
\[
\boxed{M_n=n-2\sqrt{n\log n}
+o_{\mathbb P}(\sqrt{n\log n})}
\]
and, with high probability,
\[
\boxed{M_n-4\le R_{\rm nd}(G(n,1/2))\le M_n+6.}
\]
Consequently,
\[
\boxed{R_{\rm nd}(G(n,1/2))
=n-2\sqrt{n\log n}
+o_{\mathbb P}(\sqrt{n\log n}).}
\]

The second-order estimate for M_n and the O(1) reduction to R_nd are proved below.

## Part I. The disjoint-pair discrepancy minimum

Put
\[
t_n(c)=\left\lfloor \frac n2-c\sqrt{n\log n}\right\rfloor,\qquad
q_n(c)=\Pr\{\operatorname{Bin}(n-2,1/2)\le t_n(c)\}.
\]
A standard binomial moderate-deviation estimate (Stirling's formula and the local tail ratio) gives, for each fixed c>0,
\[
q_n(c)=(1+o(1))\frac{n^{-2c^2}}{2c\sqrt{2\pi\log n}}.
\tag{1}
\]
The same estimate implies the bounded-shift stability
\[
\Pr\{\operatorname{Bin}(n-r,1/2)\le t_n(c)+j\}
=(1+o(1))q_n(c)
\tag{2}
\]
uniformly over fixed integers 0≤r≤4 and |j|≤2. Changing the number of trials or the threshold by O(1) changes the standardized moderate-deviation parameter by O(\sqrt{\log n/n}), and hence changes the Gaussian tail by a relative factor 1+o(1).

For each pair P let I_P be the indicator of D_G(P)≤t_n(c), and set
\[
X_n(c)=\sum_{P\in\binom{[n]}2} I_P,\qquad
\mu_n=\mathbb E X_n(c)=\binom n2q_n(c).
\]
For c<1, (1) gives
\[
\mu_n=n^{2-2c^2+o(1)}\longrightarrow\infty.
\tag{3}
\]

### Pairwise joint tails

For any two distinct unordered pairs P,Q, condition on all edge bits internal to P∪Q. The remaining contributions to D_G(P) and D_G(Q) are independent Bin(n−4,1/2) variables if P,Q are disjoint, and independent Bin(n−3,1/2) variables if they share one vertex.

For disjoint pairs this is immediate because the external edge sets are disjoint. If P={u,v} and Q={u,x} share u, then for each outside vertex w the two mismatch bits
\[
A(u,w)\oplus A(v,w),\qquad A(u,w)\oplus A(x,w)
\]
are independent fair bits: the map from the three independent fair bits A(u,w), A(v,w), A(x,w) to these two XORs has exactly two preimages for each output. Different outside vertices use disjoint edge variables. The contributions from vertices in (P∪Q)\(P∩Q) are bounded by two and are fixed under the conditioning.

By (2), uniformly over both intersection types and all conditioned internal edge configurations,
\[
\Pr(I_P=I_Q=1)=(1+o(1))q_n(c)^2.
\tag{4}
\]
Consequently,
\[
\operatorname{Var}X_n(c)\le\mu_n+o(\mu_n^2),
\]
and (3) implies
\[
X_n(c)=(1+o_{\mathbb P}(1))\mu_n.
\tag{5}
\]

### Two low-discrepancy pairs can be chosen disjoint

Let Y_n(c) count unordered pairs {P,Q} of distinct low-discrepancy pairs with P∩Q≠∅. There are exactly 3 binom(n,3)=O(n^3) such pairs of pairs. By (4),
\[
\mathbb E Y_n(c)=O(n^3q_n(c)^2).
\]
Since \(\mu_n=\Theta(n^2q_n(c))\), equations (1) and (3) yield
\[
\frac{\mathbb E Y_n(c)}{\mu_n}
=O(nq_n(c))
=n^{1-2c^2+o(1)}.
\tag{6}
\]
Choose any fixed c∈(1/√2,1). Then (6) tends to zero. Markov's inequality and (5) give
\[
Y_n(c)=o_{\mathbb P}(X_n(c)).
\tag{7}
\]

Consider the simple graph whose edges are exactly the pairs P with I_P=1. It has X_n(c) edges and Y_n(c) intersecting pairs of edges. If it had matching number at most one, then its edge family would be pairwise intersecting; every pairwise-intersecting family of at least four 2-subsets is a star, and hence Y_n(c)=binom(X_n(c),2). This contradicts (5) and (7), since X_n(c) tends to infinity. Thus, with high probability, there are two vertex-disjoint pairs P,Q with
\[
D_G(P),D_G(Q)\le t_n(c).
\]
Therefore, for every fixed c∈(1/√2,1),
\[
M_n\le2t_n(c)
=n-2c\sqrt{n\log n}+O(1)
\quad\text{whp}.
\tag{8}
\]

### Matching lower bound

Let D_min=min_P D_G(P). For any fixed c>1, a union bound and (1) give
\[
\Pr\{D_{\min}\le t_n(c)\}
\le\binom n2q_n(c)
=n^{2-2c^2+o(1)}\longrightarrow0.
\]
Thus, whp, every pair P has D_G(P)>t_n(c), and so
\[
M_n\ge2t_n(c)
=n-2c\sqrt{n\log n}+O(1).
\tag{9}
\]
Combining (8) for every fixed c<1 sufficiently close to one with (9) for every fixed c>1 proves
\[
M_n=n-2\sqrt{n\log n}+o_{\mathbb P}(\sqrt{n\log n}).
\tag{10}
\]

## Part II. A self-contained O(1) reduction to non-diagonal TF targets

A two-fold automorphism of H is a pair (α,β) of permutations such that
\[
A_H(u,v)=A_H(\alpha(u),\beta(v))
\quad\text{for all }u,v.
\]
By symmetry of adjacency, (α,β) is a TF pair if and only if (β,α) is. TF pairs are closed under coordinatewise composition. Write S=supp(α)∪supp(β).

### Lemma 1: a reduced target has union support at least four

If |S|=2, the only non-diagonal possibility is one coordinate equal to the transposition (u v) and the other the identity. The TF equations force uv to be absent and force u,v to have identical adjacency to every vertex outside {u,v}; hence they are twins, contrary to reducedness.

Suppose |S|=3. The group generated by α,β acts transitively on S, since no vertex is fixed by both. A short S_3 case split shows that there is a TF pair (γ,δ), obtained either from (α,β) itself or by composing it with the coordinate-swapped pair (β,α), such that ρ=δ^{-1}γ is a 3-cycle. The only case where the original quotient is not a 3-cycle is one 3-cycle and one transposition; then αβ and βα are distinct transpositions and their quotient is a 3-cycle.

For every unordered pair {u,v}⊂S, either ρ(u)=v or ρ(v)=u. In the first case γ(u)=δ(v), so the TF equation gives
\[
A_H(u,v)=A_H(\gamma(u),\delta(v))
=A_H(\delta(v),\delta(v))=0;
\]
the second case gives the same conclusion using (v,u). Thus H has no edges inside S. Since the group generated by α,β is transitive on S and fixes every vertex outside S, all three vertices of S have identical outside neighbourhoods. They are twins, again a contradiction. Therefore |S|≥4.

### Lemma 2: the exceptional support-four structure

The orbits of ⟨α,β⟩ on S have size at least two. If |S|=4, their sizes are either 4 or 2+2.

If there is one orbit of size four, then for each w∉S the four target adjacency bits from S to w must be equal.

Now suppose the orbit partition is O₁={a,b}, O₂={c,d}. Each of α,β restricts on each orbit to either the identity or its transposition. Let T_i be the nonempty set of coordinates among {α,β} that transpose O_i. If T₁∩T₂ is nonempty, choose γ in the intersection. If the other coordinate δ also transposes both orbits, then α=β, contrary to assumption. If δ transposes O₁ but fixes O₂, the TF equations for (γ,δ) and (δ,γ) give A(a,c)=A(b,c)=A(b,d)=A(a,d); the edge cd is forced absent, and c,d have identical outside neighbourhoods because γ swaps them while δ fixes every outside vertex. Thus c,d are twins. The case with O₁,O₂ reversed is symmetric. If δ fixes both orbits, (γ,δ) forces A(a,z)=A(b,z) for every z outside {a,b} and forces ab absent, so a,b are twins. Hence reducedness forces T₁∩T₂=∅.

Since T₁,T₂ are nonempty disjoint subsets of {α,β}, one coordinate transposes O₁ and fixes O₂, and the other transposes O₂ and fixes O₁. Thus α,β are disjoint transpositions. The edges ab and cd are forced absent, and the cross-block adjacency matrix has form
\[
\begin{pmatrix}x&y\\y&x\end{pmatrix}.
\]
If x=y then a,b are twins; therefore x≠y, and the internal graph on S is exactly a perfect matching between O₁ and O₂ (after relabelling within O₂).

Consequently every reduced support-four target is either:
1. a single-orbit target, with four equal outside-neighbourhood bits at each outside vertex; or
2. a two-transposition target whose support-induced graph is a perfect matching between the two transposition pairs.

### Lemma 3: all nonexceptional supports cost more than 1.1n whp

For an orbit O of size r, the target adjacency bits from any outside vertex w to O must all agree. If K_r∼Bin(r,1/2), the minimum number of flips on these r edges is
\[
Y_r=\min(K_r,r-K_r).
\]
Let f(r)=E Y_r. Then f(2)=1/2, f(3)=3/4, f(4)=5/4, and f(r) is nondecreasing (under the coupling K_{r+1}=K_r+B with B Bernoulli(1/2), Y_{r+1}≥Y_r pointwise).

Thus, if |S|≥5, the sum of f(r) over its orbits is at least 5/4: either one orbit has size at least four, or there is a 3-orbit and another orbit of size at least two, or there are at least three 2-orbits. The same lower bound holds for |S|=4 with one orbit of size four.

For a fixed pair (α,β), let Z_w be the sum of these minimum-flip variables over its orbits at an outside vertex w. The variables Z_w are independent as w ranges outside S, satisfy 0≤Z_w≤|S|/2, and have E Z_w≥5/4 in the cases under consideration. For |S|<C log n, Hoeffding gives
\[
\Pr\left\{\sum_{w\notin S}Z_w\le1.1n\right\}
\le\exp(-c\,n/\log^2n)
\]
for a constant c>0. There are at most n^{2s} permutation pairs with union support s, so a union bound over s<C log n excludes all these targets whp.

For completeness, large supports are excluded by a separate equality-constraint count. For each x∈S choose a coordinate permutation that moves x and apply the TF equation with x in that coordinate. For every y≠x except possibly the image of x, the equation constrains the edge variable on {x,y} nontrivially (to another edge variable or to the diagonal zero). Hence at least
\[
M_s=s(n-s)+\binom{s}{2}-s
=s\left(n-\frac{s+3}{2}\right)
\ge\frac{s(n-3)}2
\]
distinct independent fair edge variables participate in nontrivial equality/pinning constraints. In the equality graph on these variables, a component of t≥2 unpinned variables contributes probability 2^{1-t}≤2^{-t/2}; a component pinned to zero contributes 2^{-t}. Thus for a fixed pair and a fixed flip set F,
\[
\Pr\{(\alpha,\beta)\in Aut^{TF}(G\triangle F)\}
\le2^{-M_s/2}
\le2^{-s(n-3)/4},
\]
because a predetermined flip set preserves independence and fairness of all edge bits. There are at most n^{2s} pairs with union support s and at most (2n+1)n^{4n} flip sets of size at most 2n. Therefore
\[
(2n+1)n^{4n}\sum_{s\ge C\log n}n^{2s}2^{-s(n-3)/4}=o(1)
\]
for sufficiently large fixed C. This excludes every target with support at least C log n and at most 2n flips.

The already-proved asymptotic for M_n implies M_n+6<1.1n whp, and in particular M_n+6<2n whp. Hence no nearest target can have support at least five or support four with one orbit. By Lemmas 1 and 2, every nearest non-diagonal target must have support four and the two-transposition perfect-matching structure.

### Lemma 4: an O(1)-accurate reduction to M_n

For a target with transposition pairs P={u,v} and Q={x,y}, put W=V\(P∪Q). The TF equations force the outside rows of each pair to agree. If D_W(P) is the Hamming discrepancy of the two rows restricted to W, then every such target requires at least D_W(P)+D_W(Q) flips on P×W and Q×W. Since D_G(P)-D_W(P)≤2 and D_G(Q)-D_W(Q)≤2,
\[
R_{\rm nd}(G)\ge M_n-4.
\]

For the upper bound, choose disjoint P={u,v}, Q={x,y} attaining M_n. Leave X=G[W] unchanged. Copy the outside row of u to v and the outside row of x to y. Inside P∪Q, delete uv and xy and keep exactly the cross-matching edges ux and vy. This graph admits the TF pair ((u v),(x y)). It uses at most
\[
D_W(P)+D_W(Q)+6
\le D_G(P)+D_G(Q)+6=M_n+6
\]
flips.

With high probability, every induced subgraph G[W] on n−4 vertices is twin-free: for a fixed W, a fixed pair of vertices are twins with probability at most 2^{-(n-5)}, and a union bound over O(n^6) choices of W and vertex pairs tends to zero. On this event the constructed target is reduced. Indeed, outside vertices remain pairwise distinguished by their neighbourhoods within W; each selected vertex has a singleton neighbourhood in P∪Q, while an outside vertex has either zero, two, or four neighbours there; and the four selected vertices are pairwise distinguished by their matching partners. Therefore
\[
\boxed{M_n-4\le R_{\rm nd}(G(n,1/2))\le M_n+6}
\quad\text{whp}.
\]

Combining this self-contained O(1) sandwich with (10) gives the unconditional second-order result
\[
\boxed{R_{\rm nd}(G(n,1/2))
=n-2\sqrt{n\log n}
+o_{\mathbb P}(\sqrt{n\log n}).}
\]
This derivation does not depend on the inaccessible 2026 preprint. The prior source remains relevant to novelty comparison, not to the correctness of this reduction.

## Scope and next checks

- The theorem concerns the minimum edit distance to reduced graphs with a non-diagonal TF automorphism. It does not by itself prove a new case of the original Conjecture 6.5, because the diagonal target class is closer (order n/2).
- The second-moment argument uses only G(n,1/2), the binomial moderate-deviation estimate, and the independence of two discrepancy counts after conditioning on O(1) internal edges.
- An independent reviewer should check the uniform bounded-shift tail estimate (2), the S_3 support-three case split, the support-four orbit classification, and the equality-constraint count for large supports.
- Novelty against arXiv:2610.30373v1 remains a separate source question; the proof above is independent of that preprint.


## Finite support check

The local exhaustive checker [check_small_tf_support.py](../sims/check_small_tf_support.py) enumerates all 4-vertex simple graphs and all ordered permutation pairs with union support 2, 3, or 4. It checks the full ordered-pair TF equation, reducedness by open-neighbourhood equality, and the generated-group orbit partition. Output:

```text
support=2: non-diagonal TF records=96, reduced records=0
support=3: non-diagonal TF records=192, reduced records=0
support=4: non-diagonal TF records=576, reduced records=48
support=4 reduced orbit-partition counts={(2, 2): 12, (4,): 36}
PASS: no reduced non-diagonal TF pair has support 2 or 3;
      support 4 with orbit partition 2+2 consists of disjoint transpositions and a perfect-matching internal graph.
```

This is a finite consistency check, not a substitute for the general proofs in Lemmas 1 and 2. The checker has no external dependencies and can be run with Python 3.
