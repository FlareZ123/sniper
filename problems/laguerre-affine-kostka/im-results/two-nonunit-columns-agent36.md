# Laguerre composition: all shapes with at most two nonunit columns

Agent36, 5 December 2026. **Author-level analytic partial theorem; independent mathematical review and scoped external priority pending.** This is an unrestricted-width, unrestricted-height, unrestricted-factor family of the broad conjecture. The full original remains open. Zero verified-count increment.

## 1. Statement

For any finite or countable alphabet X and any finite number of independent affine factors, let phi(e_n)=e_n product_l(1+n t_l), as in the [dossier](../README.md).

**Theorem.** For every straight partition lambda with lambda_2<=2, phi(s_lambda) is coefficientwise nonnegative jointly in X and all independent t_l. Equivalently, every shape whose conjugate column heights are

    (A,B,1,...,1),   A>=B>=1,

with arbitrarily many trailing ones, or a single column or the empty shape, satisfies all-factor positivity. This includes arbitrary A,B and arbitrary first-row length, and all mark profiles, not only full-width marks. The theorem also holds for every skew shape with outer partition lambda_2<=2, by the nonnegative LR expansion and containment of each occurring straight partition in lambda.

We use the already established hook kernel recurrence from [Agent27](hook-and-row-formula-agent27.md), and establish a new intertwining and a positive recurrence for Giambelli minors with second arm zero. For completeness all required identities are proved below.

## 2. Formal series and one fresh affine factor

Work over the symmetric-function coefficient ring with earlier affine parameters. Write

    E(v)=sum_n e_n v^n,  F(u)=E(-u),  H=1/F,
    D=u partial_u,  V=v partial_v,  P=-DF/F,
    K(u,v)=(H(u)E(v)-1)/(u+v).

Here e_n means the current specialized elementary function. The division is exact in formal series, as E(-u)=F(u). The hook identity (or the alternating Jacobi–Trudi formula) gives

    K(u,v)=sum_(a,b>=0) s_(a+1,1^b) u^a v^b.

A new independent affine factor t acts by F_t=(1+tD)F and E_t=(1+tV)E. Let R=(1-tP)^(-1). Then

    H_t=RH,  P_t=P+tR DP,
    K_t=K+tR(1+D+V)K.                                      (1)

The first two follow from F_t=F(1-tP) and logarithmic differentiation. For the third, apply (1+t(D+V)) to E(v)-F(u)=(u+v)F(u)K(u,v), use (D+V)(u+v)=u+v and DF=-PF, then divide by (u+v)F_t. All series operations are formal; P has zero u-constant, and every fixed degree is finite. At the ordinary alphabet, P=sum_i x_i u/(1-x_i u), H and K are coefficientwise nonnegative. Hence (1) inductively preserves their nonnegativity in all independent factors (Agent27's hook theorem).

## 3. A positive intertwined family of auxiliary kernels

Put A=P-D as an operator on series in u,v, with P multiplication. Under the fresh factor, A_t=P_t-D. Set T=I+tR(1+D+V). The following operator identity holds on arbitrary formal series:

    A_t T = T A.                                           (2)

Indeed DR=tR^2 DP, and A(1+D+V)=(1+D+V)A-DP, where DP on the right is multiplication by the derivative of P. Expanding A_t T with the product rule, the terms -t(DR)(1+D+V) and +t^2 R^2(DP)(1+D+V) cancel, as do the remaining commutator terms. This proves (2), without assuming any Schur-cone preservation.

For j>=0 define

    M_j = (1/j!) A(A+1)...(A+j-1) K,   M_0=K.              (3)

Equation (2) and (1) imply M_(j,t)=T M_j for every j. In particular every M_j satisfies the SAME coefficientwise positive recurrence as the hook kernel.

To see its initial sign, use the ordinary alphabet, q_i=x_i/(1-x_i u). Then H E(v)=product_i(1+(u+v)q_i), P=u e_1(q). Hence

    M_j(u,v) = u^j sum_(r>=j+1) (u+v)^(r-j-1) e_r(q).      (4)

For j=0 this is K. Since Dq_i=u q_i^2, the product rule gives P e_r(q)-D e_r(q)=u(r+1)e_(r+1)(q). Applying A to the right of (4), the derivatives of u^j and (u+v)^(r-j-1) then give A M_j=(j+1)M_(j+1)-j M_j. This is exactly (3) by induction. All coefficients in (4) are nonnegative, so by (1)–(2) every M_j is coefficientwise nonnegative after arbitrarily many independent factors.

For example, M_1=(P-D)K=(u K-P)/(u+v), giving the explicit positive formula u sum_(r>=2)(u+v)^(r-2)e_r(q) initially. More generally, for a monomial of degree a+b+1 with ell positive letter multiplicities, the initial coefficient [x^mu u^a v^b]M_j is binom(ell-j-1,b), interpreted as zero if ell-j-1<b. This follows by choosing exactly its support in e_r(q); all remaining powers come from the positive geometric denominators. Thus M_j>=M_(j+1) coefficientwise initially, and the same inequality persists by the common recurrence. No claim is made that arbitrary repeated powers A^j K are positive (the rising factorial in (3) is essential).

## 4. Positive recurrence for every Giambelli minor with second arm zero

For a leg b>=0 put K_b(u)=[v^b]K(u,v) and B_b=[u^0]K_b=e_(b+1). Let b>c>=0 and define

    J_(b,c)(u)=B_c K_b(u)-B_b K_c(u).

Its u^0 coefficient is zero. For a>=1, the coefficient [u^a]J_(b,c) is the specialized Schur function with Frobenius coordinates (a,0 | b,c), by the two-by-two Giambelli determinant. At the ordinary alphabet all these coefficients are nonnegative. Such shapes are precisely the nonhook partitions with second row length two: first row length a+1, second-column height c+2, first-column height b+1. Hooks are already covered by (1).

Set p=b+1>q=c+1 and let T_p=I+tR(D+p) on u-series. By (1), K_(b,t)=T_p K_b and B_(b,t)=(1+pt)B_b; similarly for c. Therefore

    J_t=(1+qt)T_p(B_c K_b)-(1+pt)T_q(B_b K_c).

The exact operator difference is

    (1+qt)T_p-(1+pt)T_q
       =(p-q)t(R-1)- (p-q)t^2 R D
       =(p-q)t^2 R(P-D).

Here R-1=tRP. Consequently

    J_t = (1+qt) T_p J + (p-q)t^2 R B_b [v^c]M_1.        (5)

This is the desired positive recurrence. Each factor on its right is coefficientwise nonnegative: q,p-q are positive integers; R has positive geometric expansion; D multiplies the u^a coefficient by a>=0; J is positive by induction; B_b is the elementary polynomial times earlier affine factors; and M_1 is positive by Section 3. Thus (5) proves every J_(b,c) is jointly monomial-positive after any number of factors. No finite-width, height, degree, or number-of-marks cutoff occurs. Combining with hooks and LR proves the theorem.

For the homogeneous parameters alpha_l+beta_l n, homogenize the determinant in each pair separately to the number of columns, as usual; specialization alpha_l=0 is included. This does not require division in the final polynomial.

## 5. Boundaries, evidence, and further work

This extends the earlier width<=3 and separated-height results to arbitrary conjugate heights (A,B,1^h), and extends the earlier full-width-mark theorem in this family to every profile. It is not a claim for three nonunit columns, nor for all Durfee-rank-two shapes (second arm >0 is not covered). The separate [near-dominance theorem](near-dominance-reflection-agent36.md) applies to fixed contents of arbitrary shapes and is independent of this proof.

The [standard-library diagnostic](../sims/two_nonunit_columns_agent36.py) computes the two-by-two Giambelli expression in the elementary-product basis by signed complete-function recurrence, then exact zero-one allocation counts and numeric elementary mark weights. Local run at nmax=14: PASS 161 shapes, 4,224 supported contents, 33,792 selected exact profile coefficients. It checks arbitrary trailing unit columns and high degrees of separate marks. This finite diagnostic is not a proof premise.

The hook kernel recurrence is credited to Agent27 and the standard Giambelli identity is classical. The new mechanism is the operator intertwining (2), positive family (3)–(4), and parameter-difference identity (5). Independent review and scoped priority are required. The unrestricted original remains open. A promising next obligation is to control the analogous Giambelli minors when the second arm is one or larger; naive convolution by R does not preserve every Toeplitz minor, so no extrapolation of (5) is justified.
