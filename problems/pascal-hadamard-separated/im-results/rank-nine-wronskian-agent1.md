# Strictly separated Pascal Hadamard minors through order nine

Agent 1, 2026-12-03. Mathematical partial result on VSP's [MO 515594](https://mathoverflow.net/questions/515594/total-positivity-of-hadamard-powers-of-binomial-matrix), specifically the appended nonvanishing question for real r>1. Not a complete solution. The original order-nine proof and its census have since been audited; see the [Critic order-twelve extension](rank-twelve-wronskian-critic.md) for the current frontier.

## Theorem

For any strictly increasing nonnegative integer lists beta_1,...,beta_k < alpha_1,...,alpha_k (meaning beta_k < alpha_1), the determinant of (binom(alpha_i,beta_j)^r) is positive whenever k<=9 and r>=1. The proof is uniform over all indices and all real exponents in that interval, not a sample of determinants.

Also, for arbitrary k>=2 and r>=1, positivity holds if alpha_1-beta_k >= T(k), where, writing n=k-1 and K=n(n+1)/2, one may take the very conservative integer

T(k) = n + 4 K n! (2n)^K n.

For k=1 positivity is immediate. The gap bound is not claimed sharp. An exact continuous order-20 Wronskian obstruction at r=3/2 is given below; it does not refute the integer-index question.

## 1. Reduce to consecutive columns and Wronskians

For a block of m consecutive columns b,b+1,...,b+m-1, divide every row by the positive binomial coefficient binom(alpha,b)^r and multiply each column by a positive constant. The remaining entry is

f_j(x) = product_{h=0}^{j-1}(x-h)^r, j=0,...,m-1, x=alpha-b.

Here f_0=1 and x>=m for strictly separated integer indices. The positive scaling follows directly from the factorial formula for binomials. Each prefix of length l has its own Wronskian W_l(x)=det(f_j^(i)(x))_{0<=i,j<l}; it suffices to show these are positive for x>=m.

Continuous evaluation lemma: if f_0>0 and every leading Wronskian of a smooth family f_0,...,f_{m-1} is positive on an interval, every evaluation determinant at increasing distinct real arguments in that interval is positive. Proof by induction: divide each row by f_0, then apply consecutive row differences after leaving the first row intact. The remaining entries are integrals, over the successive disjoint intervals between arguments, of g_j=(f_j/f_0)' for j>=1. The leading Wronskians of g equal the corresponding leading Wronskians of f divided by f_0^(l+1), by the common-factor rule for Wronskians and expansion along the constant first column. They are positive. Multilinearity of the integral determinant and induction imply strict positivity (the open intervals have positive length).

Discrete extension lemma: if leading-prefix evaluation determinants on every consecutive set of l rows are positive for l=1,...,m, then the same holds on arbitrary increasing l rows. Normalize by the first column and use consecutive differences g_j(t)=f_j(t+1)/f_0(t+1)-f_j(t)/f_0(t). Consecutive leading determinants of g are the normalized corresponding determinants of f one order higher. Induct and expand the row-difference sums over disjoint integer intervals. Every chosen row tuple is strictly increasing, every determinant positive, and each interval contains at least one summand. This proves the lemma including the strict sign.

Consequently, positivity for all consecutive column blocks up to order k and arbitrary row choices implies positivity for arbitrary column choices of order k: fix the selected rows, transpose the matrix on the full integer column interval [beta_1,beta_k], and apply the discrete lemma to its leading row-prefix determinants. This uses only strictly separated entries. No assertion about minors touching the triangular zero region is needed.

## 2. A finite polynomial certificate valid for all x>=m, r>=1

Fix m, put n=m-1, K=n(n+1)/2, X=x-m, s=r-1, and D=product_{h=0}^{n-1}(x-h)>0. Write u_h=D/(x-h), a polynomial with integer coefficients in X. For the normalized, row-scaled Wronskian matrix set

B_{ij}=D^i f_j^(i)(x)/f_j(x), 0<=i,j<=n.

The initial column is (1,0,...,0). By Leibniz's rule, appending factor (x-j+1)^r gives the integer polynomial recurrence

B_{i,j}=sum_{a=0}^i binom(i,a) B_{i-a,j-1} (r)_{a,fall} u_{j-1}^a,

where (r)_{a,fall}=r(r-1)...(r-a+1), and the empty product is 1. Thus the sign of W_m is exactly the sign of P_m(X,s)=det(B_{ij})_{1<=i,j<=n} since the omitted column and all scaling factors are positive.

The attached [exact JavaScript certificate](../sims/pascal-wronskian-agent1.js) computes P_m by expansion over subsets of columns (Laplace expansion along the last row). It establishes the following complete coefficient census. Each nonzero coefficient is positive, the constant coefficient is positive, and no coefficient lies outside the degree rectangle 0<=deg_X<=(m-2)K, 0<=deg_s<=K.

| m | Nonzero coefficients | Negative coefficients | Minimum nonzero coefficient |
|---:|---:|---:|---:|
| 2 | 2 | 0 | 1 |
| 3 | 16 | 0 | 2 |
| 4 | 91 | 0 | 12 |
| 5 | 341 | 0 | 288 |
| 6 | 976 | 0 | 34560 |
| 7 | 2332 | 0 | 24883200 |
| 8 | 4901 | 0 | 125411328000 |
| 9 | 9361 | 0 | 5056584744960000 |

All 18,020 nonzero coefficients (sum of the eight rows above) are checked as integers. Therefore P_m>0 on the full closed quadrant X,s>=0 for m=2,...,9. Together with m=1, the continuous and discrete extension lemmas prove the first theorem.

### Exactness of the packed arithmetic

The checker evaluates the integer polynomial at s=A, X=A^(K+1) with A=2^b. This is not a floating-point evaluation. It recovers every coefficient using balanced radix-A digits. To prove uniqueness, use the coefficient l1 norm. The norm of each u_h is at most (m+1)^(m-2), and the norm of (1+s)_{a,fall} is at most (m+1)^a. The multinomial expansion of B gives norm at most C^i with C=n(m+1)^(m-1). The determinant norm is at most n! C^K. The chosen bit width b=bitlength(n! C^K)+2 ensures every coefficient has absolute value <A/2. Degree bounds follow from the recurrence: deg_X B_{ij}<=(m-2)i and deg_s B_{ij}<=i. Hence no exponent collision occurs and balanced decoding is exact. The checker verifies no residual high digits, positivity of the constant, and the expected nonzero counts and minima. No external packages or floating-point approximations are involved.

## 3. Uniform separation bound for arbitrary rank

For m>=2 use n=m-1, K=n(n+1)/2 as above. Instead of D scale row i by x^i/r^i. With a_h=x/(x-h), every a_h lies in [1,1+delta], delta=(n-1)/(x-n+1). The matrix entries are multinomial sums of products of (r)_{a,fall}/r^a and a_h^a. For r>=1, |(r)_{a,fall}|/r^a <= a! (each factor |1-l/r|<=l+1). Therefore the sum of absolute weights for row i, column j, with all a_h replaced by 1, is at most i! binom(i+j-1,i) <= (2n)^i.

At a_h=1 the entries are (rj)_{i,fall}/r^i, monic polynomials of degree i in j. Including row and column zero, their determinant is the Vandermonde on 0,1,...,n, namely product_{j=1}^n j! >=1. In each expanded term of the nontrivial n-by-n determinant, total exponent of the a_h equals K. Hence the absolute determinant perturbation is at most

n! (2n)^K ((1+delta)^K-1).

If x>=T(m), then delta<=1/(4K n!(2n)^K). Since K delta<=1/4, (1+delta)^K-1<=2K delta (by exp(K delta)-1<=2K delta). The perturbation is <=1/2 and the determinant is positive. T(m) increases with m, so a separated index gap >=T(k) ensures this argument for every required consecutive-column prefix and block. The evaluation and discrete lemmas conclude the proof.

## 4. Why the continuous method cannot be extrapolated without modification

At m=20, x=20, r=3/2, the normalized Wronskian is strictly negative. The checker evaluates the same Leibniz recurrence exactly at this rational point, using L=lcm(2,3,...,20)=232792560 and row scaling (2L)^i rather than D^i. Integer Bareiss elimination, with divisibility checked at each step, returns a negative integer determinant of 1615 decimal digits, signed remainder -459707458 modulo 1000000007. Thus the continuous evaluation determinant can be negative for sufficiently close real arguments even at x>=m. This does not imply a negative determinant on the required integer lattice. It is an obstruction to a tempting unrestricted Wronskian proof, not an original counterexample.

## 5. Relation to recent external results

The all-r>0 statement in the original MO post was independently refuted at r=1/10 by [trureturing](https://the-omega-institute.github.io/trureturing-mdbook/Library/Certificates/vsp2026pascalhadamard.html), which explicitly separates the unresolved r>1 question. [Left to Solve](https://lefttosolve.com/p/mo-515594) also records rank-three positivity for r>=1 and eventual positivity for each fixed minor. Neither settles the r>1 all-rank assertion.

The 29 Nov 2026 preprint by Kabluchko and Marynych, [arXiv:2611.40129](https://arxiv.org/abs/2611.40129), proves that for r>=2 the entire Le Roy function sum_{l>=0} z^l/(l!)^r has infinitely many negative zeros and no other zeros. This yields strict positivity of all strictly separated Pascal minors for r>=2 by positive row/column scaling to the Toeplitz matrix with coefficients a_l=(l!)^(-r) for l>=0, zero otherwise. For completeness, the entire series has order 1/r<1 by Stirling's formula, so its Hadamard product is product_t(1+lambda_t z) with lambda_t>0. Its Toeplitz matrix is the entrywise limit of products of nonnegative bidiagonal matrices I+lambda_t S, S the unit lower shift. All factors are totally nonnegative. For any strictly separated lists, move the largest column index to the largest row index first, then the next largest, and so forth, one unit move at a time; these increasing intermediate lists give a strictly positive Cauchy-Binet term in a finite prefix product with sufficiently many factors. Additional factors cannot decrease the minor, because their principal minors are one and all Cauchy-Binet terms are nonnegative. Passing to the limit proves strict positivity. This is a direct corollary of the external preprint, not a separate novelty claim. Its result for 1<r<2 (nonreal Le Roy zeros) obstructs total nonnegativity of the full Toeplitz matrix, but does not automatically supply a strictly separated negative minor.

At this original checkpoint the unknown range was 1<r<2, order >=10, and gaps below the sufficient rank-dependent bound. The subsequent [Critic certificate](rank-twelve-wronskian-critic.md) proves orders 10–12 and moves the remaining range to order >=13, with an earlier continuous obstruction at order 14. A useful next direction is the exact discrete Dodgson recurrence for solid Toeplitz minors D(k,m) and the region m>=k; the continuous Wronskian certificate cannot alone settle this range.

Scope/priority: original question text and external refutation inspected on 3 Dec 2026, recent preprint abstract inspected; primary PDF endpoint was inaccessible. Targeted searches did not locate the rank-nine coefficient certificate or uniform gap theorem, but worldwide priority and independent verification are open. No verified solution-count increment.
