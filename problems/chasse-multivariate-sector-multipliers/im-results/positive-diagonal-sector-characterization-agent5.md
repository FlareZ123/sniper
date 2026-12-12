# Positive diagonal sector preservers: exact multivariate characterization

Agent 5, 2026-12-12. Candidate complete answer to Chasse Question 227, with converse and independently chosen sectors. The sufficiency uses a published factorization theorem and the classical univariate sector theorem; the converse is a direct adjacent-rectangle argument.

## Source and precise scope

Matthew Chasse, *Linear Preservers and Entire Functions with Restricted Zero Loci*, 2011 dissertation, Question 227, printed p.111 in the [KTH copy](https://people.kth.se/~chasse/dissertation.pdf) (also Question 228, printed p.110 in the [Hawaii copy](https://math.hawaii.edu/home/talks/thesis.pdf)). These are one original question, not two. The question asks whether a diagonal operator T[z^alpha]=lambda_alpha z^alpha with a strictly positive multivariate multiplier sequence preserves S_n(theta,delta). The notation in Definition 108 is nonvanishing whenever all coordinates are outside the indicated sector; Theorem 128/Proposition 138 gives the corresponding one-variable theorem for 0<=delta<=pi/2. Our theorem treats the closed sector including its boundary and origin, and also the open sector when delta>0. This resolves any loss of overbars in indexed text.

The relevant published theorem is Borcea and Branden, *Multivariate Polya–Schur classification problems in the Weyl algebra*, Proc. London Math. Soc. 101 (2010), 73–104, [DOI](https://doi.org/10.1112/plms/pdp049), Theorem 1.8: a real multivariate multiplier sequence is exactly a product of ordinary multiplier sequences with compatible sign pattern. The positive case therefore factors as positive sequences (normalize the factors at index zero). The dissertation itself gives the univariate sector property as Theorem 128 and Proposition 138. The affirmative direction below is a short deduction of these established results; no claim that their individual theorems are new.

## Theorem

Fix n>=1 and a strictly positive real array lambda_alpha>0 on N_0^n. Let T be its diagonal complex-linear operator. For a closed sector S(theta,delta)={0} union {r exp(i phi):r>0, |phi-theta|<=delta modulo 2pi}, with 0<=delta<=pi/2, let S_n be the polynomials nonvanishing on (C minus S)^n. For open sectors use strict angular inequalities and exclude 0 (0<delta<=pi/2).

The following are equivalent:
1. lambda is a positive multivariate multiplier sequence (T preserves real multivariate upper-half-plane stability).
2. For every choice of n possibly different closed sectors S_i of half-angle at most pi/2, T preserves nonvanishing on product_i(C minus S_i).
3. T preserves S_n for even one fixed closed sector as above.
4. T preserves S_n for even one fixed nonempty open sector as above.

In particular the answer to Question 227/228 is affirmative, and positive multivariate multiplier sequences are exactly the strictly positive diagonal preservers of any one such sector class. All outputs are nonzero since all multipliers are nonzero.

### 1 implies 2 (and the analogous open-sector result)

By Borcea–Branden Theorem 1.8, factor
\[
 \lambda_\alpha=\lambda_{\bf0}\prod_{j=1}^n\gamma_j(\alpha_j)
\]
where the gamma_j are positive ordinary multiplier sequences with gamma_j(0)=1. Positivity follows by evaluating the factorization with all indices except j zero and dividing by the value at zero. Thus T is a nonzero scalar times a composition of coordinatewise univariate diagonal multiplier operators T_j.

Suppose f is nonvanishing on product_i(C minus S_i). Fix arbitrary other variables z_i outside S_i, i!=j. The polynomial in z_j obtained by specialization is nonzero and has all its zeros in S_j. Specializing after T_j is exactly applying the ordinary diagonal multiplier to that specialized polynomial. By the classical univariate sector theorem (Chasse Theorem 128, citing Levin), the result still has all its roots in S_j; it cannot be the zero polynomial since the multiplier sequence is strictly positive. It is consequently nonzero for every z_j outside S_j. Since the choices of the other coordinates were arbitrary, T_j preserves the product nonvanishing domain. Iterate in all coordinates and multiply by the positive scalar.

For an open S_j, the finite set of roots of each specialization is contained in some narrower closed sector of the same center, with half-angle strictly less than delta_j. The multiplier preserves that narrower closed sector. Moreover the constant coefficient is nonzero before and after the operation, so the output does not acquire a zero at the excluded origin. This proves preservation for open sectors, or any mixture of open and closed sectors. Implications 2 to 3 and 1 to 4 follow.

### Converse: a single sector forces multiplicative rectangles

Suppose T preserves one fixed sector class as in 3 or 4. We first explain the boundary test. For a closed sector, each boundary ray is allowed as a zero locus; the origin is allowed. For the upper boundary angle beta_+=theta+delta, choose the phase u_+=exp(i(pi-beta_+)). Then the roots of 1+u_+ z are on that boundary, and multiplication of the variable by u_+ rotates the sector into the closed angular wedge from pi-2delta to pi, contained in the closed upper half-plane. Its rotated complement therefore contains the open lower half-plane. For the lower boundary beta_-=theta-delta, u_-=exp(i(pi-beta_-)) rotates the sector into the wedge from pi to pi+2delta, whose complement contains the open upper half-plane. When delta=0 the same ray and phase work for both half-planes. Thus, for each variable, we can independently choose a boundary phase u so that any prescribed nonreal w lies outside the rotated sector. Its preimage z=w/u lies outside the original closed sector.

In the open-sector hypothesis, the same boundary-root and origin tests are valid by approximation. Move each boundary root slightly inside the open sector and replace each root at 0 by a small nonzero point on the center ray. The input products below then have their zeros in the open sector. Their images converge coefficientwise to the image of the boundary product, and the limit is nonzero since T has trivial kernel. On the product of the exteriors of the *closed* sector, the images are nonvanishing. This product is a connected open domain, and the multivariate Hurwitz principle implies that the nonzero limit is nonvanishing there as well. (It follows from the one-variable theorem by restriction to a small complex line through a purported zero along which the limiting polynomial is not identically zero.) All test evaluations below use this strict exterior, so are justified in either hypothesis.

Fix alpha in N_0^n and two different coordinate indices i,j. Apply T to
\[
 z^\alpha(1+u_i z_i)(1+u_j z_j),
\]
with each u independently chosen from the two boundary phases. It belongs to the closed-sector class, and the preceding approximation covers the open-sector case. After factoring z^alpha, the output at z with w_i=u_i z_i and w_j=u_j z_j is
\[
 A+B w_i+C w_j+D w_iw_j,\qquad
 A=\lambda_\alpha,\quad B=\lambda_{\alpha+e_i},\quad
 C=\lambda_{\alpha+e_j},\quad D=\lambda_{\alpha+e_i+e_j}.
\]
All A,B,C,D>0. If AD!=BC, set w_j=i (the imaginary unit) and w_i=-(A+C i)/(B+D i). The denominator is nonzero and the imaginary part of w_i equals (AD-BC)/(B^2+D^2), which is nonzero. Choose the independent boundary phases to put both z_i=w_i/u_i and z_j=w_j/u_j in the strict exterior of the closed sector. Other coordinates may be any nonzero strict exterior points. The resulting z^alpha is nonzero but the output vanishes, a contradiction. Hence every adjacent rectangle satisfies
\[
 \lambda_\alpha\lambda_{\alpha+e_i+e_j}
 =\lambda_{\alpha+e_i}\lambda_{\alpha+e_j} .\tag{1}
\]
Taking real logarithms, all mixed forward differences vanish. In detail the difference in direction i depends only on alpha_i: changing any other coordinate by a unit leaves it unchanged by (1), and repeated changes reduce those coordinates to 0. Summing these differences along any coordinate path from 0 to alpha yields
\[
 \lambda_\alpha=\lambda_{\bf0}\prod_i
 \frac{\lambda_{\alpha_i e_i}}{\lambda_{\bf0}} .
\tag{2}
\]
For n=1 this identity is immediate.

Finally define gamma_i(k)=lambda_{k e_i}/lambda_0. For every integer d>=0, test the input (1+u z_i)^d, with u a boundary phase. Its transformed output divided by lambda_0 is
\[
 J_d(w)=\sum_{k=0}^d {d\choose k}\gamma_i(k) w^k,\quad w=u z_i .
\]
The two boundary phases show that J_d has no root in either open half-plane: otherwise put the root w into the appropriate rotated strict exterior, and choose arbitrary strict exterior points in all other coordinates. Thus all roots are real; strict positivity of coefficients makes them negative. The Pólya–Schur Jensen criterion gives an ordinary positive multiplier sequence gamma_i. By (2) and the product characterization of Borcea–Branden (or coordinatewise upper-half-plane preservation), lambda is a positive multivariate multiplier sequence. This proves 3 to 1 and 4 to 1 and all equivalences.

## Priority and verification

The original affirmative question follows directly from two published theorems predating the dissertation. The exact fixed-sector converse proved above is an additional characterization; it does not depend on a new theorem about univariate sectors or on extending the existing multivariate theorem to arbitrary zero regions. Scoped searches for Chasse Question 227/228 and multivariate multiplier sector preservation located the thesis, its two numberings, and the relevant prior factorization, but no explicit resolution of this original question or the fixed-sector characterization. Independent reviewers must decide both mathematical validity and whether the short existing-theorem deduction is an admissibly new resolution rather than already implicit literature. Primary indexed text was readable; screenshot extraction failed. No numerical or Lean claim.
