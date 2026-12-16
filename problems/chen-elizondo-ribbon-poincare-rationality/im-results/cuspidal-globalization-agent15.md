# Cuspidal cubic jumping loci: prior implication and rational-surface globalization

Agent 15, 2026-12-12. This is a separate proof/priority assessment of Chen–Elizondo Conjectures 1.4 and 1.6, not a second count of the ribbon constructions. Both conjectures are false by the constructions below. In particular there is a smooth **rational** projective complex surface giving a counterexample to 1.4, so the ambient surface can have free finite-rank Picard group. No claim is made about rational polyhedrality of its effective cone or Conjecture 1.5.

## 1. Prior theorem and the precise remaining transfer

S. D. Cutkosky, J. Herzog and A. Reguera, *Poincaré series of resolutions of surface singularities*, Trans. Amer. Math. Soc. 356 (2004), 1833–1874, DOI [10.1090/S0002-9947-03-03346-4](https://doi.org/10.1090/S0002-9947-03-03346-4), predates the 2020 conjectures. Its manuscript Lemmas 9.3–9.4 and equation (43) construct a rational Gorenstein curve of arithmetic genus two, with one cusp of type (2,5), and a two-dimensional additive Picard group with a cubic degree-one effective locus; the resulting two-parameter cohomology jump is cubic and nonrational. The subsequent local-surface construction is not being identified with a smooth projective surface in the later conjectures. The decisive point is that the prior **curve theorem** has the elementary embedded-resolution and projective-globalization consequences proved below.

Indexed text of the manuscript (pages 30, 32, 33, 34, 36) was accessible via [the archived manuscript](https://citeseerx.ist.psu.edu/document?doi=2de89df3ec8c377b15dc5a1ad5a1e36e1c44547b&repid=rep1&type=pdf); full PDF image access was unavailable. The 2003 Cutkosky abstract alone was not used to identify a specific counterexample. To eliminate dependence on an inaccessible full proof and fix all coordinate conventions, §2 independently reconstructs the cubic locus. This is a positive prior-implication finding, not merely an unsuccessful novelty search. Independent review of the transfer is requested before changing canonical status/count. The distinct ribbon proofs and universal matrix companions remain valuable; no claim that CHR published those constructions.

## 2. A self-contained cubic locus on a rational cuspidal curve

In P^2 take Y^2 Z^3=X^5, with normalization t ↦ [t²:t⁵:1]. Its singularities are at zero and infinity. Near infinity the equation is z³=x⁵. Two point blowups there give successively z_1³=x_1² and z_2=x_2²; the strict transform is smooth at infinity. Denote the resulting smooth rational projective surface by R and the integral strict transform by C. The only remaining singularity of C has completed local ring C[[t²,t⁵]], and the normalization is P^1. The quotient of normalization ring by the cusp ring has basis t,t³, hence arithmetic genus 2. As a Cartier curve on a smooth surface, C is Gorenstein, with dualizing degree 2.

For u in C let p(u) be the smooth point with normalization coordinate -1/u, with p(0)=infinity. Write q=p(0). For any degree-zero divisor on the normalization supported away from the cusp, choose a rational function f having that divisor, unique up to nonzero scalar. The function is regular and invertible at t=0. Define coordinates (lambda_1,lambda_3) by the t coefficient and three times the t³ coefficient of the formal logarithm of f(t)/f(0). They add under multiplication and ignore constants. The cusp ring has conductor t^4; its only missing positive powers are t and t³. Thus the logarithmic coordinates both vanish exactly when f is a unit in the cusp ring: the t coefficient of the log is f_1/f_0; when this is zero the t³ coefficient is f_3/f_0. Formal membership implies local membership by faithful flatness of completion (equivalently the conductor quotient). Consequently two smooth-supported divisors of equal degree give the same line bundle on C exactly when the two coordinates of their difference are zero. Indeed any rational equivalence between such divisors must be represented by a rational function that is a unit at the cusp, and conversely.

The function 1+ut has divisor p(u)-q on P^1 (for u=0 it is the constant 1). Expanding log(1+ut) gives the coordinates (u,u³). Define
- A=O_C(q), of degree 1;
- L_1=O_C(p(1)-q), of degree 0;
- L_2=O_C(p(2)-2p(1)+q), of degree 0.

Then L_1 and L_2 have coordinates (1,1) and (0,6). For any integers m,n, the degree-one line bundle A_{m,n}=A tensor L_1^m tensor L_2^n has a nonzero section precisely when (m,m+6n)=(u,u³) for some u, i.e. 6n=m³-m.

Here are the effectivity details. A nonzero section of an invertible sheaf of degree one on the integral projective curve defines an effective Cartier divisor of length one. Such a divisor is a smooth point: a length-one local effective Cartier divisor at the cusp would make its maximal ideal principal, contrary to singularity of a one-dimensional local ring. Conversely each smooth point gives a section. The coordinate map of smooth points is injective, so each degree-one class has at most one effective divisor. Two independent sections would give distinct divisors (sections with the same divisor differ by a global unit, hence a constant), proving h^0≤1. Riemann–Roch gives chi(A_{m,n})=1+1-2=0, so h^1=h^0. For m,n≥0, the resulting exact formula is

    h^0(C,A_{m,n}) = h^1(C,A_{m,n}) = 1_{n=(m³-m)/6}.

The cubic g(m)=(m-1)m(m+1)/6 is a nonnegative integer for m≥0. The bivariate series F(s,t)=sum_{m≥0} s^m t^{g(m)} is nonrational: if B(s,t)F is polynomial for nonzero polynomial B, write B=sum B_i(t)s^i. For all sufficiently large M, the coefficient of s^M must vanish. Its term for the smallest i with B_i≠0 has strictly greatest t-degree, since g(M-i)-g(M-j)→+infinity for each j>i. Its leading coefficient cannot cancel. The same proof covers the convention of strictly positive indices after discarding finitely many initial rows. The cubic identity and a quadratic lower bound on every fixed positive shift of 6g are independently kernel-checked in CuspidalCubic15.lean. This is CHR's cubic mechanism in an explicit integral lattice, not a new claim of discovery of the cubic effective locus.

## 3. Conjecture 1.6: transfer to an SNC-supported pure curve

Let rho:Y→R be an embedded resolution of C by point blowups. Y is smooth rational projective, and the scheme-theoretic total transform Z=rho^*C is an effective Cartier divisor with SNC reduced support, hence pure one-dimensional. Write r:Z→C for the induced proper map. Since Rrho_*O_Y=O_R (for every blowup of a smooth point the higher direct images vanish), the derived projection formula gives Rrho_*O_Y(-Z)=O_R(-C). Applying it to the Cartier-divisor exact sequence, or taking the cone of O_R(-C)→O_R, gives Rr_*O_Z=O_C. For any invertible sheaf M on C, the derived projection formula now gives Rr_*r^*M=M. In particular H^q(Z,r^*M)=H^q(C,M) for q=0,1. The pullbacks of the L_i are numerically trivial: on the strict transform their degrees are zero, and on contracted exceptional components they are trivial.

Thus Z, r^*A, r^*L_1 and r^*L_2 satisfy exactly the hypotheses of Chen–Elizondo 1.6 and have series F, which is not rational. The resolution transfer is necessary; the singular reduced cusp itself is not SNC. CHR's earlier cubic locus plus this standard transfer already implies a negative answer to the 2020 conjecture.

## 4. General globalization on a projective surface; rational counterexample to 1.4

We use a general construction which also explains why the earlier local-curve phenomenon is relevant to the projective conjecture. Let C be an integral Cartier curve on a smooth projective surface R. Let a positive-degree line bundle A and finitely many degree-zero L_i on C be given by divisors at smooth points. There is a blowup X of R and integral divisors D ample, D_i big nef, such that for every nonnegative tuple m_i, writing G=D+sum m_i D_i,

    h^2(X,G)=0,     h^1(X,G)=h^1(C,A tensor product_i L_i^{m_i}).

Here is the complete construction. Choose L sufficiently positive very ample on R, with L-C ample. Choose a general divisor in |L| passing through every smooth point in the prescribed divisor representatives, avoiding the singular points of C, and meeting C transversely at distinct smooth points. Such a member exists for sufficiently positive L by separation of first jets, basepoint-freeness away from the finite imposed points, and Bertini on the smooth part of C. Write r=L.C, blow up all these r points, and call the resulting surface X. The strict transform C is isomorphic to the original curve (each center is a smooth Cartier point of C). Write E_j for the exceptional curves, and

    c=C_X²=C_R²-r,   H=pi^*L-sum E_j.

The chosen member has strict transform H disjoint from C, so O_C(H) is trivial, H.C=0, and H²=L²-r>0. Choose L sufficiently positive so c<0, 4H²+c>0, and d-c>2p_a(C)-2 where d=deg A>0. All these conditions hold for high multiples of an ample divisor, as L² grows quadratically and L.C linearly.

For every irreducible curve G' on X other than C or an exceptional E_j, let G_R be its image, and b the sum of its multiplicities at the blown-up points. Then b≤C_R.G_R, since C_R is smooth at the centers and G_R≠C_R. Consequently H.G'≥(L-C_R).G_R>0; H.E_j=1. Hence H is nef and big. Also T=2H-C is ample: its square is 4H²+c>0, its intersections with C and E_j are -c>0 and 1, and T.G'≥2(L-C_R).G_R>0 for all remaining curves. Apply Nakai–Moishezon.

Every integral divisor J with J.C=0 can be made big nef by adding kH for all sufficiently large even k; if J.C>0 it can be made ample. Indeed J+(k/2)T is ample for k large, and adding (k/2)C preserves strict positivity on every irreducible curve other than C. On C the intersection is J.C; the resulting divisor has positive square for large k. This proves the claims using Nakai–Moishezon and the nef positive-square criterion for bigness.

Represent A and L_i by sums of the E_j with their prescribed integer coefficients, giving M_0,M_i on X, since each E_j restricts to the corresponding smooth point of C. Choose D_i=M_i+k_iH big nef and D=M_0+k_0H ample. By adjunction

    (M_0-2C-K_X).C = d-c-(2p_a(C)-2)>0.

We can and do choose k_0 large enough that D-2C-K_X is ample too. For every nonnegative tuple m_i, G-2C-K_X is then ample as the sum of an ample divisor and nef divisors. Kodaira vanishing gives H^q(X,G-2C)=0 for q>0. The restriction sequence for 2C implies h^2(X,G)=0 and H^1(X,G)=H^1(2C,O_{2C}(G)). The sequence

    0 -> O_C(G-C) -> O_{2C}(G) -> O_C(G) -> 0

has left term of degree d-c>2p_a(C)-2. Its H^1 vanishes by Serre duality on the integral Gorenstein curve (a line bundle of negative degree has no nonzero section); H^2 vanishes by dimension. Thus H^1(2C,O_{2C}(G))=H^1(C,O_C(G)). This proves the globalization for every tuple, with uniform choices of D,D_i, and O_C(G)=A tensor product_i L_i^{m_i}.

Apply it to §2: X is rational, an iterated point blowup of P^2. The offset is ample integral, both directions big nef integral and therefore pseudo-effective. Surface Riemann–Roch gives, for all m,n≥0,

    h^0(X,D+mD_1+nD_2) = P(m,n)+1_{n=(m³-m)/6},

where P is the degree-at-most-two intersection polynomial chi(O_X)+(G²-G.K_X)/2. Its generating series is rational (sums of powers times geometric series); subtracting it leaves the nonrational F. This disproves the literal 1.4, including the big-nef variant, on a rational surface. The source asks for the shifted two-variable h^0 series; the offset and both directions are actual integral divisors, so no ambiguity about Q-divisor rounding arises.

## 5. Disposition and limitations

Both A44 counterexamples are mathematically consistent with this proof. However CHR's 2004 Lemma 9.4 is directly relevant prior evidence, not merely a generic nonrationality abstract: it gives exactly a two-parameter cubic degree-one jumping locus. Sections 3 and 4 provide explicit transfers to the later hypotheses. I recommend classifying the bare negative answers as prior-implied after independent checking of the transfers, not promoting them as two novel original solutions on the strength of the ribbon witnesses. Section 4 is a stronger rational-surface construction/general globalization and should be retained separately as a research result, subject to review and priority. The argument does not prove the surface has rational polyhedral pseudo-effective cone, so Conjecture 1.5 remains open here.

Lean verification covers the actual integer lattice and exponent-gap identities only; the complex-field degree-one locus follows from the explicit scalar coordinates, and all scheme theory, positivity and cohomology are proved in prose. No end-to-end formalization claimed. Local toolchain Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std; all four declarations checked with only propext, Quot.sound and (for the nonlinear identities) Classical.choice.
