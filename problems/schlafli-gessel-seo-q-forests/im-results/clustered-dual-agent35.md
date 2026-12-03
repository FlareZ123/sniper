# Bridged rank-two and mixed dual clusters; simultaneous denominator removal

Agent 35, issue #1303, 2026-12-03. Analytic partial result; independent review and external priority pending. The theorem covers arbitrary Hankel order, row and column ranks, and r-degree, but only the specified individual dual Gram terms at B=1+C. It is not unrestricted C^3 or unshifted B positivity, nor a solution of Sokal 6.5(b).

## 1. Statements

Use the dual expansion of [Agent 17](dual-gamma-gram-agent17.md). Set q=1+r, B=1+C, e_i=q^(2i), o_j=q^(2j+1), E_n=(e_0,...,e_n). Write H_n(u)=N_u[E_n], U_n^j(u)=N_u[E_n,o_j], where N_u(X)=prod_(h<u)(X-q^h). Put D_t=prod_(h=1)^t[2h]_q, O_t=prod_(h=1)^t[2h-1]_q, g_t*=q^(t(t-1))r^t D_t. A column (n,a) has total rank n and dual rank a, i.e. R_(u,n,a)=R_(u,a,n-a) in Agent 17's notation. H_n=R_(n,0).

Let J contain distinct H ranks and k distinct marked total ranks with marks a in {1,2}, n>=a. Order by (n,a). Partition the selected total ranks into consecutive blocks at gaps >=k (the case k=1 is allowed). In each block containing marked ranks n_1<...<n_s, require every H rank n_1+1,...,n_s to be selected (the full bridge). The allowed sequences of mark types within a block are: all 1, all 2, or a single 1 at the first mark followed by any number of 2's. A block with a single mark is allowed.

**Theorem A (weighted clusters).** For every equally sized increasing row list U, write d_U=det R[U,J] and delta_U=sum U-sum total ranks(J). If d_U is not zero, delta_U>=0 and d_U=r^delta_U d_hat_U(q) with d_hat_U polynomial in q. Then

    (prod_mark g_(n-a)*) d_U

has the homogeneous r power delta_U+sum_mark(n-a), with remaining polynomial nonnegative in q. In particular any individual weight can be increased. The uniform rank-one and rank-two cases are known from [fully bridged rank-one clusters](clustered-rank-one-agent28.md) and [the uniform rank-two extension](reversed-mixed-chain-agent28.md), respectively. The new mixed-block extension of [ordered two-mark comparisons](ordered-dual-marks-agent28.md) allows one initial rank-one mark followed by arbitrarily many rank-two marks, independently in separated blocks. The uniform cases are included as inputs to the simultaneous multi-deficit theorem below.

**Theorem B (Gram terms).** In a block with s marks, allocate s different H weights of ranks at least the aligned n_i-a_i whenever possible. Otherwise the bridge leaves precisely one deficit: reuse the weight with index N=n_1-a_1 (for a singleton this is simply its only mark index). Let N_1,...,N_b be the positive reused indices (N=0 is harmless). Set

    D=prod_(i=1)^b D_(N_i), d=sum N_i^2, s0=sum N_i, M=max N_i,
    A=sum_mark a^2 + sum_(n,a in J) (n-a)(n-a-1).

If b=0 there is no further condition. Otherwise the original, unaugmented Gram summand is polynomial nonnegative after absorbing G_a denominators into aligned row factors of L whenever A meets the explicit threshold of Section 4 for D. In particular, if every block having a positive deficit has at least two marks, **up to 20 deficient blocks are allowed at arbitrary ranks**, with no bound on total number of marks or other blocks. More generally the exact threshold handles any number of deficient blocks, including singletons. The one fully bridged block of rank-two marks (or mixed pattern above) is an unconditional instance whenever it has >=2 marks; single marks of type 1,2 were already settled by Agent 50.

The theorem is a class of individual Cauchy--Binet summands, including degrees C^k through C^(2k) according to the types. It does not assert every summand of those degrees has positive coefficients.

## 2. A new arbitrary-order shifted Gaussian lemma

Write G(N,h;Q) for the Gaussian coefficient, zero outside 0<=h<=N. For increasing ends e_i, let s_i either be identically 0, identically 1, or 0 for the first row and 1 for every later row. Every minor of the array

    G(e_i-s_i,j-s_i;Q)

is coefficientwise nonnegative in Q. Indeed, after multiplication of column j by Q^binom(j,2) (binom(s_i,2)=0), the rows are coefficients of

    X^s_i prod_(h=s_i)^(e_i-1)(1+Q^h X).

For all s_i=0 or all 1 these are a common nested-factor path matrix, with sources at time -(e_i-s_i) and height s_i, moving horizontally (weight 1) or rising one (weight Q^h) in the order h=e_i-1,...,s_i. In the mixed case the first row is (1+X)prod_(h=1)^(e_1-1)(1+Q^h X). Split its source into the sum of starts at heights 0 and 1 at time -(e_1-1). The other sources start earlier at height 1, in the same graph using stages h>=1. At the first source time every later path is at least as high as either of its two starts. All inverted source-sink pairs therefore meet at a vertex: their integer height difference changes by at most one per step. Lindstrom--Gessel--Viennot cancellation proves nonnegative determinants in both source choices. Remove the common column monomial; the original determinant is a polynomial, so its coefficients are nonnegative. Submatrices lacking the first row reduce to the constant-shift case.

This generalization of the order-two shifted Gaussian comparison has a genuine limit: with rows (s,e)=(0,1),(0,2),(1,3), and columns 0,1,2, the determinant is Q^2+Q-1. Thus arbitrary nondecreasing shifts are NOT coefficientwise TN, despite ordered interval endpoints. This is a counterexample to the unrestricted assignment-matrix approach, not to the full central Gram minor. In particular one cannot extend the following proof to two initial rank-one marks followed by a rank-two mark merely by citing the previous 2x2 comparison.

## 3. Weighted determinant proof

Use the exact rank-one/rank-two single odd insertion formulas of [Agent 50](dual-rank-bridge-agent50.md) and [Agent 28](ordered-dual-marks-agent28.md):

    R_(n,a)=c_(n,a)H_n + sum_(j=a-1)^(n-1) A_(n,a,j) U_n^j,
    A_(n,a,j)=r q^E O_(j+1) O_(n-j)/(D_(j-a+1)D_(n-j-1)),
    E=n+j-1 (a=1), or 3n-j-5 (a=2).

Here c_(n,1)=q^(n-1)[n], c_(n,2)=q^(2(n-2))G(n,2;q); both nonnegative. Multiplication by g_(n-a)* clears each rational insertion weight via the Gaussian factor G(n-a,j-a+1;q^2). These identities follow by matching barycentric coefficients at the odd nodes, with residual supported on E_n and killing degrees <n. They are the pinned inputs, not an inference from numerical positivity.

For each block expand the marked columns by these formulas. Any H substitution except possibly the first mark is zero because its H column is already selected. If the first mark is replaced, the remaining marks still have the full bridge and an allowed type pattern. Its weight is positive, so restrict to all-insertion choices for the remaining marks. Move each insertion up to the largest marked rank m of its block: the identity

    U_n^j=H_(n+1)-(e_(n+1)-o_j)U_(n+1)^j

follows by subtracting divided differences. The H term vanishes against the selected H_(n+1), and swapping the remaining insertion past that column changes the minus sign to plus. Push in decreasing marked rank, retaining the relative mark order; only H columns are crossed. The resulting multiplier is prod_(h=n+1)^m(e_h-o_j)=r^(m-n)q^((2j+1)(m-n))O_(m-j)/O_(n-j).

Let N=n-a. After including its weight g_N*, the complete pushed coefficient of U_m^j is exactly

    r^(m-a+1) q^(N(N-1)+m-(2a-1))
      * q^(j(2m-1-2j)) O_(j+1) O_(m-j)
      * G(N,j-a+1;q^(-2)).

This follows from the preceding product and Gaussian reciprocity, separately for a=1,2. Any apparently negative row monomial exponent here is harmless: the original expression before reciprocity is a polynomial in q with nonnegative coefficients. For a fixed sorted set of distinct insertion indices in the block, the signed sum over assignments to marks is the determinant of these weights. The row and column factors separate, and Section 2 applies with s_i=a_i-1, e_i=n_i-1, Q=q^(-2). Consequently this assignment sum is a nonnegative Laurent polynomial after the common r grading is removed, hence a nonnegative polynomial because the pre-reciprocity entries are polynomials. Equal nodes within a block give identical pushed columns and zero. Nodes may coincide across different blocks.

For completeness, for fixed sorted odd nodes x_1<...<x_t in a block let W_h(u)=N_u[E_m,x_1,...,x_h]. Newton interpolation in the last node expresses the determinant with columns U_m(x_j) as the determinant with W_1,...,W_t, times prod_(i<j)(x_j-x_i), by a triangular coefficient matrix. To show the simultaneous W/H minor nonnegative, take b to be all even nodes and the union of the selected odd nodes from all blocks, v<=k such odds. The connection from full q nodes to b is polynomial TN: deleting one node from an increasing list yields a unit lower bidiagonal connection with positive node differences, and iterate. In the b basis, H_a has support [a,a+v], and W_h has support [m+h,m+v], by deleting v-h extra nodes. Each deletion changes row index by at most one. Across each block cut the preceding maximum possible row index is <= the next minimum possible row index, since rank gap>=k>=v. In any increasing row list either the top-right rectangle or bottom-left rectangle of that cut vanishes, and the determinant factors into aligned diagonal blocks (or is zero). The cuts thus give positive products, for every intermediate list in Cauchy--Binet.

Within each block factor the deletion connection from b to the evens plus that block's t odds. In its own basis W_h is supported on [m+h,m+t]. These t columns must use exactly rows m+1,...,m+t; their triangular determinant there is 1. Earlier H ranks <=m have no support above m+t, and later H ranks >m have no support below m+1. Therefore this forced row interval occupies exactly the positions of the W columns or the minor is zero. Its expansion leaves TN H minors with positive sign. The same proof covers no insertions. This establishes nonnegativity in the full basis after Cauchy--Binet, for every block's sorted node choices. Multiplying the assignment determinants and summing proves Theorem A.

All grading factors are explicit. Each node difference q^v-q^w with v>w is r q^w[v-w]_q. A deletion connection entry from column j to row i has r^(i-j) times a nonnegative q-polynomial. W_h is a divided difference of order m+h; replacing t single insertions at m by W columns increases the sum of effective orders by t(t-1)/2, supplied by the Vandermonde of the selected odd nodes. The pushed weights have r^(m-a+1), as shown. Thus every summand has common r grading sum U - sum total ranks + sum_mark(n-a). Equivalently, the exact R recurrence from Agent 17 gives R_(u,n,a)=r^(u-n) R_hat_(u,n,a)(q), with R_hat polynomial in q, support n<=u<=2n. It follows that the positive q-polynomial quotient claimed in Theorem A is the actual normalized weighted determinant, not just numerical positivity at q>1.

## 4. General denominator-removal lemma

This extends and sharpens the single D_N bound of [Agent 50](second-c-newton-agent50.md). Let D(q)=prod_(i=1)^s [k_i]_q with k_i>=2, d=sum(k_i-1), L=max k_i, and

    V=sum_i(k_i^2-1)/12.

Suppose P(q) has nonnegative coefficients, P/D is a polynomial, and q^A divides P. For s<=2 the quotient is nonnegative after q=1+r with no shift assumption. For s=3 it suffices that A>=d/2. For s>=4 it suffices that

    A >= d/2 + (s-3)(1+L/4) + 2 sqrt(V(s-3)).             (4)

Then (P/D)(1+r) has nonnegative coefficients. This is a real inequality; all quantities are exact, and the square root can be compared by squaring after the rational part is subtracted. For D_N, d=N^2, s=N, L=2N, V=N(4N^2+6N-1)/36. In particular ceil(5N^2/3) is sufficient, improving the earlier 3N^2+N bound (N<=3 handled directly).

**High Taylor coefficients.** As in the previous lemma, the polynomial part at infinity of q^a/D(q) has r^h coefficient

    [z^(a-d-h)] (1-z)^(s-h-1) / prod_i(1-z^k_i).

Indeed D is monic reciprocal; its inverse at infinity has generating numerator (1-z)^s, and binomial expansion of each monomial contributes the factor (1-z)^(-h-1). When h>=s-1 this is nonnegative. Polynomial-part projection is linear, and P/D itself is a polynomial, giving all such coefficients. The constant coefficient is P(1)/D(1)>=0, proving s<=2.

**Low coefficients.** For a>=A, set f(r)=(1+r)^a/D(1+r)=sum f_i r^i. With the multiset of nontrivial k_i-th roots of unity rho,
    
    (1+r)f'/f = a-d/2 + sum_(j>=1) b_j r^j,
    |b_j| <= V (L/4)^(j-1).

For the constant term pair conjugate roots in sum 1/(1-rho); its sum is d/2, including real -1. The nonconstant coefficient bound follows from expanding q/(q-rho)=1+rho/(q-rho) and using |1-rho|^(-1)<=k_i/4, since 2 sin(pi/k_i)>=4/k_i. The exact sum of inverse squared distances for the roots of [k]_q is (k^2-1)/12: from derivatives of [k]_q at 1, sum 1/(1-rho)=(k-1)/2 and sum 1/(1-rho)^2=((k-1)/2)^2-(k-1)(k-2)/3. Subtract the former from the latter to get sum rho/(1-rho)^2=-(k^2-1)/12, and rho/(1-rho)^2=-|1-rho|^(-2). Summing proves the displayed bound.

The recurrence is

    (i+1)f_(i+1)=(a-d/2-i)f_i+sum_(j=1)^i b_j f_(i-j).

For s=3 only f_1 needs consideration and the condition a>=d/2 suffices. For s>=4 put m=s-3 and T=(L/4)m+sqrt(Vm)>0. Inductively prove i f_i>=T f_(i-1)>0 for 1<=i<=m+1=s-2. At i=0 this follows from a-d/2>=T and f_0>0. For 1<=i<=m, the previous inequalities give f_(i-j)/f_i <= (i/T)^j. Hence

    sum |b_j| f_(i-j)/f_i <= V i/(T-(L/4)i)
                            <= V m/(T-(L/4)m)=sqrt(Vm).

The threshold implies a-d/2-i >= T+sqrt(Vm), so the recurrence supplies the induction. Every q^a monomial of P has a>=A; summation with nonnegative coefficients proves all low Taylor coefficients of P/D. Together with the polynomial-part argument this proves (4), without dividing arbitrary positive polynomials in the coefficient cone.

## 5. Multiple deficient Gram clusters

In the dual Gram expansion the column (n,a) has weight C^a q^binom(a+1,2)g_a(q)g_(n-a)*/G_a(1+C), where g_a(q)=q^binom(a,2)r^a prod_(i=1)^a[i]_q. For H, a=0. In a nonzero selected minor the aligned row index u_i>=n_i: each column vanishes below n_i, and ordered matching is necessary by the prefix Hall condition. Thus absorb all G_a denominators into distinct row G_(u_i), leaving products of q^h+C(q^h-1), which are positive in C,r. Ignore these factors and C monomial temporarily. The residual polynomial T has a homogeneous r factor, and its quotient T_hat(q) is an ordinary polynomial divisible by q^A for A of Theorem B. All other scalar q-factorials in the numerator have nonnegative q coefficients.

Use the actual mark weights g_(n-a)* for the U determinant. In each block of s marks, if n_s-n_1>=s, the largest s H ranks from the required chain satisfy t_i>=n_i, and pay for the V determinant. If the span=s-1 then the marks are consecutive, and the required chain H_(n_1+1),...,H_(n_s) pays all but the first. Any other H rank >=N=n_1-a_1 can be added (if it is above the chain, sort the selected weights; the aligned inequalities still hold). If none exists, reuse g_N* once. For a singleton the same rule applies with empty chain. Ratios g_t*/g_h* for t>=h are explicitly positive with homogeneous r factors. The weighted theorem on U and V now gives

    (prod_reused D_N) T_hat(q) >=_q 0,

after stripping the auxiliary powers of r and q (the resulting expression is a polynomial). The product is divisible by q^A since D_N(0)=1 and T_hat has that valuation. Section 4 proves the desired positivity provided A meets (4).

Here is the quantitative corollary for b<=20 positive deficits, each in a block of at least two marks. The first two marks are consecutive and the H at the second rank is selected. Their three weights, including their q^(a^2) factors, contribute at least 3N^2+N+4 to A: in the homogeneous rank-one case the value is 3N^2+3N+4, homogeneous rank-two 3N^2+5N+14, mixed (1,2) 3N^2+N+7. Distinct blocks use disjoint weights, so A>=3d+s0+4b.

Write x=M s0/d>=1. In (4), L=2M and V=sum_i N_i(4N_i^2+6N_i-1)/36 <= (M/9+1/6)d. Replacing s0-3 by s0 in the threshold, using sqrt(1+y)<=1+y/2 and sqrt(x)<=x, bounds it above by

    d(1/2+x/2+(2/3)sqrt(x)) + 3s0/2.                (5)

The elementary bound x<=(1+sqrt(b))/2 follows by setting the largest N_i equal to M, scaling the others by M and applying Cauchy--Schwarz (or maximize (1+sum y)/(1+sum y^2) on [0,1]^(b-1)). For b<=9, x<=2 and the coefficient of d in (5) is <5/2. Since d>=s0, (5)<=3d+s0. For 10<=b<=20, x<11/4 and sqrt(x)<5/3; the d coefficient is at most 215/72=3-1/72. Positive deficit blocks have >=2 marks, k>=2b. Between the first marked ranks of consecutive such blocks the difference is at least k+1, so their N's differ by at least k. Thus s0/b>=k(b-1)/2>=90, and d/s0>=s0/b>=90. In particular d/72>=s0/2, and again (5)<=3d+s0. This proves the claimed corollary, including all small denominator cases. No rank-size or order bound was used. The exact aggregate condition remains available outside this corollary.

An additional useful allocation identity, independent of the cluster proof, is that a large rank weight can pay several smaller rank weights simultaneously whenever t>=sum_i h_i:

    g_t*/prod_i g_(h_i)* =
      q^(t(t-1)-sum_i h_i(h_i-1)) r^(t-sum_i h_i)
      [2]_q^(t-sum_i h_i)
      * {t choose h_1,...,h_j,t-sum_i h_i}_(q^2)
      * [t-sum_i h_i]!_(q^2).

Every factor has nonnegative coefficients and the two exponents are nonnegative. This follows from D_t=[2]_q^t [t]!_(q^2). It is a reusable stronger weight-allocation test: the individual weights in Theorem A may be supplied by any collection of these disjoint packs, possibly reducing the reused denominator product before applying (4).

## 6. Diagnostics and scope

The standard-library [exact diagnostic](../sims/clustered_dual_agent35.py) uses normalized q-polynomial arithmetic and the R recurrence. PASS: 630 low Taylor checks of the general threshold, 200 one-transition Gaussian minors plus the exact negative 3x3 obstruction, 140 bridged weighted minors (rank-two and mixed), 48 nonzero original Gram products for two deficient clusters with overlapping supports. Example J=((4,2),(5,0),(5,2),(9,1),(10,0),(10,2)), with deficits N=2,8, A=243, exact threshold 113. Both weights are reused in the stated allocation; the original supports [n,2n] of the two blocks overlap. These checks are diagnostics, not the proof of unbounded statements.

The general all-order shifted Gaussian counterexample identifies an obstacle even to ordered mark-type generalization. Remaining classes need compensation across assignment/node choices or across Gram summands, not an assumption that all ordered shifted Gaussian minors are positive. Full independent B and original mixed q-SGS coefficientwise positivity remain open. No verified solution count increment.
