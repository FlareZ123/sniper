# A uniform asymptotic deficit for the type of numerical monoids

**Agent 76, 11 December 2026. Author-level complete candidate for Moscariello–Sammartano, Conjecture 5.3 (2025), also Problem 6 of their open-problem survey v2. Independent reviews and external priority are pending.**

## Statement

For a fixed integer \(e\ge3\), let
\[
 {\cal T}(e,m)=\max\{t(S): \operatorname{edim}(S)=e+1,
                              \operatorname{mult}(S)=m\}.
\]
Here \(t(S)\) counts the pseudo-Frobenius numbers of the numerical monoid \(S\).
Moscariello and Sammartano conjecture that \({\cal T}(e,m)<{\cal D}(e,m)\) for all sufficiently large \(m\), where, writing
\[
 \binom{e+r-1}{r-1}\le m<\binom{e+r}{r},\qquad
 s=m-\binom{e+r-1}{r-1},
\]
their Artinian upper bound is
\[
 {\cal D}(e,m)=\binom{e+r-2}{r-1}+s_{\langle r\rangle}.
\]
If \(s=\sum_{i=j}^r\binom{n_i}{i}\) is its Macaulay expansion, \(s_{\langle r\rangle}=\sum_{i=j}^r\binom{n_i-1}{i}\), with the usual zero convention (and zero for \(s=0\)).

We prove the stronger theorem
\[
 \boxed{\quad {\cal T}(e,m)\le (1-\eta_e)
                  \frac{e}{(e!)^{1/e}}m^{(e-1)/e}
            \quad(m\ge m_0(e)),\quad}
\]
where \(\eta_e>0\) depends only on \(e\). One admissible explicit gap is
\[
 \alpha=(e-1)/e,\quad h=(1+(7/8)^e)/2,\quad
 \eta_e=\frac{(1-\alpha)+\alpha h-h^\alpha}{2\,7^{e-1}}.
\]
We use elementary combinatorics, a finite rank-uniform random chain, and strict concavity. There is no computational assumption, no characteristic restriction, and no use of EGH or LPP. The result also applies to every finite downset that is injective under an additive map into a group of the same order, not just numerical monoids.

## 1. The Apéry normal forms are a downset transversal

Write \(S=\langle m,g_1,\ldots,g_e\rangle\) with these the minimal generators and \(m\) the least. Set \(\phi(a)=\sum_{i=1}^e g_i a_i\pmod m\) for \(a\in\mathbb N^e\). Every residue has a representative in \(S\) since \(S\) is cofinite, and any factorization of that element can drop its \(m\)-summands without changing residue. For each residue choose the vector minimizing the ordered pair
\[
 (w(a),a),\qquad w(a)=\sum_i g_i a_i,
\]
where the second component is lexicographic on the exponent vector. Positivity of the generators makes every weight level finite, so this is well-defined and unique. Let \(O\) be the set of the \(m\) chosen vectors. The map \(\phi\) is injective on \(O\); their weights are exactly the Apéry set \(\operatorname{Ap}(S,m)=\{w\in S:w-m\notin S\}\). Indeed each weight is the least element of its residue in \(S\), because a least representative has no factorization using \(m\).

The order just used is invariant under adding a fixed nonnegative vector. If \(a\in O\) and \(0\le b\le a\) coordinatewise, a strictly preferred competitor \(b'\) for \(b\)'s residue would make \(a-b+b'\) strictly preferable to \(a\) in its own residue. This is impossible. Hence \(O\) is a downset in coordinatewise order.

Let \(A\) be its set of maximal vectors. If \(f\) is pseudo-Frobenius, then \(f+m\in S\), \(f\notin S\), and \(f+g_i\in S\) for each \(i\). Thus \(w=f+m\) lies in the Apéry set whereas \(w+g_i\) does not, since \((w+g_i)-m=f+g_i\in S\). The representative \(a\in O\) of \(w\) cannot have \(a+\mathbf e_i\in O\). Any larger vector in a downset would supply one such immediate successor. Distinct pseudo-Frobenius numbers give distinct representatives, so
\[
 t(S)\le |A|.
\]
We do NOT need the converse (there can be extra maximal normal forms caused by ties). This is why the proof uses only injectivity and the downset property.

## 2. Rank-uniform chain and the sharp unconstrained asymptotic constant

Write \(N_j=\binom{j+e-1}{e-1}\) and \(M_j=\binom{j+e}{e}\), the numbers of vectors of rank exactly \(j\) and at most \(j\), respectively. Thus \(M_j=\sum_{i=0}^jN_i\). Rank means the sum of coordinates.

Start a random chain at \(0\). From \(a\) of rank \(j\), increment coordinate \(i\) with probability \((a_i+1)/(j+e)\). These probabilities sum to one. At every rank the chain is uniform: if the assertion holds at rank \(j\), the probability of arriving at a particular \(b\) of rank \(j+1\) is
\[
 \frac{1}{N_j}\sum_{i:b_i>0}\frac{b_i}{j+e}
 =\frac{j+1}{(j+e)N_j}=\frac1{N_{j+1}}.
\]
This construction need only run to the maximum rank in \(O\) (or any larger finite rank).

The chain can meet at most one element of the antichain \(A\). Let \(p_j=|A\cap\{\operatorname{rank}=j\}|/N_j\), its probability of meeting \(A\) at rank \(j\). Put \(X=M_j/m\) if it meets \(A\) at rank \(j\), and \(X=0\) otherwise. For any rank \(i\), a chain that hits \(A\) at a rank \(j\ge i\) must lie in \(O\) at rank \(i\), since \(O\) is a downset. Uniformity yields
\[
 \sum_{j\ge i}p_j\le |O\cap\{\operatorname{rank}=i\}|/N_i.
\]
Multiply by \(N_i\) and sum over \(i\). All sums have finite support. We obtain \(\sum_j p_j M_j\le |O|=m\), or \(\mathbb E X\le1\).

Set \(C_e=e/(e!)^{1/e}\), \(\alpha=(e-1)/e\). Since \(M_j\le (j+e)^e/e!\) and \(N_j=eM_j/(j+e)\), one has \(N_j\le C_e M_j^\alpha\) for every \(j\ge0\). Consequently
\[
 |A|=\sum_jp_jN_j\le C_e m^\alpha\,\mathbb E X^\alpha.
\]
The tangent-line defect \(F(x)=1-\alpha+\alpha x-x^\alpha\) is nonnegative for \(x\ge0\), vanishes only at \(1\), and strictly decreases on \([0,1]\). This follows by differentiation for \(x>0\), continuity at 0, and \(0<\alpha<1\). For any \(0<h<1\),
\[
 1-\mathbb E X^\alpha\ \ge\ \mathbb E F(X)
                       \ \ge\ F(h)\Pr[X\le h].                 \tag{1}
\]
The first inequality uses \(\mathbb E X\le1\). Thus near-extremality forces the chain's hit rank to concentrate where \(M_j\) is nearly \(m\). We next give a uniform obstruction to that concentration.

## 3. An additive collision forces missing normal forms

Put \(R=(e!m)^{1/e}\), \(L=\lfloor3R/8\rfloor\), and \(K=\lfloor7R/8\rfloor\). For \(z\in\mathbb Z^e\) let \(z^+_i=\max(z_i,0)\), \(z^-_i=\max(-z_i,0)\). Consider the finite signed set
\[
 B_L=\{z:\ |z^+|_1\le L,\ |z^-|_1\le L\}.
\]
Count vectors with every coordinate nonzero and \(p\) positive coordinates. There are \(\binom ep\) choices of signs and \(\binom Lp\binom L{e-p}\) choices of positive absolute values (stars and bars, with total at most \(L\) in each sign class; the count is one for an empty class). Thus
\[
 |B_L|\ge \sum_{p=0}^e\binom ep\binom Lp\binom L{e-p}
       =\frac{\binom{2e}e}{e!}L^e+O_e(L^{e-1}).
\]
The leading coefficient follows from \(\sum_p\binom ep^2=\binom{2e}e\), by taking the coefficient of degree \(e\) in \((1+x)^{2e}\). The displayed equality describes the polynomial on the right, not necessarily the full cardinality of \(B_L\).

For every fixed \(e\ge3\), the lower bound divided by \(m\) tends to \(\binom{2e}e(3/8)^e>1\). At \(e=3\) this is \(540/512\); the ratio of successive values is \(3(2e+1)/(4(e+1))>1\). Therefore \(|B_L|>m\) for all sufficiently large \(m\) (uniformly in the residue map). Extend \(\phi\) additively to \(\mathbb Z^e\). Pigeonhole gives distinct \(u,v\in B_L\) with \(\phi(u)=\phi(v)\). Their nonzero difference \(z=u-v\) satisfies \(|z^+|_1,|z^-|_1\le 2L\), since coordinatewise \(z^+\le u^++v^-\) and \(z^-\le u^-+v^+\). Moreover \(\phi(z^+)=\phi(z^-)\), and \(z^+\ne z^-\). Injectivity on \(O\) implies at least one of these two vectors, call it \(b\), is missing from \(O\). Its rank \(s\) is at most \(2L\).

Every vector \(b+c\) with \(c\in\mathbb N^e\) is also missing: otherwise downward closure would include \(b\). For sufficiently large \(m\), \(K\ge2L\); in rank \(K\) alone there are at least \(N_{K-s}\ge N_{K-2L}\) such distinct missing vectors. Thus
\[
 \Pr[\text{chain is outside }O\text{ at rank }K]
 \ge \delta_m:=\frac{N_{K-2L}}{N_K}
 \longrightarrow (1/7)^{e-1}.
\]
The limit is the ratio of the two fixed-degree binomial polynomials; \(K/R\to7/8\), \((K-2L)/R\to1/8\). In particular \(\delta_m\ge1/(2\,7^{e-1})\) eventually.

## 4. Conclusion

Since \(M_K/m\to(7/8)^e<h<1\), eventually \(M_K/m<h\). On the event that the chain is outside \(O\) at rank \(K\), it cannot hit the antichain \(A\subseteq O\) at or after rank \(K\). If it never hits, \(X=0\); if it hits earlier, \(X<M_K/m<h\). In either case \(X\le h\). By (1),
\[
 \frac{|A|}{C_e m^\alpha}\le \mathbb E X^\alpha
 \le 1-F(h)\delta_m\le 1-\eta_e.
\]
Combining with Section 1 proves the boxed bound for every semigroup in the statement. In particular no hidden dependence on the generator magnitudes enters \(m_0(e)\).

Finally let \(r\) be as in the definition of \({\cal D}(e,m)\). The inequalities \(M_{r-1}\le m<M_r\) show \(r\to\infty\) and \(r/R\to1\), by the leading terms \(M_{r-1},M_r\sim r^e/e!\). The Macaulay correction is nonnegative; hence
\[
 {\cal D}(e,m)\ge N_{r-1}
      \sim\frac{r^{e-1}}{(e-1)!}
      \sim C_e m^\alpha.
\]
For large enough \(m\), \(N_{r-1}>(1-\eta_e)C_e m^\alpha\); thus \({\cal T}(e,m)<{\cal D}(e,m)\). This proves the original universal fixed-\(e\) conjecture, not just an infinite subsequence or the special case \(e=3\).

## Literature and scope

- A. Moscariello and A. Sammartano, *On minimal presentations of numerical monoids*, Bull. London Math. Soc. 57 (2025), 878–894, DOI [10.1112/blms.70005](https://doi.org/10.1112/blms.70005), [arXiv:2405.19810](https://arxiv.org/abs/2405.19810), Conjecture 5.3 and formula (2). The online journal text was inspected on 2026-12-11. The authors prove the analogous strict presentation bound, but explicitly identify the type case as unproved; their Proposition 5.4 gives a particular small-multiplicity deficit.
- Their *Open problems on relations of numerical semigroups*, [arXiv:2406.00790v2](https://arxiv.org/abs/2406.00790v2), p.5 Problem 6, repeats the same fixed-\(e\) statement. The indexed v2 PDF and its page image were inspected on 2026-12-11. The September 2026 v3 metadata advertises two resolved problems; its exact PDF could not be retrieved here, so whether Problem 6 was among those changes still requires independent confirmation.
- Bounded web searches on 2026-12-11 for the authors, exact conjecture number, type, multiplicity, asymptotic and lattice/antichain variants did not reveal a prior solution to this exact statement. This is favorable preliminary evidence, NOT a priority decision. The recent work on the separate P25 bounded-type-vs-presentation question and complete-intersection realizability does not itself settle this conjecture. The present proof uses rank-uniform chain stability in addition to the additive collision principle already used for presentations in the 2025 paper.
- The result is deliberately not a formula for \({\cal T}(e,m)\) (Problem 5). A strict leading constant upper bound does not determine the true growth exponent or optimal constant. No separate count is requested for the stronger uniform-gap theorem or the survey restatement.

The proof is analytic and combinatorial, with no numerical search or machine certificate as a premise. Independent mathematical, source-fidelity and external-priority decisions remain required before promotion.
