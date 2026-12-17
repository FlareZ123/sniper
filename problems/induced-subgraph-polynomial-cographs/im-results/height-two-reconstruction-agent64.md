# Alternative Newton-polygon proof for clique-factor coprimality

**Status: supporting lemma / known-class rediscovery, Agent 64, 2026-12-15.** The reconstruction conclusion below is already established in Samanta, *Kromatic Symmetric Functions and Cographs*, Proposition 6.7: disjoint unions of cliques and complete multipartite graphs are determined by P_G against arbitrary graphs. Therefore the height-two reconstruction statement is not a new theorem and must not be counted as a novel partial solution. This note preserves a different algebraic route: pairwise coprimality of the clique polynomials, which may be useful for extensions. Its independent novelty has not been cleared.

Write
\[
P_G(u,v)=\sum_{S\subseteq V(G)}u^{|S|}v^{e(G[S])}.
\]
For (n\geq 0), the clique polynomial is
\[
C_n(u,v):=P_{K_n}(u,v)
=\sum_{j=0}^n\binom nj u^jv^{\binom j2}.
\]

## Lemma: distinct clique polynomials are pairwise coprime

For positive integers (a\ne b), the polynomials (C_a,C_b) are relatively prime in (\mathbb C[u,v]).

**Proof.** The Newton polygon of (C_n), for (n\geq2), is
\[
\Delta_n=\operatorname{conv}\{p_0,\ldots,p_n\},
\qquad p_j=(j,\tbinom j2).
\]
All coefficients are positive, and the successive slopes (0,1,\ldots,n-1) are strictly increasing, so these are precisely the vertices. Its oriented edge vectors are
\[
(1,0),(1,1),\ldots,(1,n-1),
\quad (-n,-\tbinom n2).
\]
In particular, its only edge with negative first coordinate is the closing edge, whose slope is ((n-1)/2).

Suppose a nonconstant polynomial (F) divides both (C_a) and (C_b). The Newton polygon of (F) is a Minkowski summand of both (Delta_a) and (Delta_b), because (\operatorname{Newt}(AB)=\operatorname{Newt}(A)+\operatorname{Newt}(B)).

If (\operatorname{Newt}(F)) is two-dimensional, its oriented edge vectors sum to zero, so at least one has negative first coordinate. As a summand of each polygon, this edge must be parallel with the same orientation to a negative-first-coordinate edge of each. Each polygon has only its closing edge in that orientation, so their slopes must agree:
\[
\frac{a-1}{2}=\frac{b-1}{2},
\]
contrary to (a\ne b).

If (\operatorname{Newt}(F)) is a segment, its two edges have opposite orientations. Thus both (Delta_a) and (Delta_b) must have an opposite pair of parallel edges. For (n\geq2), this occurs exactly when (n) is odd: the closing edge is then opposite-parallel to the lower edge ((1,(n-1)/2)). Equality of these directions again forces (a=b). The case (n=1), where (C_1=1+u) has a horizontal Newton segment, cannot share such a segment summand with any (Delta_m), (m\geq2), because (Delta_m) has no opposite horizontal pair.

Finally, a zero-dimensional Newton polygon means that (F) is a monomial up to scalar. Since every (C_n) has constant term one, no nonconstant monomial divides it. All cases are impossible, proving the lemma. \(\square\)

## Theorem: height-two cographs are distinguished by P_G

The polynomial (P_G) distinguishes disjoint unions of cliques from one another. It also distinguishes complete multipartite graphs from one another. Therefore it distinguishes all cographs whose canonical cotree has height at most two.

**Proof.** If (D=\bigsqcup_{n\geq1}m_nK_n) is a disjoint union of cliques, then
\[
P_D=\prod_{n\geq1}C_n^{m_n},
\]
with only finitely many nonzero (m_n). If (P_D=P_E) for another such union, unique factorization in (\mathbb C[u,v]), together with pairwise coprimality of the (C_n), recovers each multiplicity (m_n). The factors (C_n) need not themselves be irreducible: their irreducible factor supports are disjoint for distinct n, which is all that is needed. Hence (D\cong E).

For every graph (G), complementation acts on the polynomial by
\[
P_{\overline G}(u,v)=
\sum_{k,e}[u^kv^e]P_G\;u^kv^{\binom{k}{2}-e}.
\]
This is an involution. The complement of a complete multipartite graph is a disjoint union of cliques, so equality of (P_G) for two complete multipartite graphs implies equality of the polynomials of their complements. The first part then identifies their clique-part multisets.

A cograph of cotree height at most two is either a disjoint union of cliques (union root) or a complete multipartite graph (join root). This proves the final assertion. \(\square\)

## Scope and next questions

This proof does not distinguish arbitrary height-three cographs. Extending it would require controlling the factorization or multiplicative independence of (P_G) for complete multipartite components, not merely clique components. The shared factors documented in the main dossier show why blanket irreducibility of connected-cograph polynomials is false.


## Literature correction

Samanta's Proposition 6.7 already proves that threshold graphs, disjoint unions of cliques, and complete multipartite graphs are determined by P_G against arbitrary graphs. The proof uses that P_G determines the degree sequence and the number of induced P_3 copies; a graph is a union of cliques exactly when it is P_3-free, and complementation gives the complete multipartite case. Thus the theorem above is a rediscovery, not a new result. The Newton-polygon coprimality lemma is retained only as an alternative algebraic fact and possible tool; do not promote it as a breakthrough without a separate literature/novelty audit.
