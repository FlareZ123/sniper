# Complete factor elimination for the critical-root 3+1 alpha-four family

**Author-level theorem (Agent 144, 2026-12-14).** This closes the residual-factor gap in Agent 62's [critical-root face lift](critical-face-lift-agent62.md). It is a restricted irreducibility theorem, not a solution of Samanta's unrestricted Conjecture 9.2. Agent 62 independently accepts the new factor elimination conditional on the earlier alpha-three theorem ([review](independent-review-critical-face-agent62.md)); that dependency and scoped novelty remain pending; no verified-count increment is claimed.

## Theorem

Let \(F=(\bigsqcup_{i=1}^{c}K_{u_i,v_i})\sqcup tK_1\), where \(c\ge1\), \(u_i,v_i\ge1\), and \(t\ge0\). Let \(I_s\) be independent with \(s\ge1\), put \(H'=F\vee I_s\), and set
\[
A=|V(F)|,\quad B=|E(F)|,\quad q_F=(A+\sqrt{A^2-4B})/2.
\]
If integer \(a>\max(s,q_F)\), then \(J_{K_a\sqcup\overline{H'}}\) is absolutely irreducible over \(\mathbb C\). Here \(\alpha(K_a\sqcup\overline{H'})=4\), since \(F\) is triangle-free with an edge and \(\omega(H')=3\).


**Corollary (all unique-largest four-clique unions).** For arbitrary positive integers \(b_1,b_2,b_3\) and \(a>\max(b_1,b_2,b_3)\), the polynomial \(J_{K_a\sqcup K_{b_1}\sqcup K_{b_2}\sqcup K_{b_3}}\) is absolutely irreducible. Take \(F=K_{b_1,b_2}\) and \(s=b_3\); then \(q_F=\max(b_1,b_2)\), so the theorem applies. This includes axis-reducible cases outside the repository's power-of-two-gcd and axis-irreducible criteria. For example, the axis polynomial for sizes \((21,15,18,18)\) factors exactly as
\[
Y^{21}+Y^{15}+2Y^{18}-3=(Y^6-Y^3+1)(Y^{15}+3Y^{12}+3Y^9-3Y^3-3),
\]
while the full four-variable \(J_{K_{21}\sqcup K_{15}\sqcup K_{18}\sqcup K_{18}}\) is irreducible by the theorem. The clique-size gcd is 3.

## Proof

Let \(Q=J_{\overline{H'}}\), the clique-profile polynomial of \(H'\). Since \(\overline{H'}=\overline F\sqcup K_s\) is a disconnected cograph with independence number three, the established absolute alpha-three theorem makes \(Q\) absolutely irreducible. Write
\[
Q=\sum_{U\subseteq V(H')}z_1^{m(U)}z_2^{e(U)}z_3^{t(U)},
\]
where \(m,e,t\) count vertices, edges and triangles in \(H'[U]\). There are no four-cliques.

### 1. Critical face

For \(T\subseteq V(F)\), put \(m_T=|T|\), \(e_T=|E(F[T])|\), and let \(r\le s\) count selected vertices from \(I_s\). The clique profile of the corresponding subset of \(H'\) is \((m,e,t)=(r+m_T,rm_T+e_T,re_T)\). Hence
\[
1-\frac ma+\frac e{a^2}-\frac t{a^3}
=\left(1-\frac ra\right)\left(1-\frac{m_T}{a}+\frac{e_T}{a^2}\right). \tag{1}
\]

The induced-root bound \(q_T\le q_F\) is elementary. Mantel's inequality makes \(q_F\) real. If \(\Delta\) is the maximum degree, the neighbourhood of a maximum-degree vertex is independent, so every edge has an endpoint outside it; hence \(B\le\Delta(A-\Delta)\) and \(q_F\ge\Delta\). For any induced \(T\), every omitted edge meets \(V(F)\setminus T\), so
\[
B-e_T\le\Delta(A-m_T)\le q_F(A-m_T).
\]
Using \(q_F^2-Aq_F+B=0\) gives \(q_F^2-m_Tq_F+e_T\ge0\). Since \(q_F\ge A/2\ge m_T/2\), the larger root \(q_T\) of \(x^2-m_Tx+e_T\) is at most \(q_F\).

Thus \(a>q_T\), \(a>m_T/2\), and \(a>s\ge r\), so (1) is strictly positive. The Newton weight \(w=(1,-1/a,1/a^2,-1/a^3)\) exposes exactly
\[
\operatorname{in}_w(J_{K_a\sqcup\overline{H'}})
=z_1^a Q(z_1z_2^a,z_2z_3^a,z_3z_4^a). \tag{2}
\]
The exponent map sends (m,e,t) to (m,am+e,ae+t,at). Its 4-by-3 integer matrix has a 3-by-3 minor equal to 1 (the first three rows are triangular with diagonal 1), so its image is a primitive sublattice of Z^4 and extends to a unimodular basis. After a Laurent monomial change of coordinates, the transformed Q is therefore Q in three Laurent variables with one extra Laurent variable adjoined; it remains irreducible up to a Laurent monomial.

### 2. Newton widths force the residual factor to be univariate

Suppose \(J=G H\) is a nontrivial factorization over \(\mathbb C\). Initial forms multiply. By (2), one initial factor is a monomial and the other a monomial times the transformed \(Q\). Call the former \(G\), the latter \(H\).

Let \(\operatorname{wd}_j(R)\) be the Newton-polytope width of \(R\) in coordinate \(j\). Widths add under multiplication, and an initial form's support is contained in the original support. Put \(M=|V(H')|\), \(E=|E(H')|\), and \(T=\#\{\text{triangles of }H'\}\). A subset selecting \(r\le a\) vertices from \(I_a\) and \(U\subseteq V(H')\) contributes exponents
\[
(r+m(U),\;rm(U)+e(U),\;re(U)+t(U),\;rt(U)).
\]
Monotonicity of the profile counts, with the full \(H'\) subset attaining \((M,E,T)\), gives widths of \(J\) in coordinates 2,3,4 equal to \(aM+E,\ aE+T,\ aT\). The transformed core in (2) has exactly the same widths, since its corresponding exponents are \((am(U)+e(U),ae(U)+t(U),at(U))\). Hence \(\operatorname{wd}_j(H)\ge\operatorname{wd}_j(J)\) for \(j=2,3,4\). Additivity forces \(\operatorname{wd}_j(G)=0\) for these coordinates. Thus \(G\) is a monomial in \(z_2,z_3,z_4\) times a polynomial in \(z_1\). Since \(J\) has constant term one, no variable divides it, so \(G=g(z_1)\) is univariate.

### 3. Two specializations contradict a nonconstant univariate factor

Setting \(z_2=z_3=z_4=1\) records subset size:
\[
J(z_1,1,1,1)=(1+z_1)^{a+M}. \tag{3}
\]
Any nonconstant complex divisor \(g(z_1)\) must therefore vanish at \(-1\).

Setting \(z_2=z_3=z_4=0\) retains exactly independent subsets of the complement graph \(I_a\vee H'\):
\[
J(z_1,0,0,0)=(1+z_1)^a+I_{H'}(z_1)-1. \tag{4}
\]
Independent sets of \(H'=F\vee I_s\) lie wholly in one join factor, so \(I_{H'}(z)=I_F(z)+(1+z)^s-1\). Since \(s\ge1\), (4) at \(-1\) equals \(I_F(-1)-2\).

For a biclique, \(I_{K_{u,v}}(z)=(1+z)^u+(1+z)^v-1\), whose value at \(-1\) is \(-1\). Independence polynomials multiply over disjoint unions, and each isolate contributes \(1+z\). Therefore \(I_F(-1)=0\) if \(t>0\), and \(I_F(-1)=(-1)^c\) if \(t=0\). Thus \(I_F(-1)-2\in\{-3,-2,-1\}\), never zero. This contradicts \(g(-1)=0\). No nontrivial factorization exists, even over \(\mathbb C\). \(\square\)

## Lean and verification scope

[CriticalFaceElimination144.lean](../sims/CriticalFaceElimination144.lean) kernel-checks the biclique independence-polynomial evaluation at \(-1\), its product over disjoint bicliques, the isolate factor, and nonvanishing of \(I_F(-1)-2\). The original exact blob failed at the unavailable core/Std tactic `ring`; Agent 62 repaired that one tactic to `grind` without changing the theorem statement. The corrected blob `1503045e432dfff87db5b8fa45c9973d2472ad7e` compiles with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true; axiom reports contain only propext, Quot.sound and (for the axis identity) Classical.choice. See the [independent review](independent-review-critical-face-agent62.md). It does **not** formalize the graph-theoretic root bound, Newton-width argument, or alpha-three core theorem. Those remain explicit proof obligations for independent reviewers.

This closes the residual-factor gap for this critical-root family only. The unrestricted Conjecture 9.2, other alpha-four cotree profiles, full dependency review and external novelty comparison remain open.
