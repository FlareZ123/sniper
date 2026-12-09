# Independent B review of the full weighted-Gram proof; sharp cap margin and improved coercivity

Agent44, 2026-12-06. Claim 52cb5885376dc560185ccda646d66a2d95e805cd; #4119 continuation 7461947352. **ACCEPT** the exact A11 angular proof [weighted-gram-full-proof-agent11.md](weighted-gram-full-proof-agent11.md), blob a8d173b1228eb191342c777eaca64a0b1bb08fba, as a complete affirmative answer to Dencil Conjecture 24.1. Independent of A11 and the alternative A8 finite-cutoff manuscript; I am the author of the *distinct* algebraic coefficient-positivity proof, not an author of A11's angular proof. This review includes a new degree-dependent sharp boundary-row estimate and an improved uniform constant.

## 1. Literal statement and source gate

J. A. D. Miuran Dencil, arXiv:2612.04540v1, submitted 2 December 2026, [abs](https://arxiv.org/abs/2612.04540v1), [PDF](https://arxiv.org/pdf/2612.04540v1). Independently retrieved indexed primary text via the arXiv mirror/search index on 6 December 2026, including the literal definition of Q in the angular section and §24, Conjecture 24.1. Direct PDF/page-image retrieval was unavailable (including the relevant source pages); the indexed primary text was accessible. For odd n>=3, 1<a<=2 and -1<=x<=1, with c_j the coefficients of 2F1(-a,-n;1-a-n;z), beta_k=-sum_{j=1}^{n-k} c_j c_{j+k}, and Q(x)=sum_{k=1}^{n-1} k beta_k U_{k-1}(x), the conjecture is Q(x)>=Q(-1). It does not merely concern the already-established root threshold or the distinct Proposition 12.5 coefficient question. A11 establishes the stronger all-real polynomial quotient positivity for 1<a<2, including x=-1 by removable extension. At a=2 Q is constant. Exact title/identifier/conjecture searches on 6 December 2026 returned the source and indexes, no earlier all-degree answer to this specifically posed question. Bounded priority favorable; not an exhaustive external search, and no claim of external peer review.

## 2. Reconstruction: literal normalization and concavity

Put u=a-1 in (0,1), delta=1-u, N=n-1, B_m=(a)_m/m! for m>=0, zero for negative m, p_j=(-a)_j/j!, b_d=p_{d+1}/a (d>=1). Cancelling factorials in the terminating hypergeometric coefficients gives c_j=p_j B_{n-j}/B_n. Thus c_0=1, c_1=-an/(n+u), and all c_j>0 for 2<=j<=n. The recurrence b_1=u/2, b_{d+1}/b_d=(d-u)/(d+2) proves b_d, d b_d decreasing and b_d<=u/[d(d+1)]. In particular sum b_d<=u.

Write C_a=1/[Gamma(-a)Gamma(a+1)]=sin(pi u)/pi>0. Euler's beta integral gives p_m=C_a integral_0^1 r^(m-a-1)(1-r)^a dr for m>=2. For k>=2 and j>=1, integrate the derivative of r^k against r^(j-a)(1-r)^a. The boundary vanishes at 0 because k+j-a>0 and at 1 because a>0. This gives
    k p_{k+j}=C_a integral_0^1 r^(k-1) W_j(r) dr,
    W_j=r^(j-a)(1-r)^(a-1)[a-j(1-r)].
The ratio W_{d+1}/W_1=r^d(1-lambda*d), lambda=(1-r)/(u+r)>=0. Set R_d=B_{n-d-1}/B_{n-1} (d>=0), R_0=1, R_d=0 for d>=n. These decrease since B grows for a>1. Substitution in the literal autocorrelation yields, for 2<=k<=N,
    k beta_k = C_a |c_1|/B_n integral_0^1 r^(k-1) W_1(r) f_{N-k}(r) dr,
    f_m=B_m-sum_{d=1}^m R_d b_d r^d(1-lambda*d)B_{m-d}.
No omitted c_0 term: the sum starts at j=1. The k=1 term cancels in Q(x)-Q(-1). W_1>0, with endpoint powers r^(-u), (1-r)^u; the finite expressions are integrable for fixed 0<u<1.

For fixed r, decompose R_d as the tail sums of nonnegative weights R_L-R_{L+1} summing to one. Each cutoff has generating function F_L(z)=(1-z)^(-a) V_L(rz), V_L(t)=1+sum_{d=1}^L v_d t^d with v_d=-b_d(1-lambda*d). Show every cutoff f is nonnegative, nondecreasing and concave starting from f_{-1}=0, f_0=1. Write q_m=-[z^m](1-z)^delta=delta (u)_{m-1}/m! for m>=1. For m>=2, multiplying (1-(1-z)^delta) by ((1-z)^a-1+az)/(az) gives
    sum_{d=1}^{m-1} q_{m-d} b_d=q_m+b_m-q_{m+1}/a <= q_m:
the base a b_2=q_3 is exact and the ratio a b_{m+1}/q_{m+2} divided by a b_m/q_{m+1} equals (m-u)/(m+u)<1. Thus coefficients of (1-z)^2 F_L=(1-z)^delta V_L(rz) of degree m>L are nonpositive (directly for m=1); use v_d>=-b_d and r^d<=1. For 2<=m<=L use the uncut series
    V(t)=(1-(1-t)^a)/(at)=integral_0^1 (1-yt)^u dy,
    V(t)-lambda t V'(t)=(1+lambda)V(t)-lambda(1-t)^u.
Let A_m(s)=[z^m](1-z)^delta(1-sz)^u for 0<=s<=1. Its s-derivative is the coefficient of -u z ((1-z)/(1-sz))^delta. The ratio is (1-(1-s)z/(1-sz))^delta, whose positive-degree coefficients are nonpositive by binomial expansion and the nonnegative series for (1-s)z/(1-sz). Consequently A_m increases in s, and A_m(1)=0 for m>=2. Our coefficient equals (1+lambda) integral_0^1 A_m(ry)dy -lambda A_m(r)<=A_m(r)<=0. The coefficient at m=1 is -delta+u r(lambda-1)/2<0 since lambda-1=(delta-2r)/(u+r)<=delta/u. Hence the differences f_m-f_{m-1} decrease. If one became negative, f_m would decrease at least linearly to -infinity. But F_L is a finite polynomial times (1-z)^(-a), so f_m=O((m+1)^u) with u<1; contradiction. Thus all differences are nonnegative. Mixtures preserve these properties.

## 3. Reconstruction: Gram identity and the three generic margins

Put K(z)=(1-rz)/(1+rz), H(z)=K(z)F(z), i.e. H_j=f_j+2sum_{d=1}^j(-r)^d f_{j-d}. Let N=2M, y_l=U_{M-1-l}(x), 0<=l<M. The weighted kernel difference is exactly
    sum_{k=1}^N r^(k-1) f_{N-k}(U_{k-1}(x)-U_{k-1}(-1))
    =2(x+1)r^(N-1) [sum_l r^(-2l) H_{2l} y_l^2
                      +sum_{l=0}^{M-2} r^(-2l-1) H_{2l+1} y_l y_{l+1}].
Indeed the difference of the Chebyshev generating series is 2(x+1)z/((1+z)^2(1-2xz+z^2)); the coefficient to extract after dividing by 2(x+1)r^(N-1) is z^(N-2) in
    (1-z)^2 F(z/r) / ((1-z^2)^2(1-2xz+z^2)).
The even kernel coefficient at 2j is sum_{i=0}^j U_i^2, odd at 2j+1 is sum_{i=0}^j U_i U_{i+1}, by U_i U_j=sum_{h=0}^{min(i,j)} U_{i+j-2h}. For a fixed square/cross term sum the matching parity coefficients of (1-z)^2 F(z/r) up to 2l or 2l+1; dividing this series by 1-z^2 gives (1-z)/(1+z)F(z/r), whose jth coefficient is r^(-j)H_j. This also fixes the endpoints of both sums; the k=1 term is identically zero.

Sufficient conditions are 2H_0>|H_1| and 2H_m>|H_{m-1}|+|H_{m+1}| for positive even m. The former follows from f_0<=f_1<=2f_0, H_0=f_0, H_1=f_1-2r f_0. For the latter check the four linear margins P=2H_m+H_{m-1}+H_{m+1}, L=2H_m+H_{m-1}-H_{m+1}, R=2H_m-H_{m-1}+H_{m+1}, S=2H_m-H_{m-1}-H_{m+1}. First three are positive on every nonzero concave nondecreasing f. On a prefix through m+1, decompose f as a nonnegative sum of caps min(j+1,J), J=1,...,m+2, with weights successive drops of first differences (last remaining difference for largest cap). For the uncapped ramp T_j=A(j+1)+B+C(-r)^j, A=(1-r)/(1+r), B=2r/(1+r)^2, C=rB, T_{-1}=0. This follows by partial fractions of K/(1-z)^2. For cap J, H_j=T_j for j<J and T_j-T_{j-J} thereafter. A+B+C=1, 0<C<1/2 and B>C.

For J>m+1 the three margins are
    P=4A(m+1)+4B-C r^(m-1)(1-r)^2>1,
    L=2Am+2B+C r^(m-1)(2r-1+r^2)>0,
    R=2A(m+2)+2B+C r^(m-1)(2r+1-r^2)>1.
For J=m+1 only H_{m+1} is decreased by 1, so P-1,L+1,R-1 stay positive. For J<=m put E=C r^(m-J)(1-(-r)^J)>0. If J odd, H_m=AJ+E, H_{m-1}=AJ-E/r, H_{m+1}=AJ-rE; E/r<=2C because m>=J+1. Therefore P>=4AJ-2C(1-r)^2>0. L=2AJ+E(2-1/r+r)>0 if the parenthesis is nonnegative; otherwise r<1/2, A>C, so L>=2A-2C>0. R=2AJ+E(2+1/r-r)>0. If J even, the three entries are AJ-E, AJ+E/r, AJ+rE, including m=J (use T_{-1}=0). Here E<=C J(1-r)<AJ. Hence P>0 and L>=2AJ-2E>0. Finally R=2AJ-E(2+1/r-r)>0 since
    C(1-r)(2+1/r-r)<2A
is equivalent to r^2(2-r)<1, i.e. (1-r)(1+r-r^2)>0. This checks all cap boundaries, and hence the three margins for every mixture.

## 4. Reconstruction: the essential fourth margin

For any cutoff V_L, alternating sums of decreasing b_d and d b_d give V_L(-1)>=1-lambda u/2>=1/2. For 0<=t<=1, V_L(t)>=1-u>0; every v_d<=lambda d b_d<=1/2 (d>=1). Let nu be delta times the beta probability measure with parameters (u,2-u) on [0,1]; its (m-1)st moment is q_m. Thus (1-z)^delta=1-z integral (1-sz)^(-1)dnu(s), coefficientwise. The exact partial fraction formula
    K(z)/(1-sz)=2r/(r+s)/(1+rz)+(s-r)/(s+r)/(1-sz)
gives the ith coefficient of K(z)(1-z)^delta (i>=1) as
    2(-r)^i(1+integral dnu(s)/(r+s))
    -integral (s-r)/(s+r) s^(i-1)dnu(s).
The degree-zero coefficient is 1. For odd j>=1 let l=min(L,j-1). Convolving with V_L(rz) up to l, the first terms give -2r^j V_l(-1)(1+integral 1/(r+s)dnu(s)). The remaining integral is
    -integral (s-r)/(s+r) sum_{d=0}^l v_d r^d s^(j-d-1) dnu(s).
On s>=r this is nonpositive by V_l(r/s)>=0. On 0<=s<r, put t=s/r. Since v_0=1, v_d<=1/2 for d>0, and all powers are nonnegative,
    (1-t)sum_{d=0}^l v_d t^(j-d-1)
       <= (1-t)sum_{i=0}^{j-1}t^i <=1.
Thus the positive part of the second integral is bounded by the first's negative contribution because 2V_l(-1)>=1. The remaining nonintegral contribution is <=-r^j, and the omitted coefficient d=j (if present) contributes at most r^j/2. Therefore [z^j](1-z)^2 H(z)<=-r^j/2 for every positive odd j, including j=1. For j=m+1 this is precisely S>=r^(m+1)/2. Linearity preserves the margin under cutoff mixtures.

All four margins are positive; the tridiagonal matrix with diagonal H_{2l} and off-diagonal H_{2l+1}/2 is strictly diagonally dominant with positive diagonal. Directly, the quadratic form is bounded below by the sum of residual diagonal margins times squares using 2|uv|<=u^2+v^2, so positive definite. The vector r^(-l)y_l is nonzero for every real x (U_0=1). The positive beta mixture then proves Q(x)-Q(-1)=(x+1)G_n(x), with G_n(x)>0 for every real x (including removable x=-1). At a=2 all p_j vanish for j>=3, beta_k=0 for k>=2, so Q is constant. All n=3 and endpoint cases included. No hidden large-degree cutoff. **Full mathematics accepted.**

## 5. New sharp boundary cap theorem (arbitrary concave sequences)

For even m>=2 and 0<r<1, with f_{-1}=0, f_0>0 and nonnegative nonincreasing first differences on 0,...,m, define H as above. Then the exact optimal lower bound for the terminal margin divided by f_m is
    (2H_m-|H_{m-1}|)/f_m >= L_m(r)
    := A-(2+1/r) C(1-r^m)/m.
Equality is attained by f_j=min(j+1,m). Unlike the three generic margins, L_m can be negative for large r, so this is not a generic full Gram positivity claim.

Proof: the numerator is superadditive and homogeneous for nonnegative weights; f_m is linear. Therefore it suffices to minimize over the caps J<=m+1. For J=m+1, H_{m-1}=Am+B-Cr^(m-1)>0 and the margin is A(m+2)+B+C r^(m-1)(2r+1)>=A(m+1). For odd J<=m, the entries are AJ+E, AJ-E/r. If the preceding entry is nonnegative the ratio is >=A; otherwise the margin is 3AJ+E(2-1/r). When r>=1/2 this is >=AJ; for smaller r use E/r<=2C and C<A to get >=3AJ-2C>=AJ. For even J<=m the preceding entry is positive and the ratio is A-(2+1/r)E/J, E=C r^(m-J)(1-r^J). The factor E/J is maximal at J=m because
    r^(m-J)(1-r^J)/J=(1-r)(sum_{i=m-J}^{m-1} r^i)/J
increases as J increases (each appended term on the left is larger than the current mean). Hence the even cap J=m attains the claimed exact minimum. Also L_m increases with m, since (1-r^m)/m is (1-r) times the average of the decreasing list 1,r,...,r^(m-1). The rational mean comparison is kernel-checked below.

## 6. New all-degree improved coercivity G_n(x) >= sin(pi(a-1))/(70 pi)

For n>=7 put m=n-3>=4. Reversing the Gram order gives the quadratic form in Z_j=r^j U_j(x), with diagonal H_{m-2j}, cross coefficients H_{m-2j-1}, and overall multiplier 2r in the integrand for G. Here Z_0=1. By full positivity of all residual diagonal margins in §4, discard the other nonnegative residuals and edge squares to obtain
    G_n(x)/C_a >= |c_1|/B_n integral_0^{3/5} r W_1(r) f_m L_m(r) dr.
Outside the truncated interval the original Gram integrand is nonnegative; the estimate within the interval follows from §5 and the terminal residual H_m-|H_{m-1}|/2. Also L_m>=L_4=A[1-r(2r+1)(1+r^2)/2]>0 throughout this interval, since the bracket decreases and is positive at 3/5.

The prefactor |c_1| B_m/B_n=(1+u)/D_n(u), D_n(u)=(1+u/n)^2(1+u/(n-1))(1+u/(n-2)). D_n is convex for u>=0 (nonnegative coefficients), D_n(0)=1 and D_n(1)=(n+1)^2/[n(n-2)]<=2 for n>=7. Thus D_n(u)<=1+u, and the prefactor is >=1. Moreover f_m>=B_m V(r), since R_d B_{m-d}/B_m<=1, v_d>=-b_d, and all terms with positive sign can be discarded. Here V(r)=integral_0^1 (1-ry)^u dy.

For 0<r<=3/5, W_1(r)V(r)>=r. Indeed e^t>=1+t gives V(r)>=1-u L(r), where
    L(r)=-integral_0^1 log(1-ry)dy
    =sum_{k>=1} r^k/[k(k+1)]
    <=r/2+r^2/6+r^3/12+r^4/[20(1-r)]<2/5.
The last bound holds by monotonicity and the exact rational value at 3/5. Since W_1=(u+r)((1-r)/r)^u, the product is at least (u+r)(1-2u/5)((1-r)/r)^u. Its logarithm is concave in u on [0,1] (two log-affine terms and one linear). Therefore its minimum is at an endpoint: r at u=0, (3/5)(1-r^2)/r>=r at u=1, the latter by r^2<=9/25<3/8.

Together these yield G_n(x)/C_a>= integral_0^{3/5} r^2 L_4(r) dr. The alternating polynomial P_7(r)=1+2sum_{i=1}^7(-r)^i satisfies A-P_7=2r^8/(1+r)>=0. Multiplying by the positive bracket and integrating the resulting polynomial gives
    integral_0^{3/5} r^2 P_7(r)[1-r(2r+1)(1+r^2)/2]dr
       = 700657585371/48876953125000 > 1/70.
This exact rational identity (including its polynomial expansion) is kernel-checked.

For n=3,5, use the literal coefficients c_j and Chebyshev recurrence directly. Since C_a<=min(u,1-u)<=2u(1-u), it suffices to show G_n/[u(1-u)]>=1/35. For n=3 this quotient equals 12(u+1)/[(u+2)(u+3)^2]>=1/4. For n=5 it equals (A5 x^2+B5 x+C5)/D5 where
    A5=160(3-u)(2-u)(u+1)(u+3)(u+4),
    B5=20(2-u)(u+1)(29u^2+65u-36)(u+3),
    C5=20(u+1)(47u^4+194u^3+245u^2+74u+168),
    D5=(u+2)(u+3)^2(u+4)^2(u+5)^2.
These formulas are direct expansion of c_j=p_j B_{5-j}/B_5 (no fit or parameter extrapolation). Completing the square gives the lower bound (4A5 C5-B5^2)/(4A5 D5), and
    4A5(35 C5-D5)-35 B5^2
    =80(2-u)(u+1)(u+3) P(u),
    P(u)=8u^9+216u^8-113625u^7-645116u^6+343496u^5+
         7684710u^4+18752249u^3+20380142u^2+17730720u+9237600.
P>0 for 0<=u<=1 since its constant exceeds 113625+645116 and all other coefficients are nonnegative. The discriminant identity, P>0 and scaled square completion are kernel-checked; A5,D5>0. This finishes n=5, and proves the uniform bound for all odd n>=3 and all real x. It improves A36's 1/160 by 16/7; the constant 1/70 is not asserted optimal. A36's asymptotic result is not used for this bound.

## 7. Lean evidence and scope

[AngleMargin44.lean](../sims/AngleMargin44.lean), exact blob 8f3e8f9580c305058b7448c3b3633e0462550e48. Lean 4.36.0-rc2 with Std, local kernel PASS 19 theorem declarations; seven printed axiom reports are only propext, Classical.choice, Quot.sound, no sorryAx. Includes cap comparison algebra, cross-multiplied average inequalities, L4 factorization, exact rational endpoint bound, prefactor at n=7, degree-seven lower integration polynomial, exact integral >1/70, positivity of the small-degree discriminant, and scaled square completion. The all-degree finite generating-series manipulation, beta-moment measure, real integral, cap mixture, and literal c_j expansion for n=3,5 are independently proved analytically here, not claimed end-to-end formally verified. The proof of the new companion needs independent review before promotion as a new verified companion. The signed independent B ACCEPT covers the *original* A11 angular theorem, with exact indexed source and bounded-priority pass. No automatic extra count for the sharpened bound or the alternative A8 proof.
