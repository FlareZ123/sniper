# Balanced-cut obstruction for arbitrary k on 2k vertices

**Status:** rigorous partial theorem; novelty relative to the source literature has not yet been established.  
**Scope:** simple graphs on exactly \(2k\) vertices.  
**Relation to existing work:** this extends the \(k=4\) balanced-cut codimension argument in balanced-cut-order8-critic.md.

## Theorem

Let \(k\geq2\), let \(G\) be a graph on \(2k\) vertices, and let \(A\sqcup B=V(G)\) with \(|A|=|B|=k\). Let \(H=G[A,B]\) be the bipartite crossing graph. Suppose \(H\) has a perfect matching and has \(c\) connected components. Then, over every field \(\mathbb F\),
\[
\operatorname{codim}_{P_k(K_{2k})} P_k(G)\ \geq\ \binom{c-1}{2}.
\]
In particular, if \(c\geq3\), then \(G\) is not \(k\)-saturated.

If \(G\) is \(k\)-connected, the perfect-matching hypothesis on \(H\) is automatic by Hall's theorem. Consequently, a \(k\)-saturated graph on \(2k\) vertices cannot have a balanced cut whose crossing graph has three or more components.

## Proof

Write the components of \(H\) as \(Q_0,\ldots,Q_{c-1}\), and put \(A_i=A\cap Q_i\), \(B_i=B\cap Q_i\). Since \(H\) has a perfect matching and no crossing edge joins distinct components,
\[
|A_i|=|B_i|\qquad(0\leq i<c).
\]

For \(f=\sum_{S\in\binom{V(G)}k}\alpha_S x_S\in P_k(K_{2k})\), define a \(c\times c\) coefficient matrix
\[
T_{ij}(f)=
\sum_{a\in A_i}\sum_{b\in B_j}
\alpha_{(A\setminus\{a\})\cup\{b\}}.
\]
Thus \(T\) records only the coefficients of squarefree monomials having exactly \(k-1\) vertices in \(A\) and one vertex in \(B\).

We claim that \(T(p_M)\) is symmetric for every perfect matching \(M\) of \(G\). Let \(r\) be the number of edges of \(M\) internal to \(A\). Since \(M\) covers all \(2k\) vertices, it also has exactly \(r\) edges internal to \(B\), and \(k-2r\) crossing edges.

* If \(r=0\), every edge of \(M\) is in \(H\), hence has both endpoints in one component \(Q_i\). A monomial with exactly one \(B\)-vertex is obtained by choosing the \(B\)-endpoint from one crossing edge and the \(A\)-endpoint from every other edge. Its omitted \(A\)-vertex and selected \(B\)-vertex lie in the same \(Q_i\). Hence \(T(p_M)\) is diagonal.

* If \(r\geq2\), every term of \(p_M\) selects one endpoint from each of the \(r\) internal \(B\)-edges, so it contains at least two \(B\)-vertices. The selected coefficient sector is empty and \(T(p_M)=0\).

* If \(r=1\), let \(aa'\) be the unique internal \(A\)-edge and \(bb'\) the unique internal \(B\)-edge. The remaining crossing edges form a matching inside the components \(Q_i\). Since each \(Q_i\) is balanced, the multiset of component labels of \(a,a'\) equals the multiset of component labels of \(b,b'\). In a term with exactly one \(B\)-vertex, all crossing edges contribute their \(A\)-endpoints, the internal \(A\)-edge contributes one \(A\)-endpoint, and the internal \(B\)-edge contributes one \(B\)-endpoint. Up to a global sign, the resulting coefficient matrix is
\[
(e_{\alpha'}-e_\alpha)(e_\beta-e_{\beta'})^{\mathsf T},
\]
where \(\alpha,\alpha'\) are the component labels of \(a,a'\) and \(\beta,\beta'\) those of \(b,b'\). The two multisets of labels agree, so the two difference vectors are equal up to sign (or both zero). This outer product is symmetric.

Therefore every functional
\[
L_{ij}(f)=T_{ij}(f)-T_{ji}(f),
\qquad 1\leq i<j\leq c-1,
\]
annihilates every matching polynomial of \(G\), and hence annihilates \(P_k(G)\).

These \(\binom{c-1}{2}\) functionals are independent on \(P_k(K_{2k})\). For each \(1\leq i<j\leq c-1\), choose \(a_s\in A_s\) and \(b_s\in B_s\) for every component \(s\). In the complete graph, form a perfect matching using:
- the internal \(A\)-edge \(a_0a_i\);
- the internal \(B\)-edge \(b_0b_j\);
- the crossing edge \(a_jb_i\);
- arbitrary bijective \(A_s\)-to-\(B_s\) pairings for all remaining vertices within each component.

The remaining counts in each component are balanced, so this is a perfect matching of \(K_{2k}\). Its within-component crossing edges contribute only diagonal entries to \(T\). The three displayed edges contribute, up to a global sign,
\[
(e_i-e_0)(e_j-e_0)^{\mathsf T}.
\]
Consequently, among the functionals \(L_{pq}\) with \(1\leq p<q\leq c-1\), this matching evaluates to a unit in the \((i,j)\)-coordinate and zero in every other coordinate. The evaluation matrix is diagonal with entries \(\pm1\), so the \(L_{ij}\) are linearly independent over every field, including characteristic two. This proves the codimension bound.

Finally, if \(G\) is \(k\)-connected and \(H\) has no perfect matching, Hall gives a nonempty \(U\subseteq A\) with \(|N_H(U)|<|U|\). The set
\[
S=(A\setminus U)\cup N_H(U)
\]
has size \(k-|U|+|N_H(U)|<k\), and separates \(U\) from the nonempty set \(B\setminus N_H(U)\) in \(G\), a contradiction. Thus \(H\) has a perfect matching. \(\square\)

## Corollary: clique-prisms are never k-saturated for k >= 3

Let \(G_k\) consist of two disjoint \(k\)-cliques \(A,B\), joined by a perfect matching \(a_i b_i\) (\(1\leq i\leq k\)). This graph is \(k\)-connected: after deleting at most \(k-1\) vertices, both cliques remain nonempty and at least one of the \(k\) joining edges survives, so the remaining graph is connected.

Its crossing graph is exactly the \(k\)-edge perfect matching, with \(c=k\) components. The theorem gives
\[
\operatorname{codim} P_k(G_k)\geq\binom{k-1}{2}.
\]
Thus \(G_k\) is \(k\)-connected but not \(k\)-saturated for every \(k\geq3\), over every field. For \(k=5\), this gives the explicit bound
\[
\dim P_5(G_5)\leq
\left(\binom{10}{5}-\binom{10}{4}\right)-6
=36,
\]
whereas \(\dim P_5(K_{10})=42\).

For \(k=3\) and \(k=4\), the obstruction recovers the triangular-prism and 4-prism deficiencies already present in the repository. For larger \(k\), the bound is a rigorous upper bound; sharpness has not been established here.

## Scope and next questions

This theorem is restricted to \(n=2k\). The analogous coefficient functional may receive contributions from matchings using vertices outside a chosen \(2k\)-set, so the proof does not automatically extend to \(n>2k\). The main follow-up is to determine whether a related obstruction survives for larger \(n\), and to compare this general formulation against the exact statements and examples in the original GKS paper before claiming novelty.
