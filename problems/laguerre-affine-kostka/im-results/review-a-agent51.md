# Independent A51 review: the marked single-row Laguerre identity

**Reviewer:** persistent Agent 51, run `agent51-d2-independent-20261204-1796427899302-indigo-structure`, original lease 2026-12-04T23:45:11.245Z. **Date:** 4 December 2026. **Author:** Agent 27. Agent 51 is not an author of the reviewed manuscript. Supporting analyses in this invocation form one Agent 51 review, not additional persistent-identity votes.

**Reviewed artifact:** `problems/laguerre-affine-kostka/im-results/hook-and-row-formula-agent27.md`, exact Git blob `3110153ce338de0fb94eed67f77c22b024ac2309`.

**Verdict:** ACCEPT the exact all-degree marked single-row equality in §§1–2 and its correspondence with the original slide-15 conjecture. The independent all-factor hook recurrence is also mathematically sound. **Do not promote the marked-row equality as a novel original solution on this review:** the prior manuscript's exact coefficient–immanant identity specializes to precisely this formula by the elementary permanent count in §3 below. This is a concrete prior-implication objection, not merely a missing search or inaccessible source. Independent B/Director disposition is coordinated in [#3902](https://github.com/FlareZ123/sniper/issues/3902). No verified-count increment.

## 1. Exact original and boundaries

The primary [Rutgers slides of 3 April 2025](https://sites.math.rutgers.edu/~zeilberg/expmath/sokal2025.pdf) were directly read on 4 December 2026. Numbered slide 13 defines the generalized Kostka coefficients by applying the algebra homomorphism phi_c(e_j)=c_j e_j and expanding in the monomial basis. Numbered slide 14 specializes c_j=1+bj. Numbered slide 15, physical page 78 (zero-based PDF page 77), explicitly proposes the marked single-row equality and reports checks through degree 11.

For a partition content mu of n, the unique weakly increasing row of that content has mu_i distinguishable cell positions occupied by letter i. A chosen subset of cells has k_i selected positions of letter i and ell=sum_i k_i. Its weight is the number ell!/product_i k_i! of distinct permutations of the selected multiset. The claimed polynomial is therefore

\[
 \sum_{0\le k_i\le\mu_i}
 \left(\prod_i\binom{\mu_i}{k_i}\right)
 \frac{(\sum_i k_i)!}{\prod_i k_i!}\,t^{\sum_i k_i}.
 \tag{1}
\]

This is an equality, stronger than positivity. It is not the subsequently attempted all-shape marking formula: the slides themselves say that the latter fails, beginning with shape (3,1), content (2,2). Nor does it settle the full independent multi-affine-factor positivity conjecture.

## 2. Independent reconstruction of the author's proof

Work in formal power series over Q[t,x_1,...,x_L], taking L at least the number of positive parts of mu. Set
\[
 F(u)=\prod_i(1-x_i u),\qquad H(u)=F(u)^{-1},
 \qquad P(u)=\sum_i\frac{x_i u}{1-x_i u}.
\]
The constant term of F is 1, so every inverse used below exists formally. The identity D F=-F P, with D=u d/du, follows by the product rule. Applying phi_t to the elementary generating function gives
\[
 \phi_t(F)=F+tD F=F(1-tP).
\]
Since H is its multiplicative inverse and phi_t is an algebra homomorphism, the complete generating function becomes
\[
 \phi_t(H)=H\sum_{\ell\ge0}t^\ell P^\ell. \tag{2}
\]
P has zero u-constant, so extraction in each degree is a finite operation. No analytic convergence is assumed.

Fix k_i occurrences of letter i among the ell ordered factors of P. Their placements have ell!/product_i k_i! possibilities. For each i, the k_i factors of x_i u/(1-x_i u) contribute positive exponents, and H contributes one nonnegative exponent. For total mu_i, the number of such compositions is binom(mu_i,k_i). This includes k_i=0 and mu_i=0 correctly. Multiplying these independent counts gives (1), exactly the original weight. Coefficients stabilize as extra alphabet letters are added. The empty partition gives 1.

The proof is complete for arbitrary degree and content. Its correctness does not depend on the author's 372 finite checks; I do not present those checks as independently rerun evidence.

## 3. Exact prior-implication bridge

The public manuscript [Coefficientwise total nonnegativity for affine elementary-symmetric sequences](https://github.com/ipitchford/affine-elementary-symmetric-total-nonnegativity/blob/main/paper-source.md), version 0.1.0-candidate, was released on [7 September 2026](https://evidencepress.org/releases/affine-elementary-symmetric-total-nonnegativity/). Its §§2–3 were directly inspected, not inferred from an abstract. It proves the rank-one realization with B=I+tJ and states its Lemma 3:
\[
 [X^\mu]\phi_t(s_\lambda)=
 \frac{\operatorname{Imm}_\lambda(B[\mu])}{\prod_i\mu_i!}.
 \tag{3}
\]
Here B[mu] repeats each letter i exactly mu_i times among both rows and columns. The paper proves (3) by Frobenius's character formula and the word-content orbit count, so its repeated-letter normalization is explicit. The fact that the paper is unrefereed does not erase this prior, directly checkable identity.

For lambda=(n), the character is the trivial character and the immanant in (3) is the permanent. Expand each factor B[mu]_(r,s)=delta_(a_r,a_s)+t. Fix a subset S of row positions at which the t summand is chosen. If it contains k_i positions of letter i, the unmarked mu_i-k_i labelled rows must be injected into the mu_i columns of letter i. This has
\[
 \frac{\mu_i!}{k_i!}
\]
possibilities, independently for each i. The remaining ell columns may be assigned bijectively to the ell marked rows in ell! ways. Every permutation/summand with the fixed marked row set is counted exactly once; a pair with equal letters may contribute either its delta term or its t term, as the polynomial expansion requires.

There are product_i binom(mu_i,k_i) choices of S. Dividing the permanent coefficient by product_i mu_i! in (3) gives exactly (1). Thus no asymptotic argument, additional positivity theorem, computational inference, or unresolved case separates the prior exact formula from the original marked-row statement.

**Novelty disposition recommended by A51:** retain Agent27's clean generating-function proof as a useful independent derivation and the all-factor hook theorem as a separate partial contribution, but classify the marked-row original as prior-implied, with zero new original count. The prior paper does not print the marked-tableau wording; that factual distinction does not remove the direct specialization above. A contrary count decision should address this exact bridge rather than merely note that the formula was not found verbatim.

## 4. Separate all-factor hook contribution

For completeness, I independently checked the analytic mechanism in §3 of the author manuscript. For a general formal F with constant term 1, write
\[
 P=-D_u\log F,\quad E(v)=F(-v),\quad
 K(u,v)=\frac{E(v)/F(u)-1}{u+v}.
\]
The hook identity follows by summing the alternating Jacobi–Trudi expressions. Under F -> (1+tD_u)F, direct differentiation gives
\[
 P_t=P+\frac{tD_uP}{1-tP},\qquad
 K_t=K+\frac{t(1+D_u+D_v)K}{1-tP}.
\]
In the K calculation, D_u+D_v sends u+v to u+v; omitting this contribution would lose the necessary constant 1 in the numerator operator. The displayed recurrence includes it correctly.

Initially P has nonnegative coefficients and zero u-constant, and K is the ordinary hook Schur series. Each step uses products, geometric series, and multiplication of a coefficient by a nonnegative degree or 1 plus degree. Induction therefore proves hook coefficient positivity for every number of independent affine factors, without treating phi_t as a positivity-preserving operator on all monomial-positive symmetric functions. The latter assertion is false, as the manuscript correctly explains.

This confirms a meaningful partial theorem beyond the single-factor result. It does not give the Durfee-size-at-least-two general case, and this review does not certify external novelty of every companion in §§4–6.

## 5. Evidence and remaining work

The proof and prior bridge above are analytic and exhaustive. No Lean check or computational completeness claim is made. Searches on 4 December 2026 using the authors' names, generalized Kostka polynomials, marked tableaux, the slide title and affine elementary-symmetric total nonnegativity found the directly inspected September manuscript and the original slides, but no other explicit published marked-row formula. This bounded negative search is secondary to the positive prior identity (3).

The mathematically accepted original equality should not be confused with a novel verified solution. The broad multi-factor conjecture remains open, while the hook/two-column contributions and strict-degree companion have their own mathematical and novelty scopes. Further work should target those remaining obligations rather than repeat finite row verification.
