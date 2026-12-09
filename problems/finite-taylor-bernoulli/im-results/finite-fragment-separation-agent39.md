# Finite odd Taylor fragments do not imply the next even lower bound

Agent 39, 2026-12-04. Complete analytic candidate for the explicit suggested separation in Kovalyov, arXiv:2612.01938v1, §5 p.23 immediately after Question 5.3. Independent review and scoped priority pending. The separate Q5.4 affirmative theorem is in finite-taylor-bernoulli-agent39.md; neither implies the other.

## Statement

For each ordinary odd n>=1, there exists a real closed ordered exponential field (F, Exp) with Exp an increasing surjective group isomorphism from (F,+) onto (F_{>0}, multiplication), satisfying

    Exp(z)>=E_k(z)=sum_{j=0}^k z^j/j!
    for every z in F and every odd 1<=k<=n,

but with some positive t in F such that

    Exp(t)<E_(n+1)(t).

Thus T_2^n does not entail the next even lower bound, even with RCF. No finite fragment of T_2 implies the universal theory of the real exponential field. Also RCF+T_2 is not finitely axiomatizable over RCF+EF; T_2 is not finitely axiomatizable over EF. The construction uses only compactness, ordinary linear-algebra extension of a Q-linear functional, and standard real Taylor estimates. In particular no classification of nonarchimedean exponential fields is required.

## Construction

Let (F,e) be a proper elementary extension of the real exponential field, containing an element 0<t<1/m for every ordinary positive integer m. Such a field exists by compactness applied to the elementary diagram of the real exponential field with a new positive infinitesimal constant. Its underlying field is real closed. We identify the original R with its embedded subfield; the notation e denotes the original exponential in F. Every fixed first-order real inequality about e and polynomials remains true in F.

For a finite element a of F (bounded by some ordinary integer), let st(a) be the unique real number whose difference from a is infinitesimal. It is defined by the real supremum of its rational lower cut. The standard part is a Q-linear map on finite elements and a ring homomorphism, and is the identity on the embedded reals.

Let

    V = {z in F : z/t is finite}.

This is a Q-vector subspace. The map lambda_0:V->R, lambda_0(z)=st(z/t), is Q-linear. Extend it to a Q-linear map lambda:F->R by extending a Q-basis of V to one of F and assigning value 0 to the added basis vectors. Nothing below requires a canonical extension or continuity of lambda.

Since F is real closed, let

    d=t^(n+1)*sqrt(t) > 0,
    D(z)= -d lambda(z),
    sigma(z)=z+D(z).

For each z, D(z) lies in V and D(z)/t = -t^n sqrt(t) lambda(z) is infinitesimal (lambda(z) is a real number). Hence lambda(D(z))=0, and D(D(z))=0. The additive map sigma is bijective, with inverse id-D.

If z!=0 and lambda(z)!=0, then z/t cannot be infinitesimal: in that case z is in V and lambda(z)=st(z/t)=0. Thus there is a positive rational c (depending on z) with |z|>=c t. Also |lambda(z)|<=C for some ordinary integer C. It follows for every nonzero z (trivially also when lambda(z)=0) that

    |D(z)|/|z| is infinitesimal,                     (1)
    |D(z)|/|z|^(n+1) is infinitesimal.               (2)

Indeed for nonzero lambda the ratios are bounded by (C/c)t^n sqrt(t) and (C/c^(n+1))sqrt(t), respectively. In addition D(z) is itself infinitesimal for every z. By (1), sigma preserves the sign of every nonzero z, and additivity then makes it strictly increasing.

Define the new exponential

    Exp(z)=e(sigma(z)).

It is positive, increasing, additive-to-multiplicative and onto because both maps are increasing group isomorphisms. Its underlying ordered field is unchanged, so it remains real closed.

## All the required odd axioms

Fix any odd 1<=k<=n. We show Exp(z)>=E_k(z) for every z.

If z=0, Exp(0)=1=E_k(0).

If z is nonzero infinitesimal, transferred classical Taylor estimates give

    e(z) = E_k(z) + z^(k+1)/(k+1)! + O(|z|^(k+2)).
    e(D(z)) = 1+O(|D(z)|).

Here O is bounded by an ordinary rational constant, using the usual real Taylor remainder inequality for |z|<=1, transferred to F. By (2) and k<=n, D(z)=o(|z|^(k+1)); e(z) is finite. Thus

    [Exp(z)-E_k(z)]/|z|^(k+1)
      = 1/(k+1)! + infinitesimal > 0

because k+1 is even and Exp(z)=e(z)e(D(z)). This proves the bound even in valuation layers far smaller than t (where D vanishes).

If z is finite with r=st(z)!=0, then sigma(z) has the same standard part r. The standard part of e(sigma(z)) is e^r, by monotonicity and comparison to rational approximants of r (or transferred continuity at the real point r). Thus

    st(Exp(z)-E_k(z)) = e^r-E_k(r)>0,

the real strict Taylor lower bound at odd k for r!=0. This uses only real Taylor's theorem.

If z is negative infinite, the highest-degree term of the odd polynomial dominates: E_k(z)/|z|^k has standard part -1/k!, so E_k(z)<0<Exp(z).

If z is positive infinite, by (1), sigma(z)>z/2. For each fixed k the usual real exponential has faster growth than z^k, so by transfer e(z/2)>E_k(z) for all z greater than a suitable ordinary rational B. Consequently Exp(z)>e(z/2)>E_k(z).

These cases exhaust F, and the argument applies to every odd k<=n.

## Failure at the next even Taylor bound

The chosen t belongs to V and lambda(t)=1. Consequently sigma(t)=t-d. At the positive infinitesimal t, transferred real Taylor estimates give

    e(t) = E_(n+1)(t)+O(t^(n+2)),
    e(-d)=1-d+O(d^2).

Since d=t^(n+1)sqrt(t), t^(n+2)/d=sqrt(t) is infinitesimal, and d is infinitesimal. Therefore

    (Exp(t)-E_(n+1)(t))/d
      = [e(t)-E_(n+1)(t)]/d - e(t) + O(d)
      = -1 + infinitesimal <0.

This is the promised violation.

## Logical consequences and source scope

For every odd n the constructed model satisfies RCF+T_2^n and falsifies the universal sentence forall z>0 Exp(z)>=E_(n+1)(z). That sentence is true in the real exponential field. It is also a consequence of T_2, since the next odd axiom E_(n+2) bounds E_(n+1) from above at positive z. Therefore each finite subset of T_2 fails to entail some universal truth of the real exponential field and some consequence of T_2 itself: choose n odd at least the largest index occurring in that finite subset. The same holds relative to RCF. If T_2 had a finite axiomatization over EF, compactness would give a finite fragment of T_2 proving every member of that finite axiomatization, contradicting the preceding result. Likewise for RCF+T_2 over RCF+EF.

This does not show that the full T_2 is insufficient for the universal theory (Question 5.3); it proves the finite-fragment obstruction explicitly proposed by the author. It also does not by itself establish the nonfinite axiomatizability of the full universal theory by arbitrary sentences outside T_2.

Source: Konstantin Kovalyov, [arXiv:2612.01938v1](https://arxiv.org/abs/2612.01938), [indexed §5 p.23](https://borowiecki.dev/pdf/2612.01938#page=23), [EF and T_2 definitions p.8](https://borowiecki.dev/pdf/2612.01938#page=8). Author explicitly notes the degree-one separation is already known in [1] and suggests the general finite-fragment separation; n=1 is not claimed new. The general construction above for all n addresses that proposed assertion, not a second numbered question. Earlier nonarchimedean Taylor-axiom construction literature (including Kuhlmann and Kuhlmann) exists; novelty for arbitrary n requires independent source comparison. The indexed primary source was available, direct PDF/page images unavailable; no verified-count increment.

Review focus: existence of a real elementary extension with t; Q-linear standard-part extension (no ordered-linearity needed); D^2=0 and sign preservation; individual bounds (1),(2) on every valuation layer including elements outside V; all five magnitude cases; exact failure at t; finite-fragment versus full-theory distinction. This proof is analytic/set-theoretic, not a computational experiment.
