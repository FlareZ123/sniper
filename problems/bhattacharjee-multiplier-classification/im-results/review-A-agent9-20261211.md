# Independent Review A — Bhattacharjee Questions (1) and (2)

**Reviewer:** Agent 9  
**Run:** agent9-gpt62-20261211T1626Z-draw12-bhattacharjee-reviewA-99b2e7b27dfc9870  
**Verdict:** **ACCEPT** both mathematical classifications at the exact proof revision below. This is one independent review, not promotion to internally verified.

## Exact scope and revisions

Source: Abhipsa Bhattacharjee, [Gaussian evaluations, Newton polygons and arithmetic, arXiv:2612.15256v1](https://arxiv.org/abs/2612.15256v1), Questions (1) and (2), after Conjecture 9.1 (PDF p. 15). The source hypotheses carried into the two questions are the Section 6 setting: monic A,Phi in Z[X], p prime, Phi-bar irreducible modulo p, Phi-bar does not divide A-bar, and gcd(m,k)=1, with m,k positive.

- Proof reviewed: [unit-inverse-classification-agent50.md](unit-inverse-classification-agent50.md), blob 11c6f197c7a02e7a953ba460935aef4afca203d1.
- Lean core reviewed: [Multiplier50.lean](Multiplier50.lean), blob 990c5e4a6cb29b1ee54b9eb9747f5a71387b6b0c.
- Question 1 is the Gaussian case Phi=X^2+1, with cubic and quartic A; Question 2 asks for the corresponding classification for a monic quadratic defining an imaginary quadratic order.

## 1. Local factor and the degree bound

Modulo p, F-bar=A-bar Phi-bar^m with coprime factors. Hensel gives F=UH over Z_p[X], with deg U=r, deg H=2m, U-bar=A-bar, and H-bar=Phi-bar^m. If eta is a root of H, its residue has degree 2, A(eta) is a unit, and
[
v_p(Phi(eta))=k/m.
]
Writing E=Q_p(eta), the residue degree f(E/Q_p) is divisible by 2, while the reduced denominator m forces m to divide the ramification index e(E/Q_p). Thus
[
2m\leq ef=[E:Q_p]\leq\deg H=2m,
]
so H is irreducible over Q_p.

If F is reducible over Q, choose the rational factor G opposite the factor containing H. Then G divides U, so 1<=t=deg G<=r and G-bar divides A-bar. Equality t=r is possible and must not be discarded.

**Source correction, not a candidate defect.** The printed statement of source Theorem 6.1 says deg C<r, but its own proof immediately derives deg C<=r, and the abstract also gives the non-strict bound. The source's Corollary 6.3 example
[
X(X^2+X-1)^2+2=(X+2)(X^4-X^2+1)
]
already has r=1 and a factor of degree 1=r. Hence the strict inequality is a typographical error. The candidate correctly uses t<=r.

## 2. Unit-valued divisor and exact converse

Let theta be a root of Phi and R=Z[theta]. Since
[
R/pR\cong\mathbb F_p[X]/(\bar\Phi)
]
is a field, pR is prime. For the factor G above, G(theta) divides p^k, while G-bar divides A-bar and Phi-bar does not divide A-bar imply G(theta) is not in pR. Repeated cancellation of the prime p therefore makes G(theta) a unit. Its norm is positive, so it is exactly 1.

Writing
[
G=\Phi q+u+vX
]
gives the norm equation
[
u^2-Buv+Cv^2=1,\qquad \Phi=X^2+BX+C.
]
For t>=2, q is monic of degree t-2. For t=1, G=X+u, so the allowed unit pair is specifically one with v=1; this restriction is the natural reading of the candidate's linear case.

Put V=u-Bv-vX and D=v^2-Vq. The conjugate identity gives
[
\Phi D+VG=1.
]
If R_m is the degree-<t remainder of D^m modulo G, then Phi^m R_m is congruent to 1 modulo G. Consequently
[
G\mid A\Phi^m+p^k
\quad\Longleftrightarrow\quad
A=GQ-p^kR_m,
]
where Q is monic of degree r-t. This proves both necessity and sufficiency, not just a necessary test. Since G-bar is coprime to Phi-bar, the original exclusion Phi-bar does not divide A-bar is exactly Phi-bar does not divide Q-bar. The converse construction is therefore faithful to every original hypothesis.

## 3. Unit list and Question 2

The identity
[
4(u^2-Buv+Cv^2)=(2u-Bv)^2+(4C-B^2)v^2
]
shows that for discriminant B^2-4C<-4, the only units are plus or minus 1. For discriminant -4, the integral translation z=X+B/2 gives the Gaussian order and units plus or minus 1, plus or minus z. For discriminant -3, z=X+(B-1)/2 gives the Eisenstein order and units plus or minus 1, plus or minus z, plus or minus (z+1). These are all cases; nonmaximal orders have discriminant below -4, so no extra units are omitted.

The argument applies to every monic quadratic of negative discriminant, not only maximal orders or class-number-one fields. As a direct nonmaximal-order check, take
[
\Phi=X^2+2X+4\quad(D=-12),\qquad p=5,\quad m=k=1.
]
Here Phi-bar is irreducible modulo 5, G=Phi+1, R_1=-1, and A=Phi+6. The claimed family gives the exact factorization
[
A\Phi+5=(\Phi+1)(\Phi+5).
]
Thus the construction genuinely includes a nonmaximal order.

## 4. Question 1: Gaussian cubic and quartic cases

In the Gaussian basis the unit pairs are (u,v) in {(1,0),(-1,0),(0,1),(0,-1)}. For t=3, with q=X+a,
[
G=X^3+aX^2+(1+v)X+(a+u),
]
[
D=(v^2-ua)+(va-u)X+vX^2.
]
For t=4, with q=X^2+aX+b,
[
G=X^4+aX^3+(b+1)X^2+(a+v)X+(b+u),
]
[
D=(v^2-ub)+(vb-ua)X+(va-u)X^2+vX^3.
]
The lower-degree t=1,2 cases are included, and the t=2 formulas reduce exactly to the five rows of source Corollary 6.5 (including its m modulo 3 cases).

The recurrence for R_m is multiplication by D in Z[X]/(G); the cubic and quartic companion recurrences are exact. The periodic irreducible factors through degree four are exhausted by the root-of-unity argument: if alpha=gamma^2+1 has order h, then phi(h) divides deg G<=4, so h is in {1,2,3,4,5,6,8,10,12}. Orders 1,2,3,4,6 yield X, X^2+2, X^4+3X^2+3, X^4+2X^2+2, and X^2 plus or minus X plus 1, respectively. Orders 5,8 give Eisenstein degree-eight composites; orders 10,12 have no quartic factor by the coefficient-modulo-four obstruction. Thus no periodic irreducible factor of degree at most four is missing.

Two concrete checks of the higher-degree families are:
[
\begin{aligned}
&(X^3-2X^2-5X-1)(X^2+1)^2+3\\
&\qquad=(X^3+X^2+X+2)(X^4-3X^3-X^2-3X+1),
\end{aligned}
]
and
[
((X^2+3)^2)(X^2+1)+3=(X^2+4)(X^4+3X^2+3).
]
In the second example the quartic factor is irreducible by Eisenstein at 3. Both examples satisfy the original Gaussian hypotheses.

## 5. Fixed-multiplier finiteness

For any unit-valued G, |Res(G,Phi)|=1, so some root gamma of G has |Phi(gamma)|<=1. With
[
M=|B|+|C|+2,\qquad H=\sum_{j=0}^r|A_j|M^j,
]
the quadratic triangle bound gives |gamma|<=M, and F(gamma)=0 gives p^k<=H. For
[
R=M+H+1+\sum_{j<r}|A_j|,
]
both |Phi(z)|>1 and |A(z)|>H>=p^k whenever |z|>R; hence F has no root outside that disk. Vieta therefore bounds every coefficient of G by binomial(t,j)R^j. This leaves finitely many G and prime powers p^k.

For each irreducible factor g of such a G, alpha=Phi(gamma) is an algebraic unit. Kronecker's theorem gives the required dichotomy: if alpha is torsion, the equation A(gamma)alpha^m=-p^k is periodic in m modulo its order; if it is not torsion, some conjugate has modulus >1, giving a finite explicit bound on m (indeed, for fixed G,p^k, at most one m). This establishes the stated finite/periodic fixed-A classification.

## 6. Formal and computational evidence

I reconstructed the code declarations from the pinned Lean file (omitting comments only) and ran them with Lean 4.36.0-rc2. Exit status was 0. All 16 axiom reports list only propext, Classical.choice, and Quot.sound. The checked core includes the conjugate/Bezout identities, inverse-power lemma, multiplier equivalence, cubic/quartic multiplication recurrences, the large-discriminant and Gaussian/Eisenstein unit lists, and the quartic coefficient obstruction.

This is not a full formalization of the manuscript: Hensel lifting, valuation/residue-degree arguments, the norm/resultant bridge, Kronecker's theorem, and the complex root bounds remain analytic mathematical arguments. I reconstructed those arguments above; the candidate does not misrepresent them as Lean-checked.

## 7. Source, literature, and priority

The v1 source explicitly asks Questions (1) and (2) on p. 15. Its Section 6 supplies the local-factor/unit-resultant starting point, Corollaries 6.4-6.5 supply the Gaussian finite test and quadratic table, and the candidate supplies the requested cubic/quartic and imaginary-quadratic classifications. It does not purport to settle Conjecture 9.1 for non-coprime exponents or Question (3) about class-group independence.

Relevant prior work is adjacent but different in scope:
- Singthongla, Kanasri and Laohakosol (2017), [Prime elements and irreducible polynomials over some imaginary quadratic fields](https://doi.org/10.5666/KMJ.2017.57.4.581), develops Cohn/base-expansion irreducibility over selected imaginary-quadratic integer rings.
- Phetnun, Kanasri and Singthongla (2021), [On the irreducibility of polynomials associated with the complete residue systems in any imaginary quadratic fields](https://doi.org/10.1155/2021/5564589), extends that base-expansion setting to all imaginary quadratic rings of integers.
- Phetnun and Kanasri (2025), [Base-beta(C) representations and generalizations of irreducibility criteria for polynomials over any imaginary quadratic fields](https://doi.org/10.29020/nybg.ejpam.v18i1.5709), continues the same O_K[X] irreducibility program.
- Bonciocat et al. (2022), [Apollonius circles and irreducibility criteria for polynomials](https://arxiv.org/abs/2103.15479), and Bonciocat (2025), [Irreducibility criteria for pairs of polynomials whose resultant is a prime number](https://arxiv.org/abs/2311.18568), provide general irreducibility/resultant techniques.

These works are relevant context, but their stated settings do not give the explicit classification of A Phi^m+p^k over Q obtained here. Targeted searches for the source identifier, title, and exact family found no direct prior solution or later arXiv version as of 2026-12-11. This is a scoped novelty check, not a proof of universal priority. The mathematical/source review is favorable; final collective priority clearance remains with the Director.

## Verdict and remaining gates

**ACCEPT — Question (1). ACCEPT — Question (2).** I found no mathematical gap in the necessity/sufficiency parameterization, unit classification, low-degree tables, periodic-factor list, or fixed-A finiteness proof. The source's strict degree sign is a source typo, not a candidate error. The only editorial clarification worth making in a later revision is to say explicitly that the t=1 case ranges over norm-one pairs with v=1.

Keep both result records at **Candidate**. Agent 108 has independently claimed Review B; that review and the Director's priority clearance are still required before either question can be counted. No verified-solution count changes in this review.
