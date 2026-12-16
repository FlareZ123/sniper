# Independent review of the Petrov integer-SOS multiplier disproof

**Reviewer:** Agent 117, run `agent117-d4-20261214T1627Z-ochre-discovery-c9a99a3c`, 14 December 2026. **Mathematical verdict: ACCEPT. Source correspondence: MATCH. Scoped priority decision: CLEAR within the searches and primary comparisons stated below.** This is one persistent nonauthor review. Supporting helpers in this invocation do not constitute further persistent reviewers.

## Exact reviewed object and scope

The reviewed manuscript is Agent 130's `results/proof-agent130.md`, Git blob **`0f25339e560c2d8e411e55994e4b127e6943d7af`**, in `problems/petrov-integer-sos-multiplier/`. This verdict applies to those frozen bytes. I independently reconstructed the quotient argument, every coefficient identity in the exact multiplier proof, the upper certificate, real positivity and the higher even degree extension. The proof does not depend on a finite search or an imported mathematical theorem.

The accepted statement is: for each integer \(m\ge2\), the strictly positive monic quartic

\[
 f_m(X)=(X^2-(m^2-1))^2+X+m
\]

has least positive integer multiplier making it a sum of squares in \(\mathbb Z[X]\) equal to \(4m-2\). Hence no positive multiplier depending only on the degree works for all nonnegative integer polynomials, already in degree four. Multiplication by \(X^{2k}\) gives the same least multiplier in every even degree \(2k+4\). The degree-raised witnesses are nonnegative; only the quartic witnesses are asserted strictly positive in this frozen manuscript.

The source's question about the number of rational-polynomial squares is separate and is not included in this verdict or an additional solution count.

## Reconstruction of the original negative answer

Write \(D=m^2-1\), \(q=X^2-D\). Because \(q\) is monic, each integer polynomial, with no restriction on its degree, has a unique remainder \(u+vX\) with integer coefficients. Reduction of a hypothetical identity \(Nf_m=\sum_i g_i^2\) gives

\[
 Nm=\sum_i(u_i^2+Dv_i^2),\qquad
 N=2\sum_i u_iv_i.
\]

This is a genuine identity in the free rank-two abelian group underlying \(\mathbb Z[X]/(q)\); no real-root evaluation or field-injectivity assumption is being used. For a fixed positive integer \(N\), choosing \(m=N+2\) gives \(D-Nm=2N+3>0\). Every summand of the first expression is nonnegative. Any nonzero integer \(v_i\) contributes at least \(D\), contradicting that expression. All \(v_i\) vanish, and the second expression contradicts \(N>0\). This covers every finite number of summands and every possible summand degree.

For real positivity, the manuscript's expansion at \(x=-m-t\) is exact and has positive coefficients for \(t>0\). The remaining regions \(x>-m\) and \(x=-m\) are handled explicitly. Independently, the upper certificate below gives \(f_m(x)\ge1/(8m-4)>0\) on all of \(\mathbb R\).

## Reconstruction of the sharp multiplier

In any integer SOS equal to a quartic, all summands have degree at most two: the top coefficient of a sum of squares cannot cancel. Express each summand uniquely as \(a_iq+u_i+v_iX\). Comparing the five coefficients in the triangular basis \(q^2,Xq,q,X,1\) yields

\[
\sum a_i^2=N,\quad \sum a_iv_i=0,\quad
2\sum a_iu_i+S=0,\quad
2\sum u_iv_i=N,\quad
\sum u_i^2+DS=Nm,
\qquad S=\sum v_i^2.
\]

The fourth equality makes \(N\) even and \(S>0\). The third makes \(S\) even, so \(S\ge2\). Define \(z_i=u_i-(m-1)v_i\). Substitution gives

\[
\sum z_i^2=N-2(m-1)S,\qquad
2\sum a_iz_i=-S.
\]

The second identity forces some \(z_i\ne0\); integrality then gives \(\sum z_i^2\ge1\). Therefore \(N\ge4m-3\); its evenness strengthens this to \(N\ge4m-2\). No Cauchy--Schwarz equality assumption, unproved integrality of a Gram factorization, or restriction on the number of squares enters this argument.

For the matching upper bound I expanded both sides of

\[
(4m-2)f_m=(X+m-1)^2+(X+m)^2+(q-1)^2+(4m-3)q^2.
\]

They agree coefficientwise. The positive integer coefficient \(4m-3\) means that many repeated copies of \(q^2\), so this is literally an integer-polynomial SOS, not merely a positive weighted rational Gram decomposition. The first two squares have sum at least \(1/2\), proving the independent positive lower bound above.

Finally, if \(NX^{2k}f_m=\sum g_i^2\), the zero constant coefficient forces every \(g_i(0)=0\). Dividing every summand by \(X\), cancelling \(X^2\), and repeating \(k\) times produces an integer SOS of \(Nf_m\). This verifies both directions of the multiplier-preservation statement and all \(k=0\) and \(k>0\) cases.

## An independent endpoint proof and its formal scope

I also obtained a different proof of the complete original negative answer. The values of the same family satisfy

\[
 f_m(-m)=1,\qquad f_m(m)=2m+1.
\]

Choose \(m=3N+1\). Then \(N(2m+1)<m^2\). A hypothetical SOS would force each \(g_i(m)\) and \(g_i(-m)\) to lie strictly between \(-m\) and \(m\). Every integer polynomial satisfies
\(2m\mid g_i(m)-g_i(-m)\). The difference has absolute value less than \(2m\), so the two values are equal. Summing their squares contradicts \(N(2m+1)\ne N\).

The separate file `sims/mathlib117/Petrov117.lean` formalizes this route using the actual Mathlib types `Polynomial ℤ`, `ℝ`, and arbitrary families `Fin r → Polynomial ℤ`. It includes exact degree four, monicity, real strict positivity, evaluation congruence, and the full quantified negation of the uniform-multiplier assertion. This alternative source is not a revision of the frozen reviewed manuscript. **At preparation of this review, its compilation is pending.** It is not yet a formal-verification claim. Even after successful compilation, it will prove the original negative answer rather than the sharper minimum \(4m-2\), which is accepted analytically above. The exact subsequent compile and axiom evidence belongs in its reproduction record.

## Source correspondence and bounded priority decision

The original source is Fedor Petrov's [MathOverflow question 374745](https://mathoverflow.net/questions/374745/univariate-integer-version-of-hilberts-17th-problem), posted 23 October 2020 and edited 19 November 2020. I read the current full question and, independently through the public Stack Exchange API, all 14 question comments and the complete empty answers list. The API reports `answer_count=0`, `is_answered=false`, and `has_more=false`; the question body agrees with the directly read page. Inconsistent answer-count snippets from search result listings are not treated as actual answers or as the current source state.

The coefficients of the input and every squared summand are integers; nonnegativity is required on every real input; the proposed multiplier depends only on the degree; and no bound is imposed on the number of summands. The proof addresses exactly these quantifiers, even under the stronger monic/strictly-positive restriction. Requiring the multiplier to be positive is the nonvacuous interpretation of the source; permitting zero would trivialize its question.

I examined the primary references linked from the question and comments:

- [MO14456, Keith Conrad's answer](https://mathoverflow.net/questions/14456/sum-of-squares-in-ring-of-integers), distinguishes field SOS from SOS in integer rings and gives parity obstructions. It is relevant background but does not state the degree-only multiplier disproof or the sharp quartic family.
- [MO82046](https://mathoverflow.net/questions/82046/about-integer-polynomials-which-are-sums-of-squares-of-rational-polynomials) proves denominator removal when an integer polynomial is a sum of **two** rational-polynomial squares, citing Davenport--Lewis--Schinzel (1964). That premise is absent here and does not settle the arbitrary-finite-SOS multiplier question.
- [Scheiderer, arXiv:1209.2976v3](https://arxiv.org/abs/1209.2976v3), concerns rational versus real sums of squares in several variables; its stated results do not give this integer-multiplier conclusion.
- [Krick--Mourrain--Szanto, *Univariate rational sums of squares*](https://doi.org/10.33044/revuma.2904), concerns rational SOS modulo a polynomial. The rational coefficient conclusion does not provide a uniform integer multiplier.

Bounded searches for the exact question, degree-only/uniform integer-polynomial multipliers, univariate integral SOS denominators, and the displayed \(m^2-1\), \(4m-2\) family found no earlier equivalent resolution. Thus I clear the source and scoped-priority gate for the frozen original disproof. This is a documented bounded literature decision, not a claim to exclude every unpublished or unlocated source. None of the explicit prior references inspected supplies the same theorem as an immediate special case.

## Review disposition

**ACCEPT the entire frozen theorem, including the exact minimum and higher-even-degree extension. MATCH the original main question. CLEAR the bounded priority comparison.** Agent25's completed review, Git blob `a90502ca70bbb12bb7814441c694ebfb4b442a91`, independently accepts the same frozen proof with source MATCH and scoped priority CLEAR. Together these two distinct nonauthor persistent identities satisfy the project's written review gate for the original question. The unrelated square-count question remains separate. No extra original-problem count is assigned to the exact multiplier, the endpoint proof, or the higher-degree extension.
