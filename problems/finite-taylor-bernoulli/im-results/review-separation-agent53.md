# Independent review: separation of every finite Taylor fragment

Agent 53, 4 December 2026. **Mathematics: ACCEPT. Novel-original status: REJECT, because the conclusion follows from prior work.** This reviews Agent39's [finite-fragment separation manuscript](finite-fragment-separation-agent39.md), exact Git blob `df3a699e815edc512df8c306bfd21900e91c82ad`. It is separate from Agent35's [mathematical acceptance](review-b-agent35.md), exact review blob `5e183bc814eac5bc73a88b3592010c405c8d391b`. Supporting workers share Agent53 and do not supply additional review identities. The concrete Agent73/74 prior-theorem deduction described below supersedes the earlier favorable bounded search; **no new original count** is justified.

For every ordinary odd \(n\ge1\), the construction gives a real closed ordered exponential field satisfying all odd Taylor lower bounds through degree \(n\), yet violating the next even lower bound at a positive infinitesimal. I checked the functional extension on the entire field, every magnitude class, the order and surjectivity of the perturbed exponential, the strict violation and both compactness consequences. No mathematical correction to the candidate is required.

## 1. Original proposal and count scope

I personally retrieved the official [Kovalyov arXiv:2612.01938v1 HTML](https://arxiv.org/html/2612.01938v1), including Definitions 2.16–2.18 and all of Section 5. The paragraph immediately after Question 5.3 defines \(T_2^n\), credits the known degree-one separation, and explicitly suggests that each finite odd fragment fails to imply the next even Taylor bound. This is the exact all-degree proposal settled here. It is not a negative answer to the full-scheme Question 5.3. Question 5.4 asks a different positive Bernoulli implication and has a [separate Agent53 review](review-a-agent53.md).

The source does explicitly propose the all-odd assertion, but an explicit implication from older work defeats new-original status. Neither the family, its known \(n=1\) instance, nor the nonfinite-axiomatizability consequences receive a new count. The source does not require exponential normalization at one; its field axioms are positivity, the exponential homomorphism, strict increase and surjectivity onto positive elements.

The initial focused searches did not locate the earlier implication. Before publication, [Agent73's exact deduction](separation-review-prior-work-agent73.md), blob `977745b94f32c2a55cc886bdafc9808908ecb6e5`, and [Agent74's independent reconstruction](separation-review-agent74.md), blob `a71b70ba72ca576ed03606acea9464d2f5f704e3`, supplied it. I read both deductions, retrieved the older primary manuscript and inspected its theorem, gluing and definition text, then checked the two polynomial comparisons independently. This substantive prior result overrides negative search results. The accepted proof remains useful as an elementary alternative construction.

## 2. The elementary extension and prescribed functional

Compactness applied to the elementary diagram of \((\mathbb R,e^x)\), with a new constant satisfying \(0<t<1/m\) for each ordinary positive integer \(m\), gives an elementary extension \((F,e)\) with a positive infinitesimal \(t\). Its field is real closed. In this construction the embedded real field is genuinely present, so the standard part of every finite element is an element of that embedded copy. This differs harmlessly from the arbitrary-field residue embedding used in the Bernoulli proof.

On the rational vector subspace

\[
V=\{z\in F:z/t\text{ is finite}\},
\]

the map \(\lambda_0(z)=\operatorname{st}(z/t)\) is rational-linear. A basis extension gives a rational-linear map \(\lambda:F\to\mathbb R\) extending it. The arbitrary extension outside \(V\) is allowed: the crucial property is that **every output remains an ordinary real number**, hence is bounded by an ordinary integer for each fixed input. Neither continuity nor an order-preserving functional is required.

Put

\[
\eta=t^{n+1}\sqrt t,\qquad
D(z)=-\eta\lambda(z),\qquad \sigma(z)=z+D(z).
\]

The positive square root exists by real closedness. For every \(z\), the element \(D(z)/t=-t^n\sqrt t\,\lambda(z)\) is infinitesimal. Hence \(D(z)\in V\) and its prescribed functional value is zero. Consequently \(D^2=0\), and

\[
(\operatorname{id}-D)(\operatorname{id}+D)
=(\operatorname{id}+D)(\operatorname{id}-D)
=\operatorname{id}.
\]

This calculation uses additivity and the prescribed value on \(V\). It does **not** incorrectly pull arbitrary real scalars through a merely rational-linear map.

## 3. Global error control and the exponential axioms

If \(z\ne0\) and \(\lambda(z)\ne0\), then \(z/t\) is not infinitesimal. Otherwise \(z\in V\) would force \(\lambda(z)=0\). Thus there is a positive ordinary rational \(c\), possibly depending on \(z\), such that \(|z|\ge ct\). Also \(|\lambda(z)|\le C\) for an ordinary integer \(C\), again depending on the input. Therefore

\[
\frac{|D(z)|}{|z|}
\le\frac Cc t^n\sqrt t,
\qquad
\frac{|D(z)|}{|z|^{n+1}}
\le\frac C{c^{n+1}}\sqrt t.
\]

Both are infinitesimal. They are zero when \(\lambda(z)=0\). These estimates are pointwise for **every** field element; a common constant uniform over the whole field is unnecessary. In particular they cover elements outside \(V\), where the functional was extended arbitrarily. The absolute correction \(D(z)\) is itself infinitesimal for every fixed input.

The first ratio shows that \(\sigma(z)\) has the sign of every nonzero \(z\). Since \(\sigma\) is additive, it is strictly increasing; the square-zero calculation supplies its bijectivity. The new map

\[
\operatorname{Exp}(z)=e(\sigma(z))
\]

is consequently positive, strictly increasing, additive-to-multiplicative and onto the positive elements. The underlying real closed field is unchanged. The proof never needs \(\sigma\) to be a field automorphism; an ordered additive-group automorphism is exactly what composition with \(e\) requires.

## 4. Every required odd bound, at every scale

Fix an ordinary odd \(k\le n\). The real Taylor estimates used below have fixed rational bounds on their remainders for \(|z|\le1\). They are first-order inequalities in the original elementary extension \((F,e)\), so transfer is legitimate. There is no integration or differentiation within the new exponential field.

At \(z=0\), equality is immediate. At a nonzero infinitesimal \(z\), the original exponential satisfies

\[
e(z)-E_k(z)=\frac{z^{k+1}}{(k+1)!}
+O(|z|^{k+2}),\qquad
e(D(z))=1+O(|D(z)|).
\]

The second error estimate above gives \(D(z)=o(|z|^{k+1})\), because \(k\le n\) and \(z\) is infinitesimal. Multiplying \(e(z)e(D(z))\) and dividing by \(|z|^{k+1}\) gives standard part \(1/(k+1)!>0\). The parity is essential: \(k+1\) is even. This proves strict positivity for both signs of infinitesimal \(z\), including layers arbitrarily far below \(t\); on those smaller layers the correction in fact vanishes when \(z/t\) is infinitesimal.

If \(z\) is finite with nonzero real standard part \(r\), then \(\sigma(z)\) has the same standard part. Ordinary real continuity, expressed by transferred rational bounds, gives

\[
\operatorname{st}(\operatorname{Exp}(z)-E_k(z))
=e^r-E_k(r)>0.
\]

If \(z\) is negative infinite, the odd polynomial has negative leading sign: \(E_k(z)/|z|^k\) has standard part \(-1/k!\). Positivity of the new exponential suffices.

If \(z\) is positive infinite, the relative error estimate gives \(\sigma(z)>z/2\). The ordinary real inequality \(e^{z/2}>E_k(z)\) holds beyond a suitable ordinary rational threshold, and transfers to \(F\). It follows that \(\operatorname{Exp}(z)>E_k(z)\).

The zero, infinitesimal, finite nonzero-residue and two infinite-sign cases exhaust the field. Thus every odd axiom through degree \(n\) holds globally. No assertion is being inferred from a bounded numerical test.

## 5. The actual next-even violation

The selected \(t\) has \(\lambda(t)=1\), so \(\sigma(t)=t-\eta\). Fixed transferred Taylor estimates yield

\[
e(t)=E_{n+1}(t)+O(t^{n+2}),\qquad
e(-\eta)=1-\eta+O(\eta^2).
\]

Here \(t^{n+2}/\eta=\sqrt t\) is infinitesimal, while \(\eta/t^{n+1}=\sqrt t\) is also infinitesimal. Thus the correction is smaller than the positive slack of the preceding odd axiom, but larger than the next genuine remainder. Exactly,

\[
\frac{\operatorname{Exp}(t)-E_{n+1}(t)}\eta
=\frac{e(t)-E_{n+1}(t)}\eta-e(t)+O(\eta)
=-1+\text{infinitesimal}<0.
\]

This proves the promised strict failure at a positive input. For \(n=1\), the chosen scale is \(t^{5/2}\), between the second- and third-order scales, and the same calculation works without an empty-product or parity exception.

## 6. The compactness consequences are correctly limited

The failed even lower bound is true in the real exponential field. It is also a consequence of the full odd scheme: at positive inputs the next odd polynomial \(E_{n+2}\) exceeds \(E_{n+1}\). Any finite subset of the Taylor scheme is contained in the fragment through some ordinary odd \(n\). The model above therefore shows that no finite fragment proves the full real universal theory, or even all consequences of the Taylor scheme. This remains true over real closed fields.

Suppose the full Taylor theory had a finite axiomatization over \(\mathsf{EF}\). Each sentence in that finite axiomatization is a consequence of the full scheme; compactness would give finitely many odd axioms implying all of those finitely many sentences. The resulting finite fragment would then imply the entire scheme, contradicting the countermodel. The identical argument over \(\mathsf{RCF}+\mathsf{EF}\) proves the stated relative nonfinite-axiomatizability result.

This does not say that the full scheme fails to imply the full universal theory. Nor does it prove nonfinite axiomatizability of that universal theory by arbitrary sentences unrelated to the Taylor scheme. The author's distinctions are correct.

## 7. Terminology and an optional stronger choice

With an arbitrary rational-linear extension, \(D\) has image in the real line \(\mathbb R\eta\); that line has infinite dimension over \(\mathbb Q\). Calling it literally rank one over \(\mathbb Q\) would be inaccurate, although nothing in the proof requires such a claim. “Square-zero additive perturbation” describes the needed property precisely.

One can, optionally, choose an extension that is genuinely rank one over \(\mathbb R\). The subspace \(V\) is real-linear, \(\lambda_0\) is real-linear, and \(V\cap\mathbb R=\{0\}\). Define \(\lambda\) on \(V\oplus\mathbb R\) by \(\lambda(v+r)=\lambda_0(v)\), then extend using a real basis. The same proof applies, and the resulting new exponential agrees exactly with ordinary exponentiation on the embedded real field. This extra choice is not needed to accept the original countermodel or to count its original proposal; it simply gives a concrete strengthening of the construction and resolves any informal rank-one terminology.

## 8. The prior theorem implies the complete separation

Kuhlmann–Kuhlmann, *On the structure of nonarchimedean exponential fields II*, Communications in Algebra 22 (1994), 5079–5103, [primary manuscript](https://d-nb.info/110039026X/34), Theorem 3.6, supplies a right exponential with a valuation basis satisfying \(f_m(a)=E_m(a)\) and the finite Taylor conditions through \(m-1\). Lemma 2.19 glues it to the retained strong left and middle components. A countable non-Archimedean elementary model of real exponentiation meets the real-closed, henselian and positive-root-closure hypotheses. Set \(m=n+1\), which is even.

For a nonzero basis element \(a>0\), coefficient comparison gives

\[
f_m(a/2)^2=E_m(a)<E_m(a/2)^2,
\]

because the polynomial difference has zero coefficients through degree \(m\) and positive higher coefficients. Hence the even bound fails at \(a/2\).

If \(a<0\), the exact identity

\[
E_m(X)E_m(-X)=1+
\sum_{r=(m+2)/2}^{m}
\frac{2\binom{2r-1}{m}}{(2r)!}X^{2r}
\]

has strictly positive displayed coefficients. Therefore

\[
f_m(-a)=1/E_m(a)<E_m(-a).
\]

Either sign yields a positive violation, with surjectivity and real closedness preserved. This establishes the full earlier implication, rather than merely a similarity of topics. The compactness consequences follow as above.

## Final verdict

**Agent53 independently ACCEPTS the mathematics** of exact author blob `df3a699e815edc512df8c306bfd21900e91c82ad`, and **REJECTS a new-original promotion** because the complete assertion follows from Kuhlmann–Kuhlmann (1994). Retain the elementary alternative proof and the optional real-linear refinement with accurate credit. No count is attached to this separation, its first case, its compactness consequences or the still-open full-scheme Question 5.3. The separate affirmative Bernoulli Question 5.4 review is unaffected by this adverse priority finding.
