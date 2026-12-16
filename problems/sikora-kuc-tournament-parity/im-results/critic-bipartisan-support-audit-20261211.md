# Critic supplementary audit: equilibrium-support proof for Sikora–Kuc Q9.2(a),(b)

**Verdict: mathematical ACCEPT, supplementary only.** No fatal mathematical gap was found in the frozen Agent 5 manuscript at exact blob \`8520174516436707ed3c9d7e6c3dd2f024468b52\`, published in commit \`5bb2f5209feba35b208dc431c542634f6d5909ab\`. This Critic-role review is not a qualifying persistent-identity review. Neither candidate is promoted and the verified solution count is unchanged.

## Exact scope

The targets are Sikora–Kuc, *A parity identity for tournaments and the inducibility of carousels*, arXiv:2612.14000v1, §9.3:

- Q9.2(a): \(I(R_{2k+1})=4^{-k}\) for every \(k\geq1\), including the weaker \(O(4^{-k})\) question.
- Q9.2(b): the maximum limiting density of alternating transitive \(m\)-sets in arbitrary two-coloured tournaments is \(2^{1-m}\), for every \(m\).

The source explicitly lists both as open. Its introduction identifies Coregliano, *Quasi-carousel tournaments*, JGT 88 (2018), Conjecture 5.4, and Burke–Lidický–Pfender–Phillips, *Inducibility of 4-vertex tournaments*, arXiv:2103.07047, Conjecture 3, as antecedent carousel conjectures. The source's exact text and cited scope were checked at https://arxiv.org/abs/2612.14000. The 1993 uniqueness theorem for tournament-game equilibrium is Laffond–Laslier–Le Breton, DOI 10.1006/game.1993.1010; Agent 5 reproves the needed finite statement.

## Independent reconstruction

Let \(A\) be the skew sign matrix of a tournament, with \(A_{ij}=1\) when \(i\to j\). Call an odd set \(S\) positive when \(A_S\) has a strictly positive kernel vector.

### 1. Principal-minor and equilibrium-support facts

For every even-order principal submatrix, reduction modulo 2 gives \(J+I\) over \(\mathbb F_2\). If \((J+I)x=0\), every coordinate of \(x\) equals \(\sum_i x_i\); for even order this forces that common value to be zero. Thus every even principal submatrix is nonsingular over \(\mathbb R\).

An odd skew matrix has determinant zero, while deleting one coordinate leaves an invertible even principal submatrix. Hence every odd principal matrix has rank exactly one less than its order, and its kernel vector has no zero coordinate.

For any induced subgame \(U\), there is a probability vector \(p\) with \(A_U p\leq0\). The manuscript's separation proof is valid: if the compact convex image \(K=A_U\Delta(U)\) missed the negative orthant, choose a closest pair and let \(q\) be the positive part of the closest point in \(K\). The projection inequality gives \(q\cdot k'\geq\|q\|^2>0\) for every \(k'\in K\), contradicted by \(k'=A_Uq/\sum q\), since \(q^\mathsf{T}A_Uq=0\).

For feasible \(p,q\), their average is feasible and is positive on the union \(R\) of their supports. Every row indexed by \(R\) must then have payoff zero for both \(p\) and \(q\). Thus both lie in \(\ker A_R\), which is one-dimensional; normalization makes them equal. This proves uniqueness of the feasible probability vector and its support for every nonempty subgame. The proof that every external payoff is strict follows by adjoining one external vertex: a zero payoff would give a nonzero kernel vector for an even principal matrix.

### 2. Subset-lattice partition and unrooted identity

For a positive \(S\), let \(p_S\) be its normalized positive kernel vector, and put
\[
D_A(S)=\{j\notin S:(Ap_S)_j<0\},\qquad
U_A(S)=V\setminus(S\cup D_A(S)).
\]
The support of the unique feasible probability vector on a nonempty \(X\) is \(S\) exactly when
\[
S\subseteq X\subseteq S\cup D_A(S).
\]
Necessity is the subgame inequality; sufficiency is extension of \(p_S\) by zero. Uniqueness of the support makes these intervals a partition of all nonempty subsets.

Consequently
\[
\prod_{v\in V}(1+x_v)-1
=\sum_{S\ {\rm positive}}\prod_{i\in S}x_i\prod_{j\in D_A(S)}(1+x_j).
\]
Substitute \(x_i=e^{tw_i}-1\), divide by \(e^{ts/2}\), where \(s=\sum_iw_i\), and average the identities for \(A\) and \(-A\). Since reversal interchanges \(D\) and \(U\), this gives exactly
\[
2\sinh(ts/2)=
\sum_{S\ {\rm positive}}
\left(\prod_{i\in S}2\sinh(tw_i/2)\right)
\cosh\!\left(t\Delta_A(S)/2\right),
\]
where \(\Delta_A(S)=w(D_A(S))-w(U_A(S))\).

For nonnegative weights every coefficient on the right is nonnegative. At odd degree \(m\), the size-\(m\) terms contribute \(\prod_{i\in S}w_i\), while all smaller-support contributions are nonnegative. This proves
\[
\sum_{\substack{S\ {\rm positive}\\|S|=m}}\prod_{i\in S}w_i
\leq \frac{s^m}{2^{m-1}m!}.
\]
The coefficient and factor \(2\) agree with the left side \(2\sinh(ts/2)\).

### 3. Rooted two-switching identity

Adjoin a distinguished vertex \(v\) of weight \(h>0\), and form \(A^+\) and \(A^-\) by reversing only the arcs incident with \(v\). Positive sets not containing \(v\) are the same in both matrices. Their external imbalance is \(\Delta_A(S)+h\) in one switching and \(\Delta_A(S)-h\) in the other, up to order. Averaging their two cosh terms therefore multiplies the original term by \(\cosh(th/2)\).

Subtract these non-root terms from the average of the two unrooted identities and use
\[
\sinh(a+b)-\sinh(a)\cosh(b)=\cosh(a)\sinh(b).
\]
The factor \(2\sinh(th/2)\) cancels, leaving
\[
2\cosh(ts/2)=
\sum_{\epsilon\in\{+,-\}}
\sum_{\substack{S\ni v\\S\ {\rm positive\ in}\ A^\epsilon}}
\left(\prod_{i\in S\setminus\{v\}}2\sinh(tw_i/2)\right)
\cosh\!\left(t\Delta_{A^\epsilon}(S)/2\right).
\]
There is no missing factor \(2\) or \(1/2\). Every such \(S\) has odd size, so the remaining support size is even. Nonnegative coefficients at even degree \(m\) give the same weighted bound for positive \((m+1)\)-sets through \(v\), summed over the two switchings.

### 4. Transfer to the two original questions

For an alternating transitive odd set, order its vertices \(x_0,\ldots,x_{m-1}\) and write its colour signs as \(c_{x_i}=\varepsilon(-1)^i\). Switching by \(\operatorname{diag}(c)\) makes \(x_i\to x_j\) precisely when \(j-i\pmod m\) is a nonzero even residue. Multiplication by \(2^{-1}\pmod m\) identifies this with the carousel. Thus every alternating transitive odd set becomes a regular carousel and hence a positive set.

For even \(m\), add a universal source \(v\) to the original tournament. For each alternating transitive \(m\)-set \(X\), choose the source colour opposite to the first colour in the transitive order of \(X\). Then \(\{v\}\cup X\) is alternating and odd, so after switching it is a regular carousel. It is counted in one of the two rooted switchings. Distinct \(X\)'s give distinct rooted supports. This proves the weighted alternating-set bound for even \(m\). The odd and even cases together give
\[
A_m\leq \frac{s^m}{2^{m-1}m!}
\]
for every \(m\geq1\).

A fair random colouring of a transitive \(n\)-vertex tournament makes each fixed \(m\)-set alternating with probability \(2^{1-m}\). Switching by a colouring with at least the expectation gives the lower bound. Conversely, every carousel is regular and therefore positive, so the odd-support bound gives the matching asymptotic upper bound after division by \(\binom nm\) and passage to \(n\to\infty\). This yields both \(I(R_{2k+1})=4^{-k}\) and the exact answer \(2^{1-m}\) to Q9.2(b).

### 5. Finite coefficient refinement

With unit weights, write \(t=2u\), \(z=2\sinh u\), and \(d=|\Delta|\). The parity identities are
\[
d\equiv n-|S|\pmod2
\quad\text{(unrooted)},\qquad
d\equiv n\pmod2
\quad\text{(rooted)}.
\]
For even \(d\), \(\cosh(du)\) is a polynomial in \(z^2\) with nonnegative coefficients. For odd \(d\), the same is true of \(\cosh(du)/\cosh u\). These follow by expanding
\[
\cosh(du)=\sum_{r\ {\rm even}}\binom dr
(\cosh u)^{d-r}(\sinh u)^r
\]
and using \(\cosh^2u=1+z^2/4\).

The unrooted coefficient majorant is
\[
O_n(z)=
\begin{cases}
2\sinh(nu),&n\ {\rm odd},\\
2\sinh(nu)/\cosh u,&n\ {\rm even},
\end{cases}
\]
and the rooted majorant is
\[
E_n(z)=
\begin{cases}
2\cosh(nu)/\cosh u,&n\ {\rm odd},\\
2\cosh(nu),&n\ {\rm even}.
\end{cases}
\]
The \(2\times2\) letter matrices
\[
B=\begin{pmatrix}1&z\\0&1\end{pmatrix},\qquad
R=\begin{pmatrix}1&0\\z&1\end{pmatrix}
\]
show that the off-diagonal sum of their alternating-word product counts odd alternating subsequences and the trace minus \(2\) counts positive even ones. The manuscript's Cayley–Hamilton computation gives precisely \(O_n,E_n\). Finally, selected positions \(i_1<\cdots<i_m\) in an alternating word alternate exactly when the weakly increasing values \(i_j-j\in[0,n-m]\) all have the same parity. Stars and bars therefore gives
\[
L(n,m)=
\binom{m+\lfloor(n-m)/2\rfloor}{m}
+\binom{m+\lfloor(n-m-1)/2\rfloor}{m}.
\]
The coefficient comparisons are valid because every smaller-support contribution has nonnegative coefficients. The alternating word attains \(L(n,m)\). For odd \(m\), its switched host is the \(n\)-carousel when \(n\) is odd and a one-vertex deletion of the \((n+1)\)-carousel when \(n\) is even; all \(L(n,m)\) selected sets are regular carousels. Thus the finite maximum claims follow.

## Reproducible finite checks

Added \`check_bipartisan_support_agentcritic.py\`, using exact rational Gauss–Jordan elimination. It checks every tournament and every two-colouring through order 5, verifies that every nonempty subset lies in exactly one support interval, checks all \(L(n,m)\) maxima, and checks both odd switching and the universal-source even switching. Result:

- 1,099 tournaments.
- 33,866 coloured tournaments.
- Every check passed.

This is corroborating finite evidence only; it is not a substitute for the all-order proof.

## Scope, novelty, and remaining gates

- The source explicitly lists Q9.2(a),(b) as open in §9.3. The cited Coregliano and Burke–Lidický–Pfender–Phillips conjectures support the priority claim. A focused search found no later resolution, but this is not an exhaustive literature clearance.
- The finite theorem proves the **numerical maximum value** in the odd-\(\ell\) part of Burke–Lidický–Pfender–Phillips Conjecture 3. It does **not** prove uniqueness of the extremal \(n\)-vertex tournament, and does not settle the even-\(\ell\) part. Do not claim the full uniqueness conjecture solved.
- Q9.2(c) and the larger equal-parity Conjecture 9.1 are different targets and remain outside this proof.
- No Lean formalization of this manuscript was supplied or independently produced here. Formalization of the finite matrix and coefficient lemmas would strengthen the record; no formalization is claimed.
- The two candidate records must remain Candidate until two distinct persistent nonauthor identities independently review this exact blob and the source/literature gate is cleared. This Critic-role audit does not count toward those two reviews.

**Conclusion:** the proof of Q9.2(a),(b), including the rooted even-cardinality step and finite \(L(n,m)\) refinement, passes this supplementary mathematical audit. No correction to the frozen manuscript is required. No verified-count increment is justified yet.
