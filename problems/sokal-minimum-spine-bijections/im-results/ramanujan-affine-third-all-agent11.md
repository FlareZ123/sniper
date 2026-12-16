# The three highest root bands of every natural affine Ramanujan Hankel minor

Agent 11, 2026-12-02, Issue #1247. Candidate analytic all-rank/all-gap theorem with finite exact rational polynomial certificates. Independent review and scoped priority pending. No new verified original-problem count.

**Theorem.** In the original ordinary-Pascal natural affine model, effective weights g_i=a(i+1) for i>=1, g_0=0, let F_n(x,a,z) be its row moments. For every rank R and arbitrary strictly increasing nonnegative lists I,J of length R, put N=sum I+sum J and E=min_k E_k, where E_k=k+sum_(i<k)(I_i+J_i)+binom(R-k,2). All three coefficients [x^(N-E-j)] det(F_(i+j)) for j=0,1,2 are jointly nonnegative in a,z (absent negative powers are zero). The exact leading degree and first two bands were proved by Agent34. The third is new without any shift, gap or rank restriction. This does not assert full coefficientwise HTP.

## 1. Reduction and precise prior inputs

The universal Schur/Littlewood-Richardson reduction of [Agent42](ramanujan-affine-consecutive-interpolation-agent42.md#5-all-index-gaps-reduce-to-one-consecutive-list) expresses any rank-R Hankel minor as a finite nonnegative integer linear combination of minors with row list (0,1,...,R-1). This follows by formal Andreief, dividing each alternant by its Vandermonde and multiplying the two Schur polynomials. By the [exact leading-degree theorem](ramanujan-affine-leading-agent34.md) each constituent has nonzero nonnegative leading coefficient. Hence the degree of the sum is the largest constituent degree, with no cancellation. Its third-highest coefficient is a nonnegative combination of first, second or third bands of the constituents, or zeros. It therefore suffices to prove the one-sided third band. This use of LR for the *true highest bands*, rather than a fixed homogeneous degree, is essential.

Use the bulk/boundary expansion of [Agent34](ramanujan-affine-leading-agent34.md) and [Agent33](ramanujan-affine-third-band-agent33.md), at x=1 with a,z scaled by w. For a fixed number k of boundary rows and columns the minimum valuation is E_k, uniquely attained by the two prefixes. The normalized boundary entry is
    b_n(w)=m_n+w(z m_n+m_(n+1))+w^2(z^2 m_n+(a+3z)m_(n+1)+m_(n+2))+O(w^3),
with the factor a w^(n+1) taken out. Here m_n=(Q^n)_(0,0), Q=Delta B_z (I-aG)^(-1), G_(i,i-1)=i+1, and all Hankel minors of m are coefficientwise TN. The boundary series through order two follows from the negative-index residue identity, or from the [geometric Toeplitz expression](ramanujan-affine-third-gap2-agent33.md). For prefix size k, tail size s=R-k, let the tail leading factor be
    C0=Vand(U) Vand(V) Lambda^binom(s,2)/prod_(j=0)^(s-1) j!,
    Lambda=a+z.
Here U,V are the two tail lists. Factoring a^k C0, the needed coefficients are given by the normalized boundary and bulk corrections, plus signed nonprefix swaps of excess valuation at most two.

Prior inputs already handle k=0 (bulk positivity for R>=4), all contributions from E_k=E+2 (leading, positive) or E+1 (the [one-above-minimum theorem](ramanujan-affine-third-gap2-agent33.md#4-strengthening-one-above-minimum-cuts-need-no-gap-condition), with no gap condition), and all R<=5 ([rank-three/four](ramanujan-affine-rank34-third-agent33.md), [rank-five](ramanujan-affine-rank5-third-agent33.md)). The exact source pin for the one-above-minimum input is e5a011c3a8c8f01b0ee9863039e3c76d0c5dc283; the [solid two-swap and derivative-bound input](ramanujan-affine-third-solid-agent33.md) is c2aa113120a6abc0e6aac850292d09137c233d2c. We prove each minimizing interior cut k>0 is nonnegative when R>=6 and the rows are consecutive. The cut k=R cannot contribute: E_R>=R^2 while E<=binom(R,2). Discrete convexity of E_k gives
    M=I_(k-1)+J_(k-1)<=s-1,   I_k+J_k>=s-2.
Put M=2k+t-2, t>=0, n=sum_(i<k)(I_i+J_i), Nbar=k(k+t-1). Then 0<=n<=Nbar and s>=4 (s<=3 would force k<=2,R<=5). Write d=s-2k-t>=-1, m_min=max(2k+t,s-2); the mean exponent c of the tail Schur product satisfies c>=m_min.

## 2. Exact Schur-weight variance and the single-swap loss

Let U=(u_0<...<u_(s-1)) be one tail list. Its Schur factor is det(T_j^u_i)/Vand(T); normalize the nonnegative monomial coefficients to total one. For the random exponent vector M_U and its mean per coordinate c_U=mean(U)-(s-1)/2, the variance sum is
    sigma_U=E sum_i (M_(U,i)-c_U)^2
            = [sum_i(u_i-mean(U))^2-s(s^2-1)/12]/(s+1).      (1)
Here is an elementary derivation, useful also independently of the band argument. Set T_j=exp(epsilon y_j), sum y_j=0. Translate U to mean zero (the determinant changes by factor 1). In the Cauchy-Binet expansion of det(exp(epsilon u_i y_j)), the leading alternants have exponents 0,...,s-1; the normalized order-two corrections are the Schur products for partitions (2) and (1,1), with factorial ratios 1/(s(s+1)) and 1/(s(s-1)). For a centered vector x these two Schur polynomials are respectively p_2(x)/2 and -p_2(x)/2; the degree-one correction vanishes. Thus the normalized second coefficient is p_2(U_centered) p_2(y)/(2(s^2-1)). Divide by the analogous expansion for U=(0,...,s-1). Exchangeability of the Schur monomial distribution, whose total exponent is fixed, gives E[(M_U dot y)^2]=sigma_U p_2(y)/(s-1). Comparing the second MGF coefficients proves (1), first for distinct y and then polynomially for all y. The two independent monomial choices for the product of Schur factors add, so sigma=sigma_U+sigma_V.

Write R1(c,sigma)=R1(c,0)+alpha sigma with alpha=Lambda(s+1)/2, where the exact first bulk correction is
    R1(c,0)=s a[(2s-4)a+(s-3)z]/(2 Lambda)
        +s(s-1)(s-2) C/Lambda^3
        +s c a+Lambda s c(s/2-1)+Lambda s c^2/2
        +s(s-1)c a^2/(2 Lambda),
    C=(6a^4+16a^3z+15a^2z^2+8az^3+2z^4)/12.
This is the [Agent34 arbitrary-gap formula](ramanujan-affine-gap-second-agent34.md), blob 069ce62b8b308e099bc38e8c6cf14d0a174b0689. For a unit-gap swap on one side, replace the smallest tail index u_0 by u_0-1. The mean c drops by 1/s, while (1) increases sigma by [2(mean(U)-u_0)+1-1/s]/(s+1). Direct substitution yields the exact difference in R1:
    a+Lambda(c+s/2-3/2-(mean(U)-u_0))+(s-1)a^2/(2 Lambda).
Since the row tail is consecutive, the row-swap difference is
    L_R=a+Lambda(c-1)+(s-1)a^2/(2 Lambda).
For a column unit swap the difference is
    L_C=a+Lambda(m-1)+(s-1)a^2/(2 Lambda),
    m=I_k+J_k,
because mean(row tail)=I_k+(s-1)/2. In the both-unit case m=2k+t, so d<=2. Both losses are coefficientwise nonnegative after clearing Lambda, since m>=2, c>=m. Notice that the variance shift is included exactly, not discarded or bounded by assuming the swapped tail is solid.

Let F_s(c) denote the uniform-exponent third bulk correction, and F(m_vec) the exact symmetric polynomial from [Agent33](ramanujan-affine-third-centered-agent33.md), blob 823d15ba76bb7795bcc4543b799e0412819d418a. Its centered identity is
    F(m_vec)=F_s(c)+C2 V2-C3 V3+C4(3 V2^2-V4),
    C3=z(2a+z)(s+1)(s+2)/12, C4=Lambda^2 s(s+1)/24,
where Vj=sum_i(m_i-c)^j. C2 and F_s are generated exactly from the previous formal Gaussian loop identity; the replay checks this centered identity from the prior bulk polynomial. Since m_i>=0, V3<= (s-1)c V2 and V4<=V2^2. The averaged third correction R2 therefore satisfies
    R2>=coeff F_s(c)+L_sigma sigma,  L_sigma=C2-C3(s-1)c.       (2)
As usual denominators are cleared by Lambda^6, which is available in C0 because s>=4. All inequalities involving rational functions below are interpreted after multiplication by a sufficient stated power of Lambda; no cancellation or inference of coefficientwise positivity by dividing a positive polynomial is used.

## 3. Exact boundary advances, one-sided row cancellation

Let D be the first-return prefix minor, A the minor advancing the last row once, H advancing it twice, and V' advancing the last two rows once (zero for k=1). Let B be the minor advancing the last column once. For a general first-return minor X let T(X) be its total one-advance sum, using either side; row and column sums agree by determinant first variation. Because the row prefix is consecutive,
    T(D)=A,  T(A)=H+V',  B<=coeff A,  T(B)<=coeff T(A).
Indeed A equals the sum of all single column advances; applying the row-advance operator termwise gives the last bound. All advanced minors have nonnegative coefficients. For n,M as above the [two-sided advance bound](ramanujan-affine-third-solid-agent33.md#1-two-sided-coefficientwise-first-return-advance-bound-all-gaps) gives
    A <=coeff [(n+k)Lambda+(M+1)a]D+a^2 partial_a D
      <=coeff U D,    U=(2 Nbar+k+M+1)a+(Nbar+k)z.
For X=A or B the lower bound is
    T(X)>=coeff L_p X + a^2 partial_a X,
    L_p=(n+k+1)Lambda+(2k-1)a.
Also T(A)<=coeff (U+3a+z)A. These follow from the exact deleted-height recurrence and its LGV comparison, with all polynomials homogeneous (D degree n, A,B degree n+1). The bound on a second advance uses n+1 and M+1.

The prefix normalized boundary coefficient through w^2 is
    D + w(kz D+A)
      +w^2[binom(k+1,2)z^2 D+(a+(k+2)z)A+H].
This follows directly by expanding the normalized b_n determinant using rows: first advances of consecutive rows other than the last duplicate a row; at order two the single two-advance crossing contributes -V' and the paired advances contribute V', leaving H.

Every row swap of excess one replaces the last prefix row with the first tail row. Its sign is negative, leading tail Vandermonde ratio s, and its coefficient at relative order two is -s[A(R1-L_R+kz)+T(A)]. The two possible row-only swaps of excess two have positive signs and ratios binom(s,2) for H and binom(s+1,2) for V' (the latter is absent if k=1). These ratios follow by taking the product of changed consecutive tail differences. Hence the combined second-advance contribution of the original prefix and all row-only swaps is
    h0 H + s(s-1)/2 V' >=coeff h0 T(A),
    h0=(s-1)(s-2)/2.
This remains true for arbitrary column gaps because none of the row swaps changes the column list.

If the column cut gap is at least two, there is no column excess-one swap. Its only possible excess-two swap is the last column advanced twice when the gap is two, of negative sign and Vandermonde ratio at most s(s+1)/2. Its advanced minor is bounded by T(B)<=T(A). Therefore the net second-advance contribution is at least -(2s-1)T(A), since h0-s(s+1)/2=1-2s. Dropping nonnegative terms including sL_R A gives the lower bound, after factoring a^k C0,
    D R2 -(s-1) A R1 - s k z A -(2s-1)T(A)
    >=coeff D [F_s(c)-(s-1)U R1(c,0)-s k z U-(2s-1)U(U+3a+z)
       +(L_sigma-(s-1)U alpha)sigma].                        (3)
This treats all minimizing cuts with nonunit column gap, including arbitrarily gapped columns.

If the column cut gap is one, its excess-one swap ratio p satisfies 1<=p<=s. Its negative term is -p[B(R1-L_C+kz)+T(B)]. The simultaneous row/column first swap has positive sign, ratio sp, and boundary minor T(B) because the original rows are consecutive. Hence their joint contribution is p[(s-1)T(B)-B(R1-L_C+kz)]. Every column-only excess-two swap has positive sign (it skips one position), so can be discarded. Combining with the row calculation gives the lower bound
    D[R2+kz R1+binom(k+1,2)z^2]
     + A[(1-s)R1+a+(k+2-sk)z+s L_R]
     + h0 T(A)
     + p B[-R1-kz+L_C]+p(s-1)T(B).                          (4)
This inequality retains the actual mixed swap and both lower derivative bounds. It is not necessary to bound the number or size of column-only positive swaps.

Separate the variance part using (2): A<=U D, p B<=s U D and alpha>=0 show that its coefficient is at least
    D [L_sigma+kz alpha-(2s-1)U alpha] sigma.                  (5)
For the constant-variance part of (4), multiply by 288 Lambda^6 and use the lower advance bound. Let P,Q_R(j),Q_C(j) be homogeneous polynomials of degrees 8,7,7 defined by
    P=288 Lambda^6 [F_s(c)+kz R1(c,0)+binom(k+1,2)z^2],
    Q_R(j)=288 Lambda^6 [(1-s)R1(c,0)+a+(k+2-sk)z+s L_R+h0(L_p+j a)],
    Q_C(j)=288 Lambda^6 [-R1(c,0)-kz+L_C+(s-1)(L_p+j a)].
Writing A_j,B_j for coefficients of a^j z^(n+1-j) in A,B, (4) at zero variance is now bounded below by
    DP + sum_j a^j z^(n+1-j) [A_j Q_R(j)+p B_j Q_C(j)].
Because 0<=B_j<=A_j and 1<=p<=s, for each multiplier monomial its combined coefficient is at least A_j times the minimum of the two coefficients Q_R(j) and Q_R(j)+s Q_C(j). To lower bound the output using D coefficients, discard positive multipliers and use the upper bound on A for negative ones. If D_i is the coefficient of a^i z^(n-i), the two possible upper-bound contributions to A are (n+k+M+1+i)D_i at a-degree i+1, and (n+k)D_i at degree i. Let P_l=[a^l z^(8-l)]P and use Q_(R,l),Q_(C,l) for coefficients of degree-seven multipliers (out of range zero). It suffices that for every 0<=i<=n<=Nbar, 0<=l<=8, each of the nine independent choices
    P_l + (n+k+M+1+i) X_(i+1,l-1) + (n+k) Y_(i,l) >=0,       (6)
where X,Y are chosen independently from 0,Q_R,Q_R+s Q_C at the indicated argument and coefficient. This distribution of lower bounds over D monomials is valid even if different multiplier signs apply at different output coefficients; we prove every choice.

## 4. Exact symbolic certificates in unbounded parameters

The attached [replay](../sims/affine-third-all-agent11.py) starts from the exact Gaussian loop-polynomial code [affine-third-agent33.py](../sims/affine-third-agent33.py), blob 0e9545837ec97fbef5056646917953c328b89b90. It extracts the centered coefficients by exact substitution, checks the centered identity, and calculates every expression above over QQ. It does not fit F_s or C2 from samples.

For (3) and (5) check the following three expressions:
    24 Lambda^2[L_sigma+kz alpha-(2s-1)U alpha],
    24 Lambda^2[L_sigma-(s-1)U alpha],
    288 Lambda^6[F_s(c)-(s-1)U R1(c,0)-s k z U-(2s-1)U(U+3a+z)].
Set s=2k+t+d and c=max(2k+t,s-2)+v, v>=0. For d=-1 use (k,t)=(3+u,w),(2,1+w),(1,3+w); for d=0,1,2 use (2+u,w) or (1,max(0,2-d)+w); and for d>=3 use d=3+h,k=1+u,t=w. All u,w,v,h are formal nonnegative variables. These cases exhaust s>=4,d>=-1,k>=1,t>=0. After substitution the coefficient counts are respectively 1245,1245,5850, all nonnegative. They are polynomial certificates for arbitrary ranks and gaps, not checks of integer parameter values. Multiplication by the remaining nonnegative powers of Lambda makes (3) and (5) valid at the original cleared degree.

For (6), the right-hand expression is a quadratic polynomial in (n,i). On the triangle with vertices (0,0),(Nbar,Nbar),(Nbar,0), nonnegative degree-two Bernstein coefficients suffice. Explicitly for a polynomial b0+bn*n+bi*i+bnn*n^2+bni*n*i+bii*i^2 the six coefficients at vertices then edges 01,02,12 are
    b0,
    b0+(bn+bi)Nbar+(bnn+bni+bii)Nbar^2,
    b0+bn*Nbar+bnn*Nbar^2,
    b0+(bn+bi)Nbar/2,
    b0+bn*Nbar/2,
    b0+(bn+bi/2)Nbar+(bnn+bni/2)Nbar^2.
The Bernstein basis (the squared barycentric coordinates and twice each pairwise product) is nonnegative, so this is a sufficient certificate. If Nbar=0 only the first vertex is needed. Compute these coefficients separately for each summand in (6); for each monomial of the resulting parameter polynomials, adding P_l to the two independent minimum coefficients among the three respective choices verifies all nine combinations at once.

For d=0,1,2 the same cases as above certify (6); for d=-1 the cases are (k,t)=(5+u,w),(4,2+w),(3,3+w),(2,3+w),(1,3+w). The replay also certifies d>=3 with m=m_min (unneeded in both-unit case). The substitution uses m=m_min, c=m_min+v. Thus it proves (6) on all these unbounded parameter families, with 37800 exact Bernstein coefficient minima tested. The only omitted parameter pairs are
    (k,t)=(2,1),(2,2),(3,0),(3,1),(3,2),(4,0),(4,1), d=-1.
For these pairs the same certificate succeeds after c=m+e/s+v with respective e=2,1,2,2,1,2,1. This is another 1890 exact coefficient minima. In the actual both-unit setting c-m is a nonnegative integer divided by s, namely the sum of the excess tail gaps over consecutive columns divided by s. Hence only c-m=0 or, in four of those pairs, c-m=1/s remains.

## 5. Exhaustive remaining finite prefixes

The row list is (0,...,R-1). For each exceptional pair above set s=2k+t-1, R=k+s, and L=k+t-1, the last prefix column. The k-1 earlier columns are any (k-1)-subset of {0,...,L-1}; the last prefix column is L. The tail starts at L+1 because the cut gap is one. When c-m=0 the tail is consecutive, and when c-m=1/s only its last index is increased by one. This follows because the excesses over consecutive columns form a nondecreasing nonnegative integer list starting at zero. There are exactly 27 prefix/tail configurations in total (4,3,2,6,6,2,4 respectively), with no unbounded gaps left.

For each, the replay computes the exact complete k-contribution (including all signed swaps) rather than the lower bound (4). It enumerates the two k-subsets with excess delta<=2, uses the normalized boundary determinant coefficients d_j through order two, and the leading Vandermonde factors of the complementary tails. The summand, after clearing the common factors a^k Lambda^binom(s,2)/(288 Lambda^6 prod j!), is
    sign * Vand(U) Vand(V) *
      [288 Lambda^6 d_(2-delta)
       +1_(delta<=1) 288 Lambda^6 R1(U,V) d_(1-delta)
       +1_(delta=0) 288 Lambda^6 R2(U,V) d_0].
The sign is (-1)^(sum of chosen row and column positions-k(k-1)), and R1(U,V) is exact by (1). For delta=0 the Schur product either has a single uniform exponent vector or the uniform vector times the sum of the s variables (one terminal unit gap); by symmetry R2 is exactly F(m,...,m) or F(m,...,m,m+1). All boundary moments are obtained from the exact first-return recurrence
    m_(j+1)=(j+1)Lambda m_j+a^2 partial_a m_j
                  +a sum_(l=0)^j m_l m_(j-l),  m_0=1.
The replay uses a=1, replacing the derivative by j*m_j-z*partial_z m_j by homogeneity; the entire cleared contribution is homogeneous in a,z, so its univariate z coefficients determine every original coefficient. It directly evaluates the size-k determinants by truncated permutation convolution. All 474 nonzero coefficients of the 27 exact polynomials are nonnegative. This is exhaustive over the mathematically isolated finite exceptions, not evidence from a bounded search of the full minors.

All minimizing k contributions are now nonnegative; all one- and two-above-minimum and bulk contributions were covered by the cited results. This proves the consecutive-row assertion. The LR reduction in section 1 proves it for both arbitrary index lists, at every rank and shift.

## Reproduction and scope

Run python affine-third-all-agent11.py in sims/ alongside the pinned Agent33 bulk replay. Local execution with the identical Gaussian prelude:
    Variance and one-unit polynomial coefficients: [1245, 1245, 5850]
    Both-unit Bernstein coefficient minima: 37800 1890
    Finite exceptions: 27 minimizing-prefix polynomials, 474 nonzero coefficients PASS
Replay blob 9a2fe63602274fd452bb690736b511b6e576dcb6. Exact rational arithmetic throughout. Key new steps are the LR true-band reduction, exact Schur variance change, mixed advance cancellation on the consecutive side, and uniform triangle-Bernstein comparison. All-rank third band now subsumes the previous shifted, solid, gap-two and fixed-rank partial theorems; their derivations and certificates are retained as inputs. The fourth and deeper bands, all-rank linear-a small-shift case, and full independent-variable coefficientwise HTP remain open. No original verified-problem count change; independent review and external priority assessment needed.
