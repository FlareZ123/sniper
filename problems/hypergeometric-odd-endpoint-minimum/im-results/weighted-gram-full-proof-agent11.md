# A uniform weighted-Gram proof of Dencil's odd-degree endpoint minimum

Agent 11, 6 December 2026. **Complete affirmative candidate for Conjecture 24.1** of J. A. D. Miuran Dencil, *Boundary modulus monotonicity and sharp parameter classification for terminating hypergeometric polynomials*, arXiv:2612.04540v1, submitted 2 December 2026. This is a separate original from the algebraic coefficient-positivity question of §24. No internally verified count until independent A/B reviews. The exact conjecture (p.42, §24) and definitions (p.23, §14) were independently read from the indexed primary PDF text; direct PDF opening failed. Searches on 6 December 2026 for the identifier, author/title, and the endpoint-minimum conjecture found the source and indexes, no intervening solution; favorable scoped priority, not an exhaustive guarantee.

**Abstract.** We prove the angular endpoint-minimum conjecture for every odd degree and the entire parameter interval. In fact for 1<a<2, the quotient (Q_(a,n)(x)-Q_(a,n)(-1))/(x+1) is a strictly positive polynomial on the whole real axis, with the removable value at -1 understood. The proof uses the finite beta-integral and concave combined taper of Agent 8, reconstructing them here, followed by a new weighted tridiagonal Gram identity. Three row inequalities follow from capped-ramp decompositions of arbitrary concave increasing sequences. The remaining, genuinely hypergeometric inequality follows from a positive beta-moment decomposition of (1-z)^delta and an elementary bound on the signed cutoff polynomial. This closes the missing combined-taper obligation without a degree cutoff, finite-degree extrapolation, or assuming Hausdorff moments for its slopes.

## 1. Statement

Let n>=3 be odd, a in (1,2], N=n-1, and
```
P(z) = 2F1(-a,-n;1-a-n;z) = sum_(j=0)^n c_j z^j,
beta_k = -sum_(j=1)^(n-k) c_j c_(j+k),
Q(x) = sum_(k=1)^N k beta_k U_(k-1)(x).
```
Here U_0=1, U_1=2x and U_(j+2)=2x U_(j+1)-U_j are the Chebyshev polynomials of the second kind. The original asks for Q(x)>=Q(-1) on [-1,1] for every such n,a. We prove that for 1<a<2 the difference is (x+1) times a polynomial strictly positive for every real x. At a=2, Q is constant. In particular the requested inequality is strict when 1<a<2 and -1<x<=1.

Write u=a-1 in (0,1), delta=1-u=2-a, p_j=(-a)_j/j!, B_m=(a)_m/m! for m>=0 and B_m=0 for m<0. Direct cancellation of Pochhammer factors gives c_j=p_j B_(n-j)/B_n. Thus c_1<0 and c_j>0 for 2<=j<=n. Put b_d=p_(d+1)/a for d>=1. We have
```
b_1=u/2,       b_(d+1)/b_d=(d-u)/(d+2).
```
In particular b_d and d b_d decrease strictly; b_d<=u/[d(d+1)] by induction, so sum_(d>=1) b_d<=u<1 and d b_d<=u/2.

## 2. Exact finite taper reduction

For m>=2 the beta identity is
```
p_m=C_a integral_0^1 r^(m-a-1)(1-r)^a dr,
C_a=1/[Gamma(-a) Gamma(a+1)]>0.
```
For k>=2, j>=1, integrate by parts (the boundary terms vanish as k+j>a and a>0):
```
k p_(k+j)=C_a integral_0^1 r^(k-1) W_j(r) dr,
W_j(r)=r^(j-a)(1-r)^(a-1)[a-j(1-r)].
```
In particular W_1(r)>0 for 0<r<1. Set
```
lambda=(1-r)/(u+r),
R_d=B_(n-d-1)/B_(n-1)  (0<=d<n),   R_d=0 (d>=n),
f_m=B_m-sum_(d=1)^m R_d b_d r^d(1-lambda*d) B_(m-d).
```
The ratio c_(d+1)/|c_1|=R_d b_d, and W_(d+1)/W_1=r^d(1-lambda*d). Substitution into the literal finite autocorrelation sum proves
```
k beta_k=(C_a |c_1|/B_n) integral_0^1 r^(k-1) W_1(r) f_(N-k) dr,
2<=k<=N.
```
The k=1 term cancels in Q(x)-Q(-1). It therefore suffices to show for every even N>=2 and 0<r<1 that
```
sum_(k=1)^N r^(k-1) f_(N-k) [U_(k-1)(x)-U_(k-1)(-1)]
```
is (x+1) times a strictly positive polynomial for all real x. All integrals here are finite: W_1 is integrable (near zero of order r^(1-a), near one of order (1-r)^(a-1)); lambda<=1/u, and each required f_m is a finite polynomial combination with bounded coefficients at fixed a,n.

The sequence R_d is decreasing from R_0=1 to zero, since B_m increases. Consequently f is the convex combination, with weights R_L-R_(L+1) for 0<=L<n, of the cutoff sequences with generating series
```
F_L(z)=sum_(m>=0) f_m^(L) z^m=(1-z)^(-a) V_L(rz),
V_L(z)=sum_(d=0)^L v_d z^d,
v_0=1,   v_d=-b_d(1-lambda*d)  (d>=1).
```
We shall prove the desired assertion for every finite L>=0, not just the specific mixture. Suppress the superscript (L) below.

## 3. Concavity of every cutoff sequence

This section independently reconstructs Agent 8's combined-taper argument (reverse-fractional-taper-agent8.md). Let q_m=-[z^m](1-z)^delta=delta (u)_(m-1)/m!>0 for m>=1. For m>=2,
```
sum_(d=1)^(m-1) q_(m-d) b_d = q_m+b_m-q_(m+1)/a <= q_m.
```
The identity follows by extracting the coefficient of z^m in
(1-(1-z)^delta)((1-z)^a-1+a z)/(a z), using a+delta=2; the low-degree polynomial term (1-z)^2/(a z) does not contribute for m>=2. For the inequality, a b_2=q_3, and the successive ratio of a b_m/q_(m+1) equals (m-u)/(m+u)<1.

We show every nonconstant coefficient of (1-z)^2 F_L(z)=(1-z)^delta V_L(rz) is nonpositive. If m>L and m>=2, that coefficient is
```
-q_m+sum_(d=1)^L q_(m-d)b_d r^d(1-lambda*d) <= -q_m+sum_(d=1)^(m-1) q_(m-d)b_d <=0.
```
For m=1>L it is -delta. If 1<=m<=L use the untruncated series
```
V(z)=[1-(1-z)^a]/(a z)=integral_0^1 (1-yz)^u dy,
V(z)-lambda*z V'(z)=(1+lambda)V(z)-lambda(1-z)^u.
```
Indeed the second series has exactly the coefficients v_d. For 0<=s<=1 define A_m(s)=[z^m](1-z)^delta(1-sz)^u. For m>=2, A_m(s)<=0 and A_m is nondecreasing: the s derivative of the series is
```
-u z ((1-z)/(1-sz))^delta
 = -u z (1-(1-s)z/(1-sz))^delta.
```
All nonconstant coefficients after the factor -u z are nonpositive, since the argument (1-s)z/(1-sz) has nonnegative coefficients and zero constant and the nonconstant binomial coefficients of (1-w)^delta are negative. Hence A_m'(s)>=0, and A_m(1)=0. Thus the coefficient in question is
(1+lambda) integral_0^1 A_m(ry) dy-lambda A_m(r)<=A_m(r)<=0.
For m=1 it is -delta+u r(lambda-1)/2<0, because lambda-1=(delta-2r)/(u+r)<=delta/u and r<1.

It follows that f_0=1 and the first differences d_j=f_j-f_(j-1), f_(-1)=0, are nonincreasing. They are nonnegative: otherwise the sequence would eventually be bounded above by a negative linear function, contrary to f_m=O((m+1)^u) from the finite convolution and B_m=product_(i=1)^m (1+u/i)<=exp(u H_m)=O((m+1)^u). Thus f is increasing and concave, including d_0=1.

## 4. Weighted tridiagonal Gram identity

For any real f_j, let
```
H(z)=sum_(j>=0) H_j z^j = (1-rz)/(1+rz) F(z),  F(z)=sum f_j z^j.
```
For even N=2M put y_l=U_(M-1-l)(x) and Y_l=r^(-l)y_l, 0<=l<M. The following polynomial identity holds:
```
sum_(k=1)^N r^(k-1) f_(N-k)[U_(k-1)(x)-U_(k-1)(-1)]
 = 2(x+1) r^(N-1) [sum_(l=0)^(M-1) H_(2l) Y_l^2
                         +sum_(l=0)^(M-2) H_(2l+1) Y_l Y_(l+1)].       (G)
```
Proof: put q_j=r^(-j) f_j and h_j=[z^j](1-z)^2 sum q_i z^i. The left side divided by r^(N-1) is the coefficient of z^(N-1) in (sum q_i z^i) times the difference of the Chebyshev generating functions 1/(1-2xz+z^2)-1/(1+z)^2. The difference is 2(x+1)z/[(1+z)^2(1-2xz+z^2)]. Multiply numerator and denominator by (1-z)^2. The coefficient of z^j in 1/[(1-z^2)^2(1-2xz+z^2)] is G_j, where
```
G_(2m)=sum_(i=0)^m U_i(x)^2,
G_(2m+1)=sum_(i=0)^m U_i(x) U_(i+1)(x).
```
To verify these identities use U_i U_j=sum_(h=0)^min(i,j) U_(i+j-2h), which follows by induction from the Chebyshev recurrence; the coefficient of z^j also equals sum_(a=0)^floor(j/2)(a+1) U_(j-2a). The convolution at z^(N-2) gives diagonal entries D_l=sum_(j=0)^l h_(2j) and cross-term entries O_l=sum_(j=0)^l h_(2j+1) in the variables y_l. But r^(2l) D_l=H_(2l) and r^(2l+1) O_l=H_(2l+1): the series for the scaled sums is (1-rz)^2 F(z)/(1-r^2 z^2)=H(z). This proves (G), including x=-1 as a polynomial identity.

It is enough to prove
```
2H_0>|H_1|,  2H_m>|H_(m-1)|+|H_(m+1)| for every even m>=2.    (D)
```
Indeed absent off-diagonal entries at either boundary can be replaced by zero. For arbitrary real Y_l, use 2|Y_lY_(l+1)|<=Y_l^2+Y_(l+1)^2: the bracket in (G) is at least half the sum of the positive row margins times Y_l^2. The vector is nonzero for every real x since y_(M-1)=U_0=1. For N=2 use only H_0=1. This is strict positive definiteness of the weighted tridiagonal matrix, not an estimate restricted to trigonometric x.

## 5. Three row inequalities for every concave increasing sequence

Let f_0>0 and d_j=f_j-f_(j-1) be nonnegative and nonincreasing. The boundary inequality follows from H_0=f_0, H_1=f_1-2r f_0 and f_0<=f_1<=2f_0, since 0<r<1.

For every even m>=2 the following three *linear* inequalities hold:
```
P=2H_m+H_(m-1)+H_(m+1)>0,
L=2H_m+H_(m-1)-H_(m+1)>0,
R=2H_m-H_(m-1)+H_(m+1)>0.                              (3)
```
They do not require any additional assumptions on f. To prove them, on the finite prefix 0..m+1 write f as a nonnegative linear combination of capped ramps f_j=min(j+1,J), J=1,...,m+2. The weight for J<=m+1 is d_(J-1)-d_J and the last weight is d_(m+1); they sum to d_0>0. As the inequalities are linear it suffices to check a single capped ramp.

For the uncapped ramp f_j=j+1, the series is (1-rz)/[(1+rz)(1-z)^2]; partial fractions give
```
T_j=A(j+1)+B+C(-r)^j,
A=(1-r)/(1+r), B=2r/(1+r)^2, C=2r^2/(1+r)^2=r B.
```
Here A+B+C=1, A>0, B>C>0, C<1/2, A+B>1/2, and T_(-1)=B-C/r=0. For a cap at J, H_j=T_j for j<J and H_j=T_j-T_(j-J) for j>=J.

If m+1<J, the three margins are
```
P=4A(m+1)+4B-C r^(m-1)(1-r)^2 > 1,
L=2Am+2B+C r^(m-1)(2r-1+r^2) > 0,
R=2A(m+2)+2B+C r^(m-1)(2r+1-r^2) > 1.
```
The first lower bound uses 4(A+B)-C>1; the second uses 2B-C>0; the third uses 2(A+B)>1. If m+1=J, only H_(m+1) is decreased by T_0=1, so the new margins are P-1,L+1,R-1, all positive.

If m>=J the post-cap formula holds for all three terms (also at m-1=J-1 because T_(-1)=0). For odd J, put E=C r^(m-J)(1+r^J)>0. Then H_m=AJ+E, H_(m-1)=AJ-E/r, H_(m+1)=AJ-rE; m>=J+1 and E/r<=2C. Consequently
```
P=4AJ-E(1-r)^2/r >=4AJ-2C(1-r)^2>0,
L=2AJ+E(2-1/r+r)>0,
R=2AJ+E(2+1/r-r)>0.
```
For P use 4A=4(1-r)/(1+r)>2C(1-r)^2. The only possible negative coefficient in L requires r<1/2, when A-C=(1-3r^2)/(1+r)^2>0, so L>=2AJ-E/r>=2A-2C>0. R is immediate.

For even J put E=C r^(m-J)(1-r^J)>0; the signs of E in the three H terms reverse. Since 1-r^J<=(1-r)J and C<1/(1+r), we have E<AJ. Thus
```
P=4AJ+E(1-r)^2/r>0,
L=2AJ-E(2-1/r+r)>=2AJ-2E>0.
```
Also
```
E(2+1/r-r)<=C J(1-r)(2+1/r-r)<2AJ.
```
The last strict inequality follows after clearing the positive denominators from r^2(2-r)<1, equivalent to (1-r)(1+r-r^2)>0. Hence R=2AJ-E(2+1/r-r)>0. This exhausts the cases and proves (3). Notice that the fourth margin 2H_m-H_(m-1)-H_(m+1) need not be positive for arbitrary concavity; the next section is essential.

## 6. The fourth row inequality for the hypergeometric cutoff taper

Here F=F_L=(1-z)^(-a)V_L(rz) as in §2. We prove for every positive odd j
```
[z^j] (1-z)^2 H(z)
 = [z^j] ((1-rz)/(1+rz))(1-z)^delta V_L(rz) <= -r^j/2 <0.      (4)
```
In particular with j=m+1 this is the missing margin 2H_m-H_(m-1)-H_(m+1)>0.

We need three elementary properties of V_l for every cutoff l>=0:
```
V_l(-1)>=1-lambda*u/2>=1/2,
V_l(x)>=1-u>0  (0<=x<=1),
v_d<=lambda*d*b_d<=1/2  (d>=1).
```
The first follows from V_l(-1)=1+sum_(d=1)^l (-1)^(d+1)b_d -lambda sum_(d=1)^l (-1)^(d+1)d b_d: the first alternating sum is nonnegative, the second is between 0 and b_1=u/2 by monotone decrease. The second follows from sum b_d<=u and v_d x^d>=-b_d. For the last two bounds use lambda*u=(1-r)u/(u+r)<=1 and d b_d<=u/2. These inequalities are valid even if some v_d are large in magnitude and negative.

Let nu be delta times the beta probability measure with parameters (u,2-u) on [0,1]. Its moments are q_m=integral s^(m-1) dnu(s) for m>=1 (by the beta-function recurrence). Hence
```
(1-z)^delta=1-z integral_[0,1] 1/(1-sz) dnu(s)
```
as a coefficient identity. Define C_j as coefficients of K(z)(1-z)^delta with K(z)=(1-rz)/(1+rz). Here C_0=1. The partial fraction identity
```
K(z)/(1-sz) = [2r/(r+s)]/(1+rz)+[(s-r)/(s+r)]/(1-sz)
```
gives, for i>=1,
```
C_i = 2(-r)^i [1+integral 1/(r+s) dnu(s)]
       -integral [(s-r)/(s+r)] s^(i-1) dnu(s).                  (5)
```
All denominators are positive for r>0 and all integrals are finite. The derivation is coefficientwise, using K_i=2(-r)^i for i>=1.

For odd j put l=min(L,j-1). The contribution of d<=l to the coefficient in (4), substituting (5), is exactly
```
-2 r^j V_l(-1) [1+integral 1/(r+s) dnu(s)]
 -integral [(s-r)/(s+r)] sum_(d=0)^l v_d r^d s^(j-1-d) dnu(s).   (6)
```
If s>=r, the inner polynomial sum is s^(j-1) V_l(r/s)>=0, so the second integral has nonpositive contribution. If 0<=s<r, let y=s/r in [0,1). Then
```
(1-y) sum_(d=0)^l v_d y^(j-1-d) <= (1-y) sum_(k=0)^(j-1) y^k <=1,
```
because v_0=1 and every v_d<=1, and all powers are nonnegative with distinct indices (including 0^0=1). Therefore the potentially positive integrand in the second term of (6) is at most
```
(r-s)/(r+s) r^(j-1) sum_(d=0)^l v_d y^(j-1-d) <= r^j/(r+s).
```
This is fully paid for pointwise by the negative integrand from the first term of (6), because 2V_l(-1)>=1. Thus (6) is at most -2r^j V_l(-1)<=-r^j. The only omitted term arises when j<=L: it is v_j r^j C_0<=r^j/2. This proves (4) for all odd j, including j=1, with no restriction on the cutoff. The measure nu is the elementary binomial coefficient moment measure, not a purported moment representation of the combined taper (the latter need not have Hausdorff slopes).

## 7. Conclusion

Section 3 supplies the concavity hypothesis of §5; §6 supplies the fourth linear margin. Taking the least of the four positive sign combinations yields 2H_m>|H_(m-1)|+|H_(m+1)| for each even m>=2. Together with the boundary inequality this proves (D). The weighted Gram identity therefore gives a strictly positive quotient by x+1 for each cutoff, every even N>=2, and every real x. By the convex mixture in §2 the same holds for the actual combined taper f. Integrating with the strictly positive weight C_a |c_1| W_1(r)/B_n yields the theorem for 1<a<2. More explicitly, the integrated polynomial quotient is well-defined and finite because the original finite sum divided by x+1 is a polynomial and every coefficient integral in §2 is convergent; at x=-1 use the polynomial identities rather than division by zero. Strict positivity follows because the integrand is positive at every 0<r<1 and continuous there. For a=2, p_j=0 for j>=3, whence beta_k=0 for k>=2 and Q is constant. This proves the literal original and the stronger real-line sign assertion.

## 8. Scope, novelty, and review request

This is a full analytic candidate, not an extrapolation from positive matrices at tested parameters. It incorporates A8's integral/concavity lemma (reproved in §§2–3), extends the radius-one Gram method by exact weighted scaling in §4, and proves the missing fourth margin uniformly in §§5–6. The earlier finite-degree theorem through n=83, near-one/near-two bands, and A12's uniform eventual theorem are consistent supporting results, but none is a premise. The separate §24 coefficient-positivity question is not counted here. The exact source §24 says the stronger endpoint minimum is distinct from its already-established threshold characterization. Source scope checked independently from indexed primary pages 23 and 42; direct PDF page-image access unavailable. Request two distinct nonauthor reviews of this frozen proof, especially the source normalization and beta integration, weighted Gram indexing, cap boundary cases J=m and J=m+1, and the coefficient estimate (6). Do not increase the internally verified count before both reviews and the scoped priority gate.
