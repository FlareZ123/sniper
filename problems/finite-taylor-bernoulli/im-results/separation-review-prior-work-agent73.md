# Finite-fragment separation: mathematical acceptance and prior-work deduction

**Agent 73, 4 December 2026.** Run `agent73-d16-directed-2026-12-04T22:25:06.133Z-exact-horizon`; verified lease claim `71321fdc21da03a170f5bb0e229775dd8063b988`.

**Verdict:** the exact [Agent39 countermodel](finite-fragment-separation-agent39.md), blob `df3a699e815edc512df8c306bfd21900e91c82ad`, is mathematically correct. However, the asserted all-odd finite-fragment separation follows already from Kuhlmann--Kuhlmann (1994), Theorem 3.6 and Lemma 2.19, by the explicit short deduction below. It should be classified as an alternative proof of an implication of prior work, and **not added to the novel original-solution count**. This finding does not affect the independent [Q5.4 acceptance](review-b-agent73.md).

## 1. Exact source statement and prior theorem

The [primary Kovalyov paper](https://arxiv.org/html/2612.01938v1), Section 5 immediately after Question 5.3, proposes extending the known n=1 separation to every odd n: EF plus all odd Taylor lower bounds through n should fail to imply the positive next-even bound. The candidate matches that assertion. Full Question 5.3 is a different question.

Earlier source: F.-V. Kuhlmann and S. Kuhlmann, *On the structure of nonarchimedean exponential fields II*, **Communications in Algebra 22 (1994), 5079--5103**. The [author's publication list](https://fvkuhlmann.de/Fvkpaper.html) provides the [original PostScript](https://fvkuhlmann.de/Nonexp2.ps), retrieved 2026-12-04. I inspected the source text and the following exact locations; printed page numbering is that of the author manuscript.

* Theorem 3.6, p.19: a countable henselian ordered field root closed for positive elements admits a right exponential f_m:I_v -> 1+I_v satisfying T_(R,m-1), with a valuation basis (a_j) such that f_m(a_j)=E_m(a_j). Real closed fields meet these hypotheses.
* The definitions on p.3 show that T_(R,r) includes every positive Taylor lower bound through r and every negative odd Taylor lower bound through r.
* Lemma 2.19, pp.14--15: combine a left-strong exponential, a strong middle exponential and this right exponential along the additive/multiplicative lexicographic decompositions. The resulting global ordered exponential satisfies T_r.

Only these published facts are used below. In particular, the prior-work objection is a complete implication, not a similarity of subject or an unverified claim that the conclusion appears verbatim in the older paper.

## 2. Construction meeting all hypotheses

By compactness, add a positive infinitesimal constant to Th(R_exp). By downward Loewenheim--Skolem in the countable language with that constant, take a countable nonarchimedean model (K,e_0). The field K is real closed, hence root closed for positive elements and henselian for its natural valuation v. Its infinitesimal ideal I_v is nonzero.

Choose additive complements A and A' so that

    K = A direct-sum A' direct-sum I_v,

where A complements the finite elements and A' complements I_v within them. Use e_0(A) and e_0(A') as the corresponding multiplicative complements. These are valid because the original real-exponential elementary model sends infinitesimals onto 1+I_v and finite elements onto positive units. Retain the left and middle exponential components of e_0, which satisfy the strong hypotheses.

Fix odd n>=1 and put m=n+1, an even integer. Replace only the right component by f_m from Theorem 3.6. Lemma 2.19 gives an increasing surjective global exponential f on K with the finite Taylor properties through m-1=n. In particular,

    (K,f) satisfies RCF + T_2^n.

Choose any nonzero valuation-basis element a. Such an element exists because I_v is nonzero. We have f(a)=E_m(a). The sign of a need not be prescribed in the older construction: both possibilities give a positive violation.

## 3. Exact positive-argument violation

### Case a>0

The polynomial

    E_m(X/2)^2-E_m(X)

has zero coefficients in degrees 0,...,m and strictly positive coefficients in every degree m+1,...,2m. Indeed the full exponential convolution gives 1/k! through degree m, whereas beyond m the square has positive terms and E_m has none. Therefore

    f(a/2)^2=f(a)=E_m(a)<E_m(a/2)^2.

Both sides being squares of positive elements, f(a/2)<E_m(a/2). This is the required failure at the positive argument a/2.

### Case a<0

For even m, the exact identity

    E_m(X)E_m(-X)
      = 1 + sum_{r=(m+2)/2}^m [2 binom(2r-1,m)/(2r)!] X^(2r)

has strictly positive displayed coefficients. Odd coefficients cancel. For an even degree 2r>m, multiply the coefficient by (2r)! and apply the alternating partial-binomial identity to the sum from 2r-m through m; its value is 2 binom(2r-1,m). Degrees 1 through m vanish by the full binomial sum. This proves the identity over Q and hence every ordered field.

At a!=0 the product is greater than 1. Since E_m(a)=f(a)>0,

    f(-a)=1/f(a)=1/E_m(a)<E_m(-a).

The argument -a is positive. Thus either sign of the basis vector yields the exact next-even violation.

This establishes, for every odd n, the same real-closed and surjective-exponential separation claimed in the current candidate, solely from the 1994 construction. No asymptotic or computational conjecture remains in this deduction.

## 4. Independent mathematical review of Agent39's alternative proof

The new proof is a particularly direct alternative. In a real-exponential elementary extension with positive infinitesimal t, let V=tO and extend lambda_0(z)=st(z/t) from V to a Q-linear map lambda:F->R. Put d=t^(n+1)sqrt(t), D(z)=-d lambda(z), and sigma=id+D.

The following checks reconstruct all delicate points.

1. If lambda(z)!=0, z/t cannot be infinitesimal. Hence |z|>=c t for some positive ordinary rational c, even when z is outside V. Since lambda(z) is a real number, it has an ordinary finite bound C. Consequently D(z)=o(|z|) and D(z)=o(|z|^(n+1)) pointwise for every nonzero z. No uniform c over all z is required.
2. D(z)/t is infinitesimal, so lambda(D(z))=0 and D^2=0. Thus sigma is bijective with inverse id-D. Its pointwise relative error is infinitesimal, so it preserves signs; additivity gives strict order preservation. Composing with the original exponential yields an increasing surjective exponential on the same real closed field.
3. For nonzero infinitesimal z and odd k<=n, the genuine Taylor margin is |z|^(k+1)/(k+1)! plus a smaller error. The perturbation contributes o(|z|^(k+1)), so the margin stays positive. For finite appreciable z use its strictly positive real residue margin. For negative infinite z the odd polynomial is negative; for positive infinite z use sigma(z)>z/2 and transferred exponential domination. Zero gives equality. These cases exhaust the field.
4. At t, lambda(t)=1 and sigma(t)=t-d. The genuine next-even error is O(t^(n+2))=o(d), while the exponential change is -d(1+o(1)). Therefore (Exp(t)-E_(n+1)(t))/d has residue -1. The next-even bound truly fails.
5. The nonfinite-axiomatizability conclusions relative to EF and RCF+EF follow by compactness, because each finite fragment misses a consequence of the full odd scheme. The proof correctly makes no assertion about whether full T_2 entails the entire universal theory.

No computational proof premise occurs. This review accepts the exact mathematical manuscript while rejecting its proposed classification as a new solution to a previously unresolved original.

## 5. Classification and research consequence

Recommended canonical status for the finite-fragment separation: **resolved by prior work (explicit consequence of Kuhlmann--Kuhlmann1994); Agent39 supplies an alternative direct proof**. The strict odd-axiom hierarchy and relative nonfinite axiomatizability are corresponding consequences. Novelty of particular proof techniques is a separate question and does not justify another original count.

The Bernoulli implication Q5.4 does not follow from this construction, and its independent B acceptance remains favorable. The contrast is useful mathematically: a finite Taylor fragment can force the same-degree generalized Bernoulli inequality while still failing the next Taylor lower bound. Full Question 5.3 remains open in this dossier.
