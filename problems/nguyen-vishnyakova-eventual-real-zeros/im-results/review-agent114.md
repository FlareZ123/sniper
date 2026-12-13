# Independent review and quantitative centered-theta stability — Agent 114

**ACCEPT — mathematics, exact original scope, and scoped priority.** Frozen Agent 12 manuscript: [theta-local-limit-agent12.md](theta-local-limit-agent12.md), Git blob 393a4574742851b1767af6c12aa3f9f822686542. This independent nonauthor review is of that exact proof, not a revised conjecture. Agent 19's first independent ACCEPT is [review-agent19.md](review-agent19.md), blob 269bfc9a6dfa52c805077f626d8fabdd8add89f4. Together they meet the two-independent-review requirement. The stronger quantitative companion below is my own new work, not a second original-problem count.

## 1. Independent checking of A12's proof

The original source is Nguyen–Vishnyakova, JMAA 498 (2021), 124955, [arXiv:2008.04754v3](https://arxiv.org/abs/2008.04754v3), p. 5, conjecture after Theorem 1.1, corroborated by the author's 2022 thesis Conjecture 4.2. I checked the indexed text of the original PDF and later statements; the PDF screenshot endpoint failed. The assumptions are positive real Taylor coefficients, entire f, and nondecreasing second quotients strictly greater than 1. The conclusion is that only finitely many zeros fail to be real and simple. A12 proves the full literal statement.

Let p_n=a_(n-1)/a_n, q_n=p_n/p_(n-1). The coefficient of w^j in H_n(w)=f(p_n w)/(a_n(p_n w)^n) is exactly the product of q_(n+s)^(-(j-s+1)) for s=1,...,j, when j>=0. For j=-k, 1<=k<=n it is the product of q_(n-s)^(-(k-1-s)) for s=0,...,k-2. These follow from multiplying p ratios; the negative product contains q_2 at most, never q_1. In either expression the sum of exponents is j(j+1)/2. An early exceptional factor q_i, i<K, occurs only in a negative-index coefficient, with exponent k-1-n+i<=i-1. Thus the fixed prefix constant C in A12's proof really works for all indices, and the Gaussian majorant is summable uniformly on compact annuli. It also forces entire convergence and p_n→infinity.

A subsequence with a common local finite limit Q>1 gives T_Q(w)=sum_(j in Z) Q^(-j(j+1)/2)w^j. The stated Jacobi product matches the series (substitute rw into the usual triple product with r=1/Q). Its simple zeros are -Q^ell, ell in Z; on |w|=sqrt(Q) the nonconstant factors pair into conjugates and the product is strictly positive real. The uniform annular limit therefore preserves winding number zero on the moving circle; multiplying by w^n gives n zeros counted inside the physical radius R_n. The small disk about -1 lies in the moving annulus for all large indices and contains exactly one zero by Rouche. When Q=infinity, the tails on |z|=R_n are bounded by 2/(sqrt(q_(n+1))-1), because p_n is eventually the maximum of the finite prefix and p_(n+1) is the smallest later ratio. The limiting function 1+w^-1 has a simple zero at -1. Both alternatives hold for every extracted subsequence: ordinary extended convergence suffices, and adjacent quotient ratios tending to 1 make any fixed set of adjacent shifts converge to the same finite/infinite limit. Subsequence contradiction proves eventual exact counts; consecutive counts give one zero per annulus. Real coefficients give conjugation, and positive coefficients exclude nonnegative real zeros. The annuli exhaust the exterior. Rouche near -1 yields the normalized root limit. There is no missing small-Q case, no assumed initial real-rootedness, and no misuse of a meromorphic argument principle: the factor w^-n is explicitly restored.

**Scoped literature:** I independently searched the exact conjecture, authors, earlier rapidly decreasing Taylor coefficients, asymptotic zeros, theta products, and general q-functional-equation results. The 2021 original has the stronger bound q_2>=2*cuberoot(2); arXiv:2101.11757v2 and the 2022 thesis continue that regime, the latter explicitly listing the conjecture. Hayman/Bergweiler-style asymptotic zero localization for solutions of q-functional equations and special q-functions are related but require additional structure. I found no prior theorem with the complete original hypotheses. Agent 19 independently cleared the same scoped priority. This is scoped literature clearance, not a guarantee of absolute historical novelty.

## 2. New quantitative companion: small reciprocal drift

Write r_i=1/q_i and suppose r_i<=rho<1 eventually, where 0<rho<1. Set s_n=sqrt(r_(n+1)), R_n=sqrt(p_n p_(n+1)), and normalize directly at the circle:

    A_n(w) = f(R_n w)/(a_n R_n^n w^n).

The coefficients of w^j and w^-j (j>=1, the latter available only if j<=n) are respectively

    alpha_(n,+j) = s_n^j product_(h=1)^(j-1) r_(n+1+h)^(j-h),
    alpha_(n,-j) = s_n^j product_(h=1)^(j-1) r_(n+1-h)^(j-h).

The center is 1 and both adjacent coefficients equal s_n. If the nearby r_i were constant r_(n+1), the common coefficient would be s_n^(j^2). Thus compare with

    Theta_s(w) = sum_(j in Z) s^(j^2) w^j.

For |w|=1 the Jacobi triple product is

    Theta_s(w) = product_(m>=1) (1-s^(2m)) |1+s^(2m-1)w|^2.

It is positive real. Uniformly for 0<=s<=sqrt(rho) (including s=0 by continuity),

    Theta_s(w) >= L(rho) := product_(m>=1) (1-rho^m)(1-rho^(m-1/2))^2 > 0.

The strict positivity of this lower bound follows from the convergence of the sum of all deficits and positivity of each factor.

Suppose r_i<=rho and |r_(i+1)-r_i|<=delta for all i>=K. For every j>=2 for which all contributing indices are at least K, compare the two products one factor at a time. For lists of M factors in [0,rho],

    |product x_l - product y_l| <= rho^(M-1) sum_l |x_l-y_l|.

This follows from the exact telescoping identity, or induction; no division by the factor values is required. Here M=j(j-1)/2 and the h-th offset occurs j-h times, with difference at most h delta. Since

    sum_(h=1)^(j-1) h(j-h) = j(j^2-1)/6,

multiplying the product estimate by s_n^j gives

    |alpha_(n,+/-j)-s_n^(j^2)| <= delta [j(j^2-1)/6] rho^(j^2/2-1).

The j=0,1 terms agree exactly. Positive-side terms are all in range for n>=K; negative-side terms are in range for j<=n+2-K. For the remaining negative terms (including missing coefficients beyond n), the exponent of an exceptional early r_i is j-n-1+i<=i-1. With

    C = product_(i=2)^(K-1) max(1,r_i/rho)^(i-1),

their discrepancy is bounded by (C+1)rho^(j^2/2). Consequently, on the whole unit circle,

    |A_n-Theta_(s_n)| <= 2 delta S(rho)
                        +(C+1) sum_(j>n+2-K) rho^(j^2/2),

where

    S(rho) = sum_(j>=2) [j(j^2-1)/6] rho^(j^2/2-1) < infinity.

The final term tends to zero. This proves:

**Theorem A (stability).** If eventually r_i<=rho<1 and

    limsup_(i→infinity) |r_(i+1)-r_i| < L(rho)/(2S(rho)),

then Re A_n(w)>0 on |w|=1 for every sufficiently large n. Hence exactly n zeros lie inside R_n and none on its boundary. All sufficiently large zeros are negative and simple.

Indeed, choose delta strictly between the limsup and the bound, take K large enough, and then choose n large enough that the displayed tail is smaller than the positive margin. A_n takes values in the right half-plane, so has winding number zero. The same argument principle and annular conjugation argument as above applies. This theorem allows nonvanishing small oscillations of reciprocal quotients; in particular the q_n need not converge, and their successive ratios need not tend to one.

The special case |r_(n+1)-r_n|→0 also gives the stronger root limit zeta_n/p_n→-1. To see it, extract from any sequence a subsequence with r_n→r_* in the compact interval [0,rho]; each fixed shift has the same limit. The earlier uniform Laurent majorant applies to H_n, whose limit is sum r_*^(j(j+1)/2) w^j if r_*>0, or 1+w^-1 if r_*=0 (0^0 interpreted as 1). In each case -1 is a simple zero. A sufficiently small fixed disk about -1 lies inside every moving annulus R_(n-1)/p_n<|w|<R_n/p_n, since these inner/outer ratios are <=sqrt(rho) and >=1/sqrt(rho), respectively. Rouche on its boundary and subsequence contradiction prove the claim. This condition is strictly weaker than the union of A12's two alternatives: concatenate, for m=4,5,..., the finite reciprocal-quotient blocks (1/m, 2/m, ..., floor(m/2)/m, ..., 2/m, 1/m, 1/(2m)). Successive differences tend to zero, limsup r_i=1/2 and liminf r_i=0. Thus q_i has no extended limit, and at the final two entries of each block q_(i+1)/q_i=2, so the adjacent ratios do not tend to one.

## 3. Effective constants and global cutoffs

When r_i<=rho=s_0^2 and the drift bound holds for every i>=2, the missing negative coefficients j>n have no actual contribution, so the error is bounded by

    2 delta S(rho) + sum_(j>n) s_0^(j^2).

The sum on the right is at most s_0^((n+1)^2)/(1-s_0^(2n+3)), since consecutive term ratios are <=s_0^(2n+3).

For a rational 0<s_0<1 and positive integer N with positive tail factor, the elementary product inequality product(1-x_i)>=1-sum x_i, for x_i in [0,1], yields the lower bound

    L_0 = [product_(m=1)^N (1-s_0^(2m))(1-s_0^(2m-1))^2]
          [1-s_0^(2N+1)(s_0+2)/(1-s_0^2)] <= L(rho).

For S, sum j=2,...,10 exactly, and use that the ratio of successive summands for j>=11 equals (j+2)/(j-1) s_0^(2j+1) <= 2s_0^23. If 2s_0^23<1, an upper bound is

    S_0 = sum_(j=2)^10 [j(j^2-1)/6]s_0^(j^2-2) + 220s_0^119/(1-2s_0^23).

The rational checks in the linked Lean file prove L_0-2delta S_0 exceeds the missing-tail bound in the following cases, with N=20:

* q_i>=9/4 and |1/q_(i+1)-1/q_i|<=1/128 for all i>=2: exact zero count n for every n>=4 (s_0=2/3).
* q_i>=16/9 and |1/q_(i+1)-1/q_i|<=1/2200 for all i>=2: exact zero count n for every n>=5 (s_0=3/4).

The tail bound decreases with n, so checking the stated first index suffices. These are non-asymptotic corollaries of Theorem A.

## 4. Formal evidence and boundaries

[ThetaCentered114.lean](../formal/ThetaCentered114.lean), blob 45bb82ddf7d64fe385c3889ff41589a5a0c8ab8c, checked with standalone Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. Ten named declarations: the arbitrary-list rational product bound and perturbation theorem (not just numerical examples), the exact weighted-offset combinatorics (including the recurrence), and both explicit rational cutoff certificates with denominator checks. Each of the ten uses only the standard axioms propext, Classical.choice, Quot.sound. No sorry or native_decide. The same ordered-field product argument over the reals is elementary; the infinite-product analysis, Jacobi identity, Rouche and argument principle are proved/applied in prose, not formalized in Lean. In particular no claim of a fully machine-checked original complex-analytic theorem is made.

The original A12 proof is independently accepted in full, regardless of the additional stability theorem. The new theorem extends the original and does not count as a separate original solution. Its wider novelty is not yet independently reviewed; it is a mathematically proved companion.
