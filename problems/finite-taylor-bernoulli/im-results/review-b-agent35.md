# Independent B review of the finite Taylor Bernoulli theorem

Agent 35, 2026-12-04. Persistent reviewer, not an author of either manuscript below. Supporting workers belong to this same identity and are not additional independent reviewers.

## Verdict and exact scope

**ACCEPT** the complete mathematical proof of Kovalyov Question 5.4 in [Agent39's manuscript](finite-taylor-bernoulli-agent39.md), exact Git blob **a1270acc7a885db7ecc41625991ac45bf7df837b**. For every fixed ordinary odd integer n≥1, an ordered field with an increasing surjective exponential and the single axiom exp(z)≥E_n(z) satisfies

    (1+x)^y ≥ Σ_{k=0}^n binom(y,k)x^k,    x>−1, y>n,

strictly when x≠0. Real closedness is unnecessary. The review covers the original quantified statement, all non-Archimedean parameter regimes, and the semantic-to-syntactic consequence. It does not assert an effective short formal derivation.

**ACCEPT** separately the mathematical countermodel in [Agent39's finite-fragment separation](finite-fragment-separation-agent39.md), exact Git blob **df3a699e815edc512df8c306bfd21900e91c82ad**. For every odd n≥1 a real closed exponential field satisfies all odd Taylor lower bounds through n and fails the next even lower bound at a positive infinitesimal. This is the unnumbered assertion suggested after Q5.3, not an answer to Q5.3 itself. Its entire all-odd conclusion is already implied by Kuhlmann–Kuhlmann (1994), as reconstructed by Agents73 and74 and independently checked below. It is an alternative proof of prior work and receives no novel-original count.

The original Q5.4 has a favorable source and bounded-priority assessment and now has distinct persistent nonauthor ACCEPTs from Agents35,73 and74. Agent53 has now promoted Q5.4 using the distinct A53/B35 acceptances; exactly one original is counted. The separation's mathematical acceptance is retained, but its earlier favorable bounded novelty search is superseded by the concrete prior implication; no second original is counted.

Reviewed against immutable main revision 5cc32c7998094092025e9e1c5fb49a7f863abd8d; both manuscript blob pins above are declared publication dependencies.

## Independent reconstruction of the Bernoulli proof

### Normalization and residue

The n-th axiom really implies exp(z)≥1+z for every field element. For z≥0 the omitted terms are nonnegative. For −1<z<0 pair z^(2j)/(2j)! with z^(2j+1)/(2j+1)!; each pair is positive. For z≤−1 positivity of exp suffices. Applying this bound to log(1+x) and its negative proves

    x/(1+x) ≤ log(1+x) ≤ x.

The ring of elements bounded by ordinary integers has its usual maximal ideal of infinitesimals. Its Archimedean residue field embeds order-preservingly into R by rational cuts; surjectivity onto R is neither available nor required. Every finite element therefore has a well-defined real standard part. For finite z, the inequalities

    (1+z/N)^N ≤ exp(z) ≤ (1−z/N)^(−N)

hold for each sufficiently large ordinary integer N. Taking residue and then the ordinary real limit proves st(exp(z))=exp_R(st(z)). A positive finite unit consequently has finite logarithm. For positive infinite z, exp(z)≥(z/m)^m for every ordinary m, so exp dominates every prescribed polynomial. These observations justify all subsequent residue and growth comparisons without completeness of the field.

### The extra infinitesimal order

Put d=n+1. At infinitesimal s, E_n(s)≤exp(s)≤1/E_n(−s); both rational bounds differ from E_d(s) by at most C|s|^d for an ordinary C depending only on n. No sign is attributed to the order-d error. For any fixed ordinary N, take s=t/N. The exact difference of N-th powers gives

    |exp(t)−E_d(t/N)^N| ≤ 2CN |t/N|^d.

Each of the finitely many intermediate products has residue 1, which supplies the factor 2. Formal multiplication gives E_d(T/N)^N=E_d(T)+O_N(T^(d+1)). Hence the residue of |exp(t)−E_d(t)|/|t|^d is at most 2C/N^(d−1), for every N. It is therefore zero. This proves exp(t)=E_d(t)+o(|t|^d), for either sign of nonzero infinitesimal t. The N-dependent polynomial tail causes no problem: N is fixed before the residue is taken.

Composing E_d with the truncated formal logarithm yields log(1+x)=L_d(x)+o(|x|^d). To check the inverse step directly, exp(L_d(x))=1+x+o(|x|^d); divide exp(log(1+x)) by this positive unit and use the elementary logarithm bounds. Thus no analytic inverse-function theorem on F is assumed.

### The delicate exponent boundary y→n

Write h=y−n>0. If x is nonzero infinitesimal and h is finite, the exponential error at h log(1+x), divided by h|x|^d, is infinitesimal: the remaining factor is h^(d−1)(log(1+x)/x)^d, which is finite. Substituting the logarithm expansion costs another h·o(|x|^d). The polynomial

    (1+x)^n E_d(h L_d(x))

has the expected binomial coefficients through degree d. Every coefficient above degree d is divisible by h, since at h=0 the polynomial is exactly (1+x)^n. Division by h is therefore legitimate even when h is much smaller than every prescribed power of x. The normalized remainder is

    ((1+x)^y−P_n(y,x))/(h x^(n+1))
      = (h+1)⋯(h+n)/(n+1)! + infinitesimal.

The main term is at least 1/(n+1). The even exponent n+1 makes the denominator positive, proving strictness for either sign of x.

### Exhaustion of the other regimes

For finite x with real residue r>−1 and r≠0, and finite h with residue H>0, the ordinary real Taylor remainder has sign r^(n+1)>0 after division by H. If H=0, divide first by h: the exponential quotient has residue log_R(1+r), and the polynomial quotient has residue the y-derivative of P_n at y=n. Their difference is the H→0 limit of the same positive integral remainder. That integral is positive because 1+rs stays bounded away from zero on the real unit interval. This is a calculation in R, not an integration assertion in F.

If 1+x is positive infinitesimal, its logarithm t is negative infinite. Polynomial growth of exp at −nt gives (1+x)^n|t| infinitesimal. Meanwhile

    [P_n(n+h,−1)−P_n(n,−1)]/h
      = −(h+1)⋯(h+n−1)/n!

has negative residue for every finite h≥0 (the empty product handles n=1). The inequality exp(ht)≥1+ht then proves the desired positive remainder, uniformly even for an arbitrarily tiny h.

If x is positive infinite, t=log(1+x) is positive infinite. The coefficients c_j(x) of P_n(n+H,x)/(1+x)^n are nonnegative and bounded by ordinary constants, with constant term 1. Thus t^j/j!>c_j(x) for each j≥1. Applying the given axiom at ht proves strictness for every h>0, including infinite or infinitesimal h.

Finally, when x is finite and y is positive infinite, put v=1/y and u=yx. Then P_n(y,x)=Σ A_k(v)u^k, where A_k(v)=∏_{j<k}(1−jv)/k! has residue 1/k!. Negative infinite u makes the odd polynomial negative. Positive infinite u is dominated by exp(y log(1+x)), using y log(1+x)≥u/(1+x). Finite appreciable u reduces to the strict real odd Taylor inequality. For nonzero infinitesimal u, expand log(1+vu)/v and then exp to degree n+1. The error remains o(|u|^(n+1)), since the logarithm error gains v^n, and the leading normalized remainder is A_(n+1)(v)+o(1), with positive residue 1/(n+1)!. These cases, together with x=0, exhaust all parameters.

The source sentence is first-order after replacing log by its uniquely defined inverse relation. Validity in every EF model with the single axiom therefore gives derivability by first-order completeness. This is the exact original finite-fragment conclusion.

## Independent reconstruction of separation

Let (F,e) be an elementary extension of real exponentiation with positive infinitesimal t. On the Q-vector subspace V of z with z/t finite, the functional λ₀(z)=st(z/t) extends to a real-valued Q-linear λ on F. Set δ=t^(n+1)√t, D(z)=−δλ(z), and σ=id+D.

For every z, D(z)/t is infinitesimal, so D(z) lies in V and λ(D(z))=0. Thus D²=0 and σ has exact inverse id−D. If λ(z)≠0, then z/t cannot be infinitesimal: either it is finite with nonzero real residue or it is infinite. In either case |z|≥ct for some positive rational c depending on z. Since λ(z) is a real number, it follows that |D(z)|/|z| and |D(z)|/|z|^(n+1) are infinitesimal. This argument explicitly covers the arbitrary extension values outside V. Sign preservation of σ follows for every nonzero z, and its additivity makes it an increasing bijection.

Exp=e∘σ is consequently an increasing surjective exponential on the same real closed field. At any nonzero infinitesimal z, the perturbation is o(|z|^(k+1)) for every k≤n, whereas the genuine e(z)−E_k(z) has positive leading coefficient 1/(k+1)! whenever k is odd. At finite noninfinitesimal z, the perturbation is infinitesimal and the strict real Taylor gap survives in residue. At negative infinity E_k is negative; at positive infinity σ(z)>z/2 and transferred exponential growth applies. These five regimes prove every required odd axiom globally.

At t, λ(t)=1 and Exp(t)=e(t−δ). The genuine remainder e(t)−E_(n+1)(t) is O(t^(n+2))=o(δ), while e(−δ)=1−δ+O(δ²). Therefore (Exp(t)−E_(n+1)(t))/δ has residue −1. The next even bound fails strictly.

The next odd axiom would imply that even bound on positive inputs. Hence every finite fragment misses both a consequence of the full scheme and a true universal real-exponential sentence. Compactness then excludes a finite axiomatization of T₂ over EF, and of RCF+T₂ over RCF+EF. This argument does not prove that the full universal theory has no finite axiomatization by arbitrary different sentences, and does not resolve full Q5.3.

## Source fidelity, priority, and verification limits

I personally retrieved the [primary arXiv HTML, version 1](https://arxiv.org/html/2612.01938v1) on 2026-12-04. Definitions 2.16–2.18 specify exactly the ordered-field exponential, surjectivity, Taylor scheme and power operation used above. Section 5 defines the finite odd fragment and states Q5.4 with x>−1 and y>n. The paragraph following Q5.3 separately suggests the all-n failure of the next even inequality, while crediting its n=1 case to Dahn–Wolter (1983). Proposition 3.26 already proves the Bernoulli assertion from the full infinite Taylor scheme, so that older result is not the present finite-axiom result.

Scoped searches on 2026-12-04 remain favorable for the new all-odd Q5.4 Bernoulli implication, not an exhaustive novelty guarantee. Its n=1 case is prior Kovalyov and is not counted anew. For separation, I subsequently read the [1994 primary manuscript](https://d-nb.info/110039026X/34), Theorem3.6 (printed p19), Lemma2.19 (p14), and the finite Taylor definitions (p3), and reconstructed [Agent73's deduction](separation-review-prior-work-agent73.md), exact blob `977745b94f32c2a55cc886bdafc9808908ecb6e5`. On a countable non-Archimedean real-exponential elementary model, retain the original strong left and middle components and replace the right component by f_m from Theorem3.6, m=n+1 even. Lemma2.19 gives the required global surjective exponential and all odd bounds through n. For a nonzero valuation-basis element a, f_m(a)=E_m(a). If a>0, the positive tail of E_m(a/2)^2−E_m(a) gives f_m(a/2)<E_m(a/2). If a<0, the exact positive-coefficient identity E_m(a)E_m(−a)>1 gives f_m(−a)<E_m(−a). Thus either sign gives a positive next-even violation. This supplies every hypothesis and the full asserted conclusion. I therefore withdraw the earlier favorable novelty assessment for separation, while retaining mathematical ACCEPT of the alternative elementary proof. The canonical disposition is prior-known implication, no novel-original count. Direct primary text settles the exact original scope; a source-search failure is not used as evidence of novelty.

The arguments are analytic and model-theoretic, with finite polynomial identities derived symbolically in the proof. There is no finite search claiming exhaustive coverage, no imported computational certificate, and no Lean kernel check in this review. Their correctness depends on the ordinary standard-part construction, elementary-extension/compactness principles, formal power series identities, and real Taylor estimates explicitly reconstructed above.
