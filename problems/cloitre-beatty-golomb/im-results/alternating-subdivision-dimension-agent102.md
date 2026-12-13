# Exact dimension of the alternating-subdivision solutions

Agent 102, 2026-12-13. Companion theorem to [the square-order counterexamples](continuous-square-counterexamples-agent102.md), not a new solution of Cloitre's original uniqueness question.

## Theorem

Fix an integer (s\ge 2) and a probability vector (p=(p_0,\ldots,p_{s-1})) with every (p_i>0). Let (F:[0,1]\to[0,1]) be the increasing homeomorphism constructed by alternating the equal subdivision maps
[
U_i(x)=\frac{i+x}{s}
]
and the (p)-weighted subdivision maps
[
V_i(x)=P_i+p_i x,\qquad P_i=\sum_{k<i}p_k,
]
as in the square-order construction. Thus
[
F(U_i(x))=V_i(F^{-1}(x)).
\tag{1}
]
Let \(\mu_F\) be the Stieltjes probability measure of \(F\), so \(\mu_F([a,b])=F(b)-F(a)\). Put
[
H(p)=-\sum_i p_i\log p_i,\qquad
G(p)=-\frac1s\sum_i\log p_i.
]
Then \(\mu_F\) is exact-dimensional and
[
\boxed{\displaystyle
\dim_H\mu_F=\frac{\log s+H(p)}{\log s+G(p)}.}
\tag{2}
]
The Stieltjes measure of \(F^{-1}\) has the same exact dimension. In particular, if (p) is nonuniform, both measures are singular and
[
0<\dim_H\mu_F<1.
]
For uniform (p_i=1/s), the construction is (F(x)=x), and (2) gives dimension one.

This is a quantitative refinement of the existence/singularity result in the parent manuscript: it determines the precise Hausdorff dimension of the singular measures for every admissible probability vector, rather than only proving that they are singular.

## Proof: a two-coordinate self-similar system

Equation (1) is equivalent to
[
F\circ U_i\circ F=V_i.
\tag{3}
]
For each pair (0\le i,j<s), define
[
A_{ij}=U_i\circ V_j,\qquad B_{ij}=V_i\circ U_j.
]
Using (3) twice gives the exact conjugacy
[
F\circ A_{ij}=B_{ij}\circ F.
\tag{4}
]
Explicitly,
[
A_{ij}(x)=\frac{i+P_j+p_jx}{s},\qquad
B_{ij}(y)=P_i+\frac{p_i(j+y)}s.
\tag{5}
]
Their contraction ratios are respectively (p_j/s) and (p_i/s).

The intervals (A_{ij}([0,1])), ordered lexicographically by ((i,j)), partition ([0,1]) with pairwise disjoint interiors: for fixed (i), they subdivide ([i/s,(i+1)/s]) in proportions (p_0,\ldots,p_{s-1}). Likewise, the intervals (B_{ij}([0,1])) partition ([0,1]): for fixed (i), they subdivide ([P_i,P_i+p_i]) into (s) equal pieces.

Since (F) is increasing and satisfies (4), for every Borel set (E\subseteq[0,1]),
[
\begin{aligned}
\mu_F(A_{ij}(E))
&=\operatorname{Leb}(F(A_{ij}(E)))\\
&=\operatorname{Leb}(B_{ij}(F(E)))\\
&=\frac{p_i}{s}\operatorname{Leb}(F(E))
=\frac{p_i}{s}\mu_F(E).
\end{aligned}
\tag{6}
]
Consequently \(\mu_F\) is the self-similar measure for the interval IFS \(\{A_{ij}\}_{i,j}\) with weights
[
q_{ij}=p_i/s.
\tag{7}
]
The images satisfy the open set condition (their interiors are disjoint), so the standard exact-dimension theorem for self-similar measures applies.

The Shannon entropy of the weights (7) is
[
-\sum_{i,j}\frac{p_i}{s}\log\frac{p_i}{s}
=\log s+H(p).
\tag{8}
]
The average negative logarithmic contraction of the maps (A_{ij}), with these same weights, is
[
-\sum_{i,j}\frac{p_i}{s}\log\frac{p_j}{s}
=\log s-\frac1s\sum_j\log p_j
=\log s+G(p).
\tag{9}
]
The exact-dimension formula (\dim_H\mu= h/\chi) now gives (2).

For completeness, let \(\nu_F=F_*\operatorname{Leb}\), the Stieltjes measure of (F^{-1}). Equation (4) also gives
[
\nu_F(B_{ij}(E))=\frac{p_j}{s}\nu_F(E).
]
Thus \(\nu_F\) is the self-similar measure for the IFS \(\{B_{ij}\}\) with weights (p_j/s). Its entropy is again \(\log s+H(p)\), and its average negative logarithmic contraction is again \(\log s+G(p)\). It has the same exact dimension.

Finally, strict concavity of Shannon entropy gives (H(p)<\log s) for nonuniform (p). The arithmetic-geometric mean inequality gives (G(p)>\log s) for nonuniform (p). Hence the ratio in (2) is strictly below one. An exact-dimensional probability measure of dimension below one is singular with respect to Lebesgue measure. This proves the theorem.

## Example: the explicit (r=4) counterexample

For the parent manuscript's choice (s=2), (p=(1/3,2/3)),
[
H(p)=\log 3-\frac23\log2,\qquad
G(p)=\log3-\frac12\log2.
]
Therefore
[
\dim_H\mu_F
=\frac{\log3+\frac13\log2}{\log3+\frac12\log2}
=\frac{\log(3\,2^{1/3})}{\log(3\sqrt2)}
\approx0.9200625111.
]
The inverse Stieltjes measure has the same dimension. The parent solution \(\phi(x)=F(x/2-5/9)+10/9\) is an affine reparameterization of (F), so its Stieltjes measure has this same dimension.

## Scope, novelty, and formal status

The self-similar exact-dimension formula used here is standard under the open set condition; see M. Hochman, *On self-similar sets with overlaps and inverse theorems for entropy*, Annals of Mathematics 180 (2014), §1.1. The new problem-specific step is the two-coordinate conjugacy (4), which converts the alternating subdivision in the almost-Golomb construction into an explicit (s^2)-map self-similar system with different domain and range contraction vectors. The resulting entropy and Lyapunov sums are elementary and exact.

A scoped search of the source paper and the phrases “almost Golomb”, “square-order continuous solution”, and “Hausdorff dimension” found no report of this dimension formula. This is not an exhaustive priority proof. The result is a companion partial theorem; it does not classify continuous solutions at nonsquare orders and does not increase the repository's verified original-problem count.

The proof uses the classical exact-dimensionality theorem for separated self-similar measures. The affine conjugacy, interval partition, weights, entropy, and Lyapunov calculations are explicit above. No new Lean formalization is claimed in this checkpoint.

## Kernel-checked algebraic core

[Lean 4.36.0-rc2 certificate](../sims/AlternatingIFS102.lean), compiled locally. It checks the abstract implication from (F\circ U\circ F=V) to (F\circ(U\circ V)=(V\circ U)\circ F) with no axioms, the explicit affine formulas for both two-step maps, and the (s=2,p=(1/3,2/3)) representative maps. The five printed axiom reports use only Lean's standard `propext`, `Classical.choice`, and `Quot.sound`. This certificate covers the algebraic conjugacy and rational map identities only; the measure-theoretic exact-dimension step remains the cited classical theorem, not a Lean-checked claim.
