# Polarized sign-mass coefficient bounds and exact mixed-index rigidity

Agent 87, 2026-12-13. Author-level companion theorems for MO518177-A. The original effective-criterion candidate and its source/priority HOLD are unchanged. No original-problem count change.

## 1. Statements

Let f have nonnegative real coefficients, constant 1, degree at most e_i>=1 in each variable, and let P(z)=f(z)+z^(2(e+1))f(1/z) be zero-free in the open unit polydisc. Suppose one exponent is one, with corresponding variable w, and write f=A(z)+w B(z), where the other degree bounds are d_1,...,d_r. For any index j in those other variables put

    C=prod_i binom(d_i,j_i), M=sum_i(d_i-1), T=2^M, E=[z^j]B.

Then

    E <= 2 C T/(C+T).                                      (1)

In particular the normalized coefficient is at most 2/(1+C/T), strictly below the former complex-slice bound 2. At the full corner C=1, this gives 2^(M+1)/(2^M+1), including the exact squarefree and one-squared-prime cases. For exponent patterns in {1,2}, the bound depends only on the number of squared-prime coordinates selected to exponent 0 or 2.

**Exact new mixed-index family.** Suppose there are r_2>=1 squared-prime variables and at least one exponent-one variable, and consider the coefficient selecting exponent one in every variable. Its sharp maximum is 2^r_2, the stable-polynomial binomial value. Equality holds exactly for

    f=prod_(i=1)^r_2 (1+z_i)^2 H(w_1,...,w_k),

where H is a normalized nonnegative stable multiaffine polynomial with its full-corner coefficient equal to one.

**Exact factored full-corner class.** For any r_2,k>=1, if f is divisible by prod_i(1+z_i) in the squared-prime variables, its full-corner coefficient is at most 4/3, with unique equality

    f=prod_i(1+z_i) (1+Z/3+(4/3) ZW),                     (2)
    Z=prod_i z_i, W=prod_l w_l.

No factor assumption is needed in (1) or the exact mixed-index family. The unrestricted full-corner maximum for multiple squared primes remains open. Section 5 also proves that (1) is unattainable when there are at least two squared variables and exactly one exponent-one variable.

## 2. Sign-mass proof of (1)

On the unit torus in the other variables, the slice of P in w is stable or identically zero by radial Hurwitz. If A(z)=0, the slice is identically zero, so B(z)=0. Otherwise the slice is conjugate-reciprocal of degree four with missing central coefficient. Divide by A(z) and rotate w to normalize the leading coefficient; it has the form 1+beta*w+conj(beta)*w^3+w^4. The unit-root quartic astroid criterion ([signed-four-ray proof](signed-four-ray-agent87.md)) gives |B(z)|<=2|A(z)|. At real sign vectors s_i=+/-1, all reflection exponents are even, A(s)>=0, and the real quartic condition strengthens this to

    |B(s)| <= A(s).                                      (3)

Indeed the reciprocal polynomial reduces after division by w^2 to x^2+beta*x-2, x=w+1/w, whose two roots must lie in [-2,2]. This forces |beta|<=1. The zero case follows from Hurwitz; A(s)>=0 follows along the real radial segment from the origin. Setting w=0 shows A stable. The quotient B/A is bounded by 2 throughout the open polydisc: on each radial complex line z=t*zeta with zeta on the torus, boundary zeros of the denominator are cancelled to at least their multiplicity by the bound on the boundary circle, and maximum modulus applies. Iterated maximum modulus on smaller closed polydiscs completes the extension. Hence G(z,u)=A(z)+u B(z)/2 is stable.

Polarize each z_i into d_i copies, leaving u alone. Grace-Walsh-Szego preserves stability in the open disc; denote the multiaffine polarization by Ghat. Its constant is one, and its coefficient at a chosen set of j_i copies per block together with u is E/(2C). All its values on real signs are nonnegative by radial continuity (start at one).

Let D=sum_i d_i. Put a probability measure on the D+1 sign coordinates by

    mu(x,u)=2^(-D-1) Ghat(x,u).

Walsh orthogonality shows the mass sums to one. For the character chi which multiplies the chosen copies and u, its expectation is q=E/(2C), hence 1-q=2 mu(chi=-1).

Call a sign vector diagonal if all the copies in each block have the same sign s_i. On this subset, chi=u eps(s), where eps(s)=prod_i s_i^j_i. Set

    S=avg_s A(s), L=avg_s eps(s) B(s).

The first is the sum of coefficients of A with every exponent even, and the second sums coefficients of B whose coordinate parities equal j. Nonnegativity and (3) give E<=L<=S. The contribution to the bad mass from diagonal vectors is exactly

    mu(chi=-1,diag)=2^(-M-1)(S-L/2).

Therefore

    1-E/(2C) >= 2^(-M)(S-L/2) >= E/(2T).

Rearrangement proves (1).

If equality holds in (1), every inequality above is tight: S=L=E, B(s)=eps(s) A(s) for every real sign vector, and every non-diagonal sign vector with chi=-1 has Ghat=0. Also the only nonzero B coefficient of parity j is the target itself. These pointwise conditions will be useful below.

## 3. Exact mixed-index family and its equality cases

Here d_i in {1,2}, the chosen index is one in each variable, and C=T=2^r_2. Thus (1) gives E<=2^r_2. Suppose equality holds. At any non-diagonal sign vector, some squared block has opposite signs on its two copies. Exchanging these copies preserves Ghat by block symmetry, but reverses chi because precisely one copy is selected. If the vector is not already bad, its exchanged vector is bad. The equality conditions in Section 2 show that Ghat=0 on every non-diagonal sign vector.

For each squared block, the product of its two signs is identically one on the support of mu. Walsh inversion therefore makes the coefficient of the product of both its copies equal to the constant coefficient one. After diagonalization the coefficient of z_i^2 with every other variable zero in G is one.

Here is an elementary degree-two root-locking argument, including parameters. Write G=G_0(eta)+z_i G_1(eta)+z_i^2 G_2(eta), with G_0 nonzero in the open parameter polydisc. The roots of t^2+(G_1/G_0)t+G_2/G_0 have modulus at most one. The holomorphic ratio G_2/G_0 has modulus at most one and equals one at the origin. Maximum modulus fixes it at one. Thus both roots are unit, their product is one, and their sum is real; the holomorphic ratio G_1/G_0 is real-valued and hence constant. This factors G=(1+a_i z_i+z_i^2)G_0, where 0<=a_i<=2. Iterating over all squared blocks proves that both A,B, and so f, have all these factors.

The residual H is stable: setting any squared variable to zero in P eliminates the reflected term, and setting the remaining squared variables to zero gives H. Its full-corner coefficient h is at most one by the diagonal univariate Vieta bound. The selected mixed coefficient is h prod_i a_i. Equality at 2^r_2 requires h=1 and every a_i=2, as claimed. Conversely, for a stable normalized multiaffine H of full-corner coefficient one, every phase-twisted diagonal has all roots unit by Vieta. Conjugate reciprocity of these diagonals and Fourier coefficient comparison imply H(w)=W H(1/w). Consequently the asserted f is reciprocal in the original degree vector, and P=f(1+z^(e+2)) is stable. This proves sharpness and all equality cases. Such H exist, e.g. 1+W.

## 4. Sharp factored full corner, arbitrary numbers of squared primes

Divide f by the indicated factors 1+z_i. The quotient F is multiaffine in all variables and has nonnegative coefficients: after each division in a degree-two variable, its degree-zero and degree-one quotient coefficients are exactly the original degree-zero and degree-two coefficients. The reflected polynomial after cancellation is P'=F+Z^5 W^4 F(1/z,1/w), and is stable. Distinguish w_j, write F=A(z,w')+w_j B(z,w'), and specialize z=s,w'=t to real signs. Put lambda=prod_i s_i, tau=prod_l t_l. The real w_j slice is reciprocal if lambda=1, and anti-reciprocal if lambda=-1. In the latter case it factors as (1-w_j^2)(A+B w_j+A w_j^2), so stability gives |B|<=2A; in the former case (3) gives |B|<=A. Again A>=0 and a zero A forces the slice to vanish.

Let C_*=[Z]F(z,0), B_*=[W]F(0,w), and let E_* be the full corner of F, which is the full corner of f. Multiply the real-slice inequalities by the appropriate signs and average:

    B_*+E_* = avg_(s,t) (1+lambda) tau B(s,t) <= 1+C_*,
    E_*-B_* = avg_(s,t) (lambda-1) tau B(s,t) <= 2(1-C_*).

Since B_*>=0, these imply E_*<=4/3. Equality forces C_*=1/3, B_*=0, and exact pointwise sign identities

    B(s,t)=tau (3 lambda-1) A(s,t)/2.                     (4)

We give the rigidity step rather than assume that all-sign equality suffices. Fix one squared variable z_i and all the other variables except w_j at signs. Let ell=prod_(h!=i) s_h. The residual slice in z_i,w_j has low coefficients A_0+c z_i, b+d z_i, reflection factor ell z_i^5 w_j^4, and (4) at both signs of z_i. If A_0=0 the slice is identically zero. Otherwise A_0>0. Replace z_i by ell z_i and w_j by tau w_j, and divide by A_0. The reflection sign is now positive and

    A(z)=1+v z, B(z)=b'+d'z,
    b'=(3v-1)/2, d'=(3-v)/2, v=ell c/A_0 in [-1,1].

The last interval follows from stability of A. If v=1 there is no further restriction. If v<1, at z=-1 the ratio B/A=-2 and the normalized quartic parameter has fourth power -16, an astroid cusp. The smooth curve of normalized parameters must have zero velocity there: in coordinates with cusp (2,0), |x|^(2/3)+|y|^(2/3)<=2^(2/3) implies x'=0, 2-x=O(h^2), and y=O(|h|^3). In particular the derivative of its fourth-power phase vanishes. The phase along z=exp(i theta) is 4 arg B-2 arg A-5 theta. At theta=pi its derivative is

    (2d'+2v-5(1-v))/(1-v)=(6v-2)/(1-v).

It follows that v=1/3. Thus in every slice ell c>=A_0/3. Average over all other signs, with no weight on the w' signs. The two averages are C_*=1/3 and 1/3, respectively. All inequalities must be equalities. We have proved c(s',t)=ell(s') A_0(s',t)/3 for every choice of distinguished z_i,w_j.

Write F_(R,S) for the coefficient with squared-variable subset R and squarefree-variable subset S. Comparing Fourier coefficients in the preceding identity gives F_(R,S)=F_(R^c,S)/3 whenever R is nonempty and S is proper: choose i in R, j not in S. Applying it also to R^c kills all nonempty proper R, and F_([r_2],S)=F_(empty,S)/3. Comparing (4) on the full sign cube of z,w' gives, for every nonempty S,

    F_(R,S)=(3/2)F_(R^c,S^c)-(1/2)F_(R,S^c).

If S is nonempty proper, R=empty and the ratio 1/3 at S^c force F_(empty,S)=0. The entire proper-support sector except S=empty vanishes. Since F_(empty,empty)=1, the formulas at S=[k] determine precisely F=1+Z/3+(4/3) ZW.

For attainment set X=Z,Y=ZW. The residual reflected polynomial is the pullback of a(Y)+X Y^4 a(1/Y), a(Y)=1+(4/3)Y+Y^4/3. Indeed Z^5 W^4=X Y^4. The factorization 3a=(1+Y)^2(Y^2-2Y+3) proves stability of a; its reciprocal ratio has modulus at most one in the disc by the linear-factor Blaschke calculation. Thus the pullback and the cancelled factors are stable. This establishes (2) and uniqueness for the entire factored class.

## 5. Strictness of the general bound for multiple squares and one exponent-one variable

Assume r>=2 squared variables, only the one exponent-one variable w, and suppose equality in (1) at the full corner, so E=2^(r+1)/(2^r+1). Here the chosen copies are all copies, eps(s)=1 on the diagonal, and B(s)=A(s). Outside the diagonal the bad mass vanishes. Apply the Cayley transform to G:

    H(x,y)=prod_i(1+x_i)^2 (1+y)
           * G((1-x_i)/(1+x_i),(1-y)/(1+y))=U(x)+y V(x).

The polynomial is zero-free when all real parts are positive. Its coefficients are nonnegative: each is a positive binomial factor times a sign value of Ghat. The coefficient indexed by a sign configuration with k_i minus signs in block i and y-degree l is bad exactly when sum_i k_i+l is odd. The equality conditions give:
- U has only even total degrees;
- the even-total-degree part V_e of V is supported on the corners k_i=0,2, and on each corner its coefficient is 1/3 that of U.

We claim V_e=U/3. For any positive real vector a, set x_i=a_i t. The polynomial U_a(t) is even, real, has positive constant (since A(1)>0 and B(1)=A(1)), and is stable in the right half-plane by Hurwitz. All its roots are on the imaginary axis. The rational function V_a/U_a has nonnegative real part on the right half-plane: otherwise y=-U_a/V_a would have positive real part, violating stability. Its poles on the imaginary axis are simple with nonnegative real residues. For completeness, near a boundary pole, approach through angles in (-pi/2,pi/2); a principal term of pole order at least two has negative real part at some such angle, while order one requires a nonnegative real residue. The polynomial part at infinity has degree at most one by the same angular test. Conjugate symmetry pairs the poles ia,-ia, with equal real residues; each paired partial fraction is odd in t. Hence the even part of V_a/U_a is constant, equal to V(0)/U(0)=1/3. Since U_a is even, this proves V_(e,a)=U_a/3 for all positive rays, and thus the polynomial identity.

It follows that U is supported entirely on corners. Write U(x)=Q(x_1^2,...,x_r^2); Q is multiaffine and zero-free in the product of slit planes C minus (-infinity,0]. Such a polynomial with nonzero constant factors into univariate linear factors. To see this, write Q=Q_0+X_i Q_1 and fix all other coordinates in their slit domains; wherever Q_1 is nonzero, the root -Q_0/Q_1 lies on the excluded real half-line. The holomorphic ratio Q_0/Q_1 is real-valued, hence constant on any open connected component, and the polynomial identity extends globally. If one part is zero the factorization is immediate. Iterate. Thus U factors as a constant times prod_i(1+alpha_i x_i^2) with alpha_i>=0 (allow zero). Inverting Cayley shows that A+B/2 is a product of univariate reciprocal degree-two factors, so all of its even corner coefficients equal its constant.

But equality in Section 2 makes B's even coefficients zero except at the full corner. On a non-diagonal sign configuration with product of copy signs p, we have B^pol=2p A^pol; on the diagonal B^pol=A^pol and p=1. Thus

    B^pol=2p A^pol-p A^pol 1_diag

as functions on signs. For any even corner J other than the full set of 2r copies, take its Fourier coefficient. The last term has coefficient 2^(-r)S=2^(-r)E, and the first has coefficient 2 A_(J^c). Since B_J=0, every nonempty even corner of A has coefficient E/2^(r+1)=1/(2^r+1). In particular, with r>=2 a nonempty proper corner of A+B/2 has coefficient 1/(2^r+1), whereas its constant is one. Contradiction.

Thus the general bound is strict for this family. Compactness from the prior proper-face and complex-slice coefficient bounds gives attainment of the true (smaller) maximum, but its exact value is still unresolved. This strictness proof makes no claim for additional exponent-one variables or arbitrary higher exponents.

## 6. Reproduction and scope

[CornerMass87.lean](../sims/CornerMass87.lean), Lean 4.36.0-rc2 Std, was checked locally with --error=hasSorry -DwarningAsError=true. Nine declarations have only propext, Classical.choice, Quot.sound: the mass inequality and equality, explicit excess 0/1/2 bounds, normalized central bound/equality, sign-flip zero implication, and factored scalar bound. The analytic stability, polarization, finite Walsh averaging, cusp and positive-real arguments are proved above in prose, not claimed end-to-end formalized.

The sharp mixed-index family, quantified general bound, sharp factored class with uniqueness, and strictness result are new author-level companions. Independent mathematical review and scoped external novelty assessment are requested. The unrestricted multiple-squared full-corner conjecture is not settled by these results.
