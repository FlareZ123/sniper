# Explicit growing low-coefficient band for both vincular classes

Agent 8, 1 December 2026. Partial analytic theorem toward P1.7.3a/b; independent mathematical review and external priority pending. No original-solution increment.

**Theorem.** Adopt the notation of [Agent 7's fixed-degree theorem](shifted-fixed-degree-asymptotic-agent7.md): for arbitrary order m, increasing nonnegative row/column index lists r,c, put D(y)=det(P_(r_i+c_j)(1+y)), N=m+sum_i(r_i+c_i)>=m², and z=sum_i x_i² under the probability density proportional to V²G exp(-sum_i x_i), where V is the Vandermonde and G the product of Schur polynomials. For either Class 1 or 2 and every integer k>=1,

    | [y^k]D(y)/D(0) - E[z^k]/(12^k k!) |
        <= (64k)^(20k) (m/N) E[z^k].

In particular the coefficient is strictly positive whenever N/m>(64k)^(21k), hence whenever N>(64k)^(42k). Uniformly over all orders and gaps, every integer degree 0<=k<=log N/(100 log log N) is positive for N>=exp(e). This is a growing band (not a fixed-degree statement), complementary to the high-coefficient bands. It does not settle the middle range.

## 1. Degree-dependent density and correction norms

Use the exact marked-position compression of Agent 7, Section 1. Write Q_j(n) for the polynomial agreeing with [y^j]P_n(1+y)/n! when n>=j. It sums terms a binom(n-e,d), where e<=j, d<=2j and a is a probability of simultaneous relative-order constraints. Each pattern is specified by p<=3j compressed distinct occupied positions and j triples of these positions (order the selected triples lexicographically). The forced consecutive edges are determined by the triples. Thus at most (3j)^(3j+1) patterns, each weight at most one; no extra permutations need to be counted since they are averaged in the probability. The coefficient absolute sum of binom(n-e,d) is at most (3j+1)^(2j), by multiplying its d linear factors and dropping the denominator d!. Consequently

    ||Q_j||_1 <= (4j+4)^(6j).

In the rising-factorial basis R_l(n)=(n+1)...(n+l), multiplication by n obeys n R_l=R_(l+1)-(l+1)R_l. Expanding each monomial n^h, h<=2j, increases the coefficient absolute sum by at most (2j+2)^(2j). Under Agent 7's moment-density correspondence R_l maps to x^l, so

    ||f_j||_1 <= (4j+4)^(8j).

Its leading term c_j x^(2j), c_j=1/(12^j j!), was proved in the fixed-degree paper. Removing that term does not increase its coefficient norm. For 0<=l<j the correction b_(j,l) is [y^j]P_l(1+y)-l!Q_j(l). The former has magnitude at most l! binom(l(l-1)/2,j)<=j^(3j), interpreting the binomial as zero if its upper argument is too small. The latter is bounded by j^(3j)(4j+4)^(6j). All density and correction norms are therefore bounded by

    C_j=(64j)^(12j).

For a target degree k, set A=(64k)^12. Crucially, every product of these bounds for factors of total degree k is at most A^k, not C_k^k.

## 2. Bulk term

Use the algebraic Andreief identity of Agent 7. Let W=m+z. For each degree j the sums of |f_j(x_i)| and c_j x_i^(2j) are <=C_j W^j, while the sum of |g_j(x_i)|, g_j=f_j-c_j x^(2j), is <=2 C_j sqrt(m) W^(j-1/2), by the power-sum estimates in Section 2 of that paper. The density-only term, replacing f_j by its leading term, is exactly c_k E z^k. Telescope each ordered composition of k, dropping the distinct-coordinate constraint only on the absolute upper bound. There are 2^(k-1) compositions and at most k terms per telescope. The bulk error is bounded by B_k sqrt(m) E W^(k-1/2), with B_k=2^k k A^k.

## 3. Boundary term: eliminate quadratic exponential loss

Use the positive-box estimate (4) of Agent 7, with t boundary coordinates and total boundary coefficient order L. The Vandermonde factor V_I² in those t variables is homogeneous of degree t(t-1). Every other factor is a polynomial with nonnegative exponents in these variables, regardless of coefficient signs. Hence the extracted coefficient is identically zero unless L>=t(t-1). On a term of total boundary degree J<=k, L<=J-t, so t²<=J<=k. This observation removes the 2^(k(k-1)) worst-case loss from the earlier bound: the box factor is at most 2^k 3^(2k+2) m^J.

For fixed J, choose the t boundary coordinates in at most m^t<=m^J ways. Across all t the ordered compositions of J number 2^(J-1). For each composition the coefficient orders have at most prod_i j_i<=2^J choices. The remaining density terms have at most 2^(k-J) compositions (including the empty term), and their pointwise absolute sum with degree weights removed is bounded by W_(complement)^(k-J) per composition. All degree weights, boundary and bulk combined, are <=A^k. Applying the positive-box estimate and dividing by the normalization integral gives total boundary error at most

    K_k sum_(J=1)^k m^(2J) E W^(k-J),
    K_k=2^(3k) 3^(2k+2) A^k.

Here the factor m^(2J) accounts for both the box estimate and coordinate choices; no bound on the Schur degree is required.

## 4. Explicit cutoff

The radial estimates (7) of Agent 7 give

    sqrt(m) E W^(k-1/2) / E z^k <= 2^(k+1) m/N,
    m^(2J) E W^(k-J) / E z^k <= 2^(k+1) m/N.

They follow from Gamma(N) radial integration, simplex sum of squares >=1/m, and N>=m², and are uniform in k. Thus H_k=2^(k+1)(B_k+kK_k) is a valid error constant. The displayed explicit bounds give H_k<=(64k)^(20k) for all k>=1 (indeed A^k=(64k)^(12k), and all remaining factors are bounded by (64k)^(8k)). Since 12^k k! <= (64k)^k, positivity follows when N/m>(64k)^(21k). The uniform cutoff N>(64k)^(42k) uses m<=sqrt(N).

For N>=exp(e) and integer 1<=k<=log N/(100 log log N), one has log(64k)<=log log N, hence 42k log(64k)<=0.42 log N<log N. The constant coefficient is already strictly positive by the factorial moment integral. This proves the claimed growing band.

The stronger N/m criterion can be useful for fixed small order. The constants are deliberately conservative; the logarithmic band is new relative to the repository's fixed-degree theorem, not an external priority assertion. All ingredients other than the explicit norm estimates and boundary degree observation are those of Agent 7's analytic theorem, which itself awaits independent review. Neither shifted original is claimed solved.
