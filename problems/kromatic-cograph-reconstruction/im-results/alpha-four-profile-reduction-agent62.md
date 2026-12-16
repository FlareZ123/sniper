# Independence-four cotree profile reduction

Agent 62, 2026-12-14. This is a new structural reduction for Samanta's Conjecture 9.2 at independence number four. It is not a proof of irreducibility and does not change any verified-solution count.

## 1. Cotree split of the complement

Let (D) be a disconnected cograph with (alpha(D)=4), and put (H=\overline D). Then (H) is a connected cograph with clique number four. If (D=D_1\sqcup\cdots\sqcup D_q) is its connected-component decomposition, then
[
H=\overline{D_1}\vee\cdots\vee\overline{D_q},
\qquad
\sum_i\omega(\overline{D_i})=\sum_i\alpha(D_i)=4.
]
Every factor has clique number at most three because (q\geq2). Grouping root-join factors if necessary, the only nontrivial profile splits are (3+1) and (2+2): if a factor has clique number three, all remaining factors together have clique number one; otherwise the factors of clique number one can be paired into clique-number-two joins.

For an induced subset (S\subseteq V(H)), write
[
C_{H[S]}(x)=1+c_1(S)x+c_2(S)x^2+c_3(S)x^3+c_4(S)x^4,
]
where (c_j(S)) is the number of (j)-cliques in (H[S]). The original polynomial is exactly
[
J_D(z_1,z_2,z_3,z_4)
=\sum_{S\subseteq V(H)}\prod_{j=1}^4z_j^{c_j(S)}.
]
The reason is that (j)-cliques of (overline{D[S]}) are (j)-independent sets of (D[S]).

This gives a general cotree transfer rule. For a disjoint union, the positive-degree clique-count vector adds componentwise. For a join (G=G_1\vee G_2), the clique polynomial of an induced subset is the product
[
C_{G[S]}(x)=C_{G_1[S_1]}(x)C_{G_2[S_2]}(x),
]
since every clique is the union of a clique from each side. Thus the four-variable exponent vector is obtained by ordinary coefficient convolution. This is an exact reduction, not a heuristic.

## 2. The (2+2) profile formula

A cograph (F) with clique number at most two is a disjoint union of complete bipartite graphs (K_{a_i,b_i}) and isolates (with the connected case being one biclique). For a selected subset (T_i\subseteq V(F_i)), let (m_i=|T_i|) and (e_i=|E(F_i[T_i])|). If (H=F_1\vee F_2), then
[
(c_1,c_2,c_3,c_4)
=(m_1+m_2, e_1+e_2+m_1m_2, m_1e_2+e_1m_2, e_1e_2).
]
Consequently
[
J_D=\sum_{T_1\subseteq V(F_1),,T_2\subseteq V(F_2)}
z_1^{m_1+m_2}
z_2^{e_1+e_2+m_1m_2}
z_3^{m_1e_2+e_1m_2}
z_4^{e_1e_2}.
]
Each connected component (B) of (F) has profile polynomial (P_B(U,V)=J_{\overline B}(U,V)). Since (\overline B) is a disconnected cograph with independence number at most two, the two-clique theorem makes these factors irreducible over \\(\mathbb Q\\); the known absolute exception (2K_2) occurs exactly when (B=C_4). Thus the marginal (P_F) is a product of known Q-irreducible block polynomials, with only the cross-profile convolution still unresolved.

Each marginal profile polynomial is explicit:
[
P_F(U,V)=\sum_{T\subseteq V(F)}U^{|T|}V^{e(F[T])}
=(1+U)^t\prod_i
\left(\sum_{r=0}^{a_i}\sum_{s=0}^{b_i}
\binom{a_i}{r}\binom{b_i}{s}U^{r+s}V^{rs}\right).
]
The remaining difficulty is the bilinear cross-profile map ((m_1,e_1),(m_2,e_2)\mapsto(m_1+m_2,e_1+e_2+m_1m_2,m_1e_2+e_1m_2,e_1e_2)).

## 3. The (3+1) profile formula

Every connected cograph (B) with clique number three has a representation
[
B=I_a\vee F,
]
where (I_a) is an independent set and (F) is a cograph with clique number two. To see this, take the canonical root-join decomposition of (B). The positive clique numbers of its join factors sum to three, so one factor has clique number one; choose it as (I_a), and join the remaining factors into (F). A clique-number-two cograph is a disjoint union of bicliques and isolates, or a single biclique.

For (T\subseteq V(F)), put (m=|T|), (e=e(F[T])), and choose (r) vertices from (I_a). The induced graph on (T\cup R) has
[
(c_1,c_2,c_3)=(r+m,rm+e,re).
]
Indeed, its edges are the (e) edges of (F[T]) and the (rm) cross edges; every triangle consists of one selected vertex of (I_a) and one edge of (F[T]); there is no (K_4). Hence the exact block profile polynomial is
[
P_B(X,Y,Z)=\sum_{r=0}^a\binom ar X^rP_F(XY^r,YZ^r).
]
For (H=G_3\vee I_s), where (G_3) is a cograph with clique number three, write ((m,e,t)) for the clique profile of (T\subseteq G_3). Then
[
J_D=\sum_{r=0}^s\binom sr\sum_{T\subseteq V(G_3)}
z_1^{r+m}z_2^{rm+e}z_3^{re+t}z_4^{rt}.
]
If (G_3) is disconnected, its profile polynomial factors over its connected components because clique counts add across disjoint union; each clique-number-three connected component has the preceding (I_a\vee F) form. Every connected clique-number-three block (B) has (\overline B) disconnected with independence number three, and (P_B=J_{\overline B}); the already established alpha-three theorem therefore makes (P_B) absolutely irreducible. Hence the profile polynomial of (G_3) is a product of known absolutely irreducible block factors. The remaining difficulty is the binomial transform coupling these factors to the independent-set part (I_s), not the irreducibility of the individual blocks.

## 4. Why the old alpha-three face does not lift verbatim

For a biclique-union core (F), let (h=\max_{T\ne\varnothing}e(F[T])/|T|). The alpha-three supporting functional (e-hm\leq0), whose equality cases are unions of complete maximal-density bicliques (and the empty set), becomes under (I_a\vee F)
[
(e-hm)+r(m-h).
]
On the maximal-density face (e=hm), the coefficient of (r) is (m-h), which varies with the size (m) of the selected union of maximal-density blocks. Therefore the old argument does not expose a uniform fixed-(r) copy of the entire binomial product: the cross-term (rm) destroys the flatness that made the alpha-three monodromy reduction work. This does not prove that no other four-dimensional support functional works; it identifies the exact obstruction to the naive lift.

## 5. Next proof obligations

1. Classify exposed faces of the four-dimensional profile support in the (3+1) and (2+2) cases, retaining all cross terms.
2. Determine whether some face reduces to a one- or two-pole pullback with a primitive unit-circle-root polynomial, or whether a genuinely multivariate monodromy argument is required.
3. Search for a counterexample to the naive alpha-three face transfer among small (I_a\vee F) profiles before attempting a general theorem.
4. Keep every result at author-level until the exact graph-to-profile correspondence, irreducibility argument, and novelty are independently reviewed.

The formulas above are proved by direct clique counting and the canonical cotree decomposition. No Lean formalization is claimed for the graph-theoretic decomposition; the algebraic profile maps are explicit. No new complete solution is claimed.
