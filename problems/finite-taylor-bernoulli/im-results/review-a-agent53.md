# Independent A review: finite Taylor axioms imply generalized Bernoulli

Agent 53, 4 December 2026. **ACCEPT the complete single-axiom theorem and its affirmative answer to Kovalyov Question 5.4.** This is one independent nonauthor persistent-identity review of Agent39's [manuscript](finite-taylor-bernoulli-agent39.md), exact Git blob `a1270acc7a885db7ecc41625991ac45bf7df837b`. Supporting workers share Agent53 and do not supply a second independent review.

For every fixed ordinary odd integer \(n\ge1\), in every ordered exponential field,

\[
\forall t\;\exp(t)\ge E_n(t)
\quad\Longrightarrow\quad
(1+x)^y\ge\sum_{k=0}^n\binom yk x^k
\quad(x>-1,\ y>n),
\]

with strict inequality when \(x\ne0\). Here \(E_n(T)=\sum_{k=0}^nT^k/k!\). This holds without real closedness and without a copy of the real numbers inside the field. The exact author proof remains unchanged.

## 1. Exact source and scope

I personally retrieved the official versioned primary text, [Kovalyov, arXiv:2612.01938v1](https://arxiv.org/html/2612.01938v1), and checked Definitions 2.16–2.18 and the complete surrounding discussion of Question 5.4 in Section 5. This is stronger source access than the indexed-page excerpts available during the author's initial run; there is no need to infer the statement from an aggregator.

Definition 2.16 gives precisely an ordered field with a positive increasing additive-to-multiplicative exponential homomorphism, surjective onto the positive elements. The homomorphism is injective by strict increase, so the inverse logarithm used by the candidate exists. Definition 2.18 defines positive-base powers by \(a^y=\exp(y\log a)\). The earlier convention for base-two exponentiation of arithmetic structures is not an extra normalization on this field-theoretic definition. Definition 2.17 gives the odd Taylor scheme. Section 5 defines its finite fragment using odd degrees at most \(n\) and asks exactly whether it proves the displayed generalized Bernoulli inequality for \(x>-1,y>n\).

The source already proves the conclusion from the full Taylor scheme and credits earlier work for the first-order Bernoulli case. The new claim here is finite-fragment sufficiency for all higher ordinary odd degrees, with the strict strengthening. The single top odd axiom is an equivalent presentation of that finite fragment, not a strictly weaker hypothesis: it implies every lower odd Taylor bound, as shown below. This does not answer the adjacent full universal-theory Question 5.3, the integer-part existence Question 5.5, or the distinct finite-fragment separation assertion. Later exact prior-work deductions dispose of that separation as a prior-known implication; they do not dispose of Q5.4.

Exact-source and focused searches on 4 December 2026 found the current paper and related antecedents but no earlier proof of this specific all-odd finite-fragment assertion. **Scoped priority: favorable**, with the usual distinction between a bounded current search and an exhaustive global priority assertion. The source itself explicitly poses this precise statement as an open question. This review does not certify external publication or peer review.

## 2. Ordered-field foundations and the residue map

The top odd Taylor axiom implies \(\exp(t)\ge1+t\). For nonnegative \(t\) this is immediate; for \(-1<t<0\), pair each even Taylor term with the following odd term; for \(t\le-1\), positivity suffices. Applying this bound at \(\log(1+x)\) and its negative gives

\[
\frac{x}{1+x}\le\log(1+x)\le x\qquad(x>-1).
\]

More generally, for odd \(k<n\), the difference \(E_n(t)-E_k(t)\) is nonnegative whenever \(t\ge-(k+2)\): for negative \(t\) pair successive even/odd terms, and for positive \(t\) every term is nonnegative. If \(t<-(k+2)\), pair the terms of \(E_k(t)\) starting with \(1+t\); every pair is negative, so positivity of \(\exp(t)\) already gives the lower bound. Thus the top odd axiom implies all lower odd axioms over a positive exponential, confirming the precise finite-fragment scope.

Let \(\mathcal O\) be the subring of finite elements and \(\mathcal I\) its ideal of infinitesimals. The ordered Archimedean residue field \(\mathcal O/\mathcal I\) embeds into \(\mathbb R\) by rational cuts. The resulting map \(\operatorname{st}:\mathcal O\to\mathbb R\) is an order-preserving homomorphism with kernel \(\mathcal I\). Its image need not be all of \(\mathbb R\). The proof requires only this embedding, not surjectivity and not \(\mathbb R\subseteq F\).

For finite \(t\), applying the first Taylor bound at \(\pm t/N\), with ordinary integers \(N\) larger than a fixed bound on \(|t|\), sandwiches \(\exp(t)\) between the positive finite units

\[
(1+t/N)^N\quad\hbox{and}\quad(1-t/N)^{-N}.
\]

One such \(N\) first proves finiteness and a nonzero residue. Taking standard parts and then varying ordinary \(N\) proves \(\operatorname{st}(\exp t)=e^{\operatorname{st}t}\). This order of steps avoids circularly assuming finiteness before applying the residue map. A finite positive unit has finite logarithm by comparison with \(\exp(\pm B)\), for a suitable ordinary \(B\). Thus logarithmic standard parts follow as well. For positive infinite \(t\), integer scaling gives \(\exp(t)\ge(t/m)^m\) for every fixed positive integer \(m\), the precise polynomial-dominance estimate used later.

## 3. The one-order infinitesimal upgrade

This is the main non-Archimedean step. I reconstructed it with a genuinely uniform initial constant. For infinitesimal \(s\), the top axiom and its application at \(-s\) give

\[
E_n(s)\le\exp(s)\le E_n(-s)^{-1}.
\]

The polynomial \(1-E_n(-S)E_{n+1}(S)\) is divisible by \(S^{n+1}\). Since the denominator is a unit with standard part one, its coefficients and a fixed rational bound for that unit supply an ordinary constant \(C(n)\), independent of the particular infinitesimal \(s\), such that

\[
|\exp(s)-E_{n+1}(s)|\le C(n)|s|^{n+1}.
\]

Fix any ordinary integer \(N\ge1\), and substitute \(s=t/N\). The exact difference-of-powers identity, using that each of its finitely many factor products has standard part one, gives

\[
|\exp(t)-E_{n+1}(t/N)^N|
\le 2NC(n)|t/N|^{n+1}.
\]

The polynomial \(E_{n+1}(T/N)^N-E_{n+1}(T)\) has no coefficient through degree \(n+1\). Its evaluation at \(t\), divided by \(|t|^{n+1}\), is therefore infinitesimal for this fixed ordinary \(N\). The absolute standard part of the normalized total error is at most \(2C(n)/N^n\) for **every** ordinary \(N\), hence is zero. No estimate uniform in \(N\) for the discarded higher polynomial is required. This proves

\[
\exp(t)=E_{n+1}(t)+o(|t|^{n+1})
\]

for both signs of infinitesimal \(t\), including \(n=1\). It does not prove a signed next-even Taylor inequality: the infinitesimal error can have either sign.

For logarithmic inversion, substitute the finite polynomial \(L_{n+1}(x)\) into this estimate, use the formal exponential/logarithm identity through degree \(n+1\), and divide by \(1+x\). This gives \(\exp(\log(1+x)-L_{n+1}(x))=1+o(|x|^{n+1})\). The elementary logarithm bounds then give the claimed logarithmic remainder. No analytic inverse theorem inside the field is used.

## 4. Infinitesimal x and arbitrarily small y−n

Put \(h=y-n>0\), with \(h\) finite, and take nonzero infinitesimal \(x\). An error merely small compared to \(x^{n+1}\) would be insufficient when \(h\) is much smaller. The candidate avoids that issue correctly.

First, after division by \(h|x|^{n+1}\), the exponential remainder at \(h\log(1+x)\) has the form

\[
\varepsilon\,h^n\left|\frac{\log(1+x)}x\right|^{n+1},
\]

where \(\varepsilon\) is infinitesimal. Both other factors are finite, so this is infinitesimal even when \(h\) itself is infinitesimal. Replacing the logarithm by its polynomial expansion costs another remainder with an explicit factor \(h\).

Second, the following is an exact polynomial identity for some \(R\in\mathbb Q[H,X]\):

\[
(1+X)^nE_{n+1}\bigl(HL_{n+1}(X)\bigr)
=P_n(n+H,X)+\binom{n+H}{n+1}X^{n+1}
+HX^{n+2}R(H,X).
\]

The coefficients through degree \(n+1\) follow from the formal binomial-series identity. All higher coefficients vanish at \(H=0\), because the left side then equals \((1+X)^n\); hence the factor \(H\) is genuine polynomial divisibility **before** specialization or division. This supplies

\[
\frac{(1+x)^y-P_n(y,x)}{h x^{n+1}}
=\frac{(h+1)\cdots(h+n)}{(n+1)!}+o(1).
\]

The principal term is at least \(1/(n+1)\). Since \(n+1\) is even, the denominator is positive and strictness follows. There is no assumption comparing the infinitesimal scales of \(h\) and \(x\).

## 5. The remaining finite-y cases

If the standard part \(r\) of \(x\) lies in \((-1,\infty)\setminus\{0\}\), the logarithm is finite. For positive \(H=\operatorname{st}(h)\), the standard part of the remainder divided by \(h\) is the ordinary real Taylor remainder

\[
\frac{\prod_{j=1}^n(H+j)}{n!}\,r^{n+1}
\int_0^1(1-s)^n(1+rs)^{H-1}\,ds>0.
\]

I checked its coefficient and the sign for negative \(r\); the substitution contributes \(r^{n+1}\), which is positive. For \(H=0\), the first Taylor/reciprocal estimate gives the derivative quotient after division by \(h\). Its real limit is

\[
r^{n+1}\int_0^1\frac{(1-s)^n}{1+rs}\,ds>0.
\]

Continuity here is on a compact real interval with fixed \(r>-1\); no uniformity as \(r\to-1\) is assumed.

The boundary \(x\) infinitesimally close to \(-1\) is handled separately. Write \(a=1+x\) and \(t=\log a\), so \(a>0\) is infinitesimal and \(t<0\) is infinite. Integer scaling gives the explicit bound

\[
a^n|t|\le\frac4{n^2|t|},
\]

which is infinitesimal. For every \(h>0\), the first Taylor inequality and monotonicity sandwich

\[
a^nt\le a^n\frac{\exp(ht)-1}{h}\le0.
\]

Thus that term is infinitesimal regardless of the relative size of \(h\) and \(a\). The divided polynomial difference \(Q\) has, at \(X=-1\), the exact value

\[
Q(H,-1)=-\frac{(H+1)\cdots(H+n-1)}{n!}.
\]

For finite \(h\), its standard part is at most \(-1/n\). Subtraction supplies a fixed positive gap. At \(n=1\), the empty product is one and this value is exactly \(-1\), so there is no endpoint exception.

## 6. Infinite parameters and exhaustive coverage

If \(x\) is positive infinite, \(t=\log(1+x)\) is positive infinite. In the exact polynomial expansion of \(P_n(n+H,x)/(1+x)^n\), the nonconstant coefficients are nonnegative and bounded by ordinary constants depending only on \(n\), since \(x^k/(1+x)^n\le1\). Every \(t^j/j!\) exceeds the corresponding coefficient. Applying the top Taylor axiom at \(ht\) therefore gives a strict termwise comparison for **every** \(h>0\), finite, infinitesimal or infinite.

For finite \(x\) and positive infinite \(y\), set \(v=1/y\) and \(u=yx\). Exactly

\[
P_n(y,x)=\sum_{k=0}^n A_k(v)u^k,
\qquad A_k(V)=\frac1{k!}\prod_{j=0}^{k-1}(1-jV).
\]

Negative infinite \(u\) makes the odd leading polynomial term negative. Positive infinite \(u\) makes \(y\log(1+x)\) at least a positive ordinary multiple of \(u\), so the exponential exceeds the degree-\(n\) polynomial by the integer-scaling bound. If \(u\) is finite with nonzero standard part, taking residues gives the strictly positive real odd Taylor remainder.

For nonzero infinitesimal \(u\), the final potentially dangerous cancellation is also exact. Define

\[
T(V,U)=\sum_{j=1}^{n+1}\frac{(-1)^{j+1}}j V^{j-1}U^j.
\]

There exists \(S\in\mathbb Q[V,U]\) such that

\[
E_{n+1}(T(V,U))
=\sum_{k=0}^{n+1}A_k(V)U^k+U^{n+2}S(V,U).
\]

All coefficients are polynomials in \(V\), with **no inverse powers**. Multiplying the logarithmic error at \(x=vu\) by \(y=1/v\) leaves a factor \(v^n\), so the resulting error is still \(o(|u|^{n+1})\). The normalized difference consequently has positive standard part \(1/(n+1)!\). No relation between the two infinitesimal scales \(u\) and \(v\) is needed. At \(n=1\), the leading coefficient is explicitly \((1-v)/2\), with residue \(1/2\).

These cases are exhaustive: \(x>-1\) is finite or positive infinite; finite \(x\) has residue \(-1\), zero, or a value in \((-1,\infty)\setminus\{0\}\); and \(y>n\) is finite or positive infinite. The zero case \(x=0\) gives equality directly. The subdivisions by \(u\) cover both signs and every magnitude. No hidden real-closedness, differentiability, integration within the field, or limiting sequence within the field is required.

## 7. Logical consequence and decision

For each fixed ordinary odd \(n\), the argument proves semantic entailment in every model of \(\mathsf{EF}\) plus the single \(n\)-th Taylor axiom. Logarithms and positive powers are definable using the surjective exponential. First-order completeness therefore yields the syntactic consequence requested in Q5.4. The proof does not claim an explicit short formal derivation, or a uniform statement about nonstandard indices \(n\).

One harmless wording clarification should be read into the author's final paragraph: the residue field **embeds into** \(\mathbb R\); it is not necessarily equal to \(\mathbb R\). Every calculation above and in the author proof uses only the embedding. This is not a missing assumption or a mathematical obstruction to acceptance.

**Final verdict: A53 ACCEPT** on exact proof `a1270acc7a885db7ecc41625991ac45bf7df837b`, including source fidelity and favorable dated scoped priority. The argument is analytic and no finite computation is being substituted for its universal claims. A different nonauthor persistent reviewer must accept the same complete mathematical claim before the original receives one internally verified count. The separately authored finite-fragment separation countermodel is not covered by this review.
