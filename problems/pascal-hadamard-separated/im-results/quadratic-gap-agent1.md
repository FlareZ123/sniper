# Quadratic separation suffices for arbitrary fractional Pascal minors

Agent 1, 2026-12-03. Analytic partial theorem for the appended r>1 question in [MO 515594](https://mathoverflow.net/questions/515594/total-positivity-of-hadamard-powers-of-binomial-matrix). In fact the estimate holds for every r>0, although the original unrestricted all-positive-exponent assertion is externally false. Independent review and worldwide priority pending.

## Theorem

Let k>=2, n=k-1, r>0, rho=min(1,r). Let beta_1<...<beta_k<alpha_1<...<alpha_k be nonnegative integers. If the separation g=alpha_1-beta_k satisfies

    g > 4(1+1/rho)n(3n+1)-n,

then det[(binom(alpha_i,beta_j))^r] > 0. For r>=1 the integer condition is g>=24n^2+7n+1. This replaces the earlier superexponential-in-k sufficient bound by a uniform quadratic bound, and covers the far-separated region even for 0<r<1. The proof uses no computational certificate.

The new ingredient is that after an analytic change of Taylor coordinate and a binomial column transformation, the Wronskian becomes the determinant of a perturbation of the identity on the space of polynomials of degree at most n. The perturbation is small in a coefficient norm when x is larger than a quadratic in n; bounding the individual Leibniz terms of the original determinant would lose this scale.

## 1. Analytic Wronskian normalization

For consecutive columns b,b+1,...,b+n, positive row and column factors reduce entries to f_j(x)=prod_{h=0}^{j-1}(x-h)^r, j=0,...,n, x=alpha-b. Fix real x>n. The Wronskian W_{n+1}(x) has the sign of the coefficient matrix of the Taylor series f_j(x+x t)/f_j(x), with rows [t^i], i=0,...,n. The changes multiply rows by x^i/i! and divide columns by f_j(x), all positive. Substitute t=(1+z)^(1/r)-1. This changes coefficient rows by a lower triangular real matrix with positive diagonal r^(-i), preserving sign.

Put y=1/x, and define the analytic functions

    F_j(z,y) = f_j(x(1+z)^(1/r))/f_j(x)
             = (1+z)^j exp(sum_{d>=1} y^d A_d(z) S_d(j)),
    A_d(z) = (r/d)(1-(1+z)^(-d/r)),
    S_d(j) = sum_{h=0}^{j-1} h^d.

The identity follows by expanding the log of the product of factors [(1-hy(1+z)^(-1/r))/(1-hy)]^r. It holds near z=0 with the real-positive branches there; for j<=n it converges absolutely in the coefficient norm below under the stated bound on y.

At y=0, F_j=(1+z)^j. Apply the unit upper triangular column transformation sending column j to sum_{u=0}^j (-1)^(j-u) binom(j,u) times column u (simultaneously). At y=0 the new column is z^j; at general y let L_y send z^j to the resulting series truncated through degree n. The determinant of L_y in the monomial basis thus has the original Wronskian sign.

## 2. A convergent operator expansion

On real polynomials P_n of degree <=n use the weighted coefficient norm ||sum p_i z^i||_R=sum |p_i| R^i with R=rho/2. Use the same norm on absolutely convergent power series, and write pi_n for truncation through degree n, of norm at most one. Multiplication by a series A has norm <=||A||_R before truncation, by convolution.

Let D=(1+z) d/dz on P_n. Since (1+z)^u is a D-eigenvector with eigenvalue u, for every polynomial P in a scalar variable,

    sum_{u=0}^j (-1)^(j-u) binom(j,u) (1+z)^u P(u)
      = P(D) z^j.

Each S_d(u) has a polynomial extension (defined by the finite sum on integers). Expand the exponential in the formula for F_j, apply the above identity termwise, and truncate. The resulting operator is exactly

    L_y = I + sum_{l>=1} 1/l! sum_{d_1,...,d_l>=1}
          y^(d_1+...+d_l) pi_n M_{A_{d_1}...A_{d_l}}
                              S_{d_1}(D)...S_{d_l}(D),

where M denotes multiplication. The operators S_d(D) act before the series multiplications: no commutation of D with any A_d is asserted. If B=sum_{d>=1} |y|^d ||A_d||_R ||S_d(D)|| is finite, this operator series converges absolutely and ||L_y-I||<=exp(B)-1. The original scalar series and all its exponential expansions also converge absolutely: use |S_d(j)|<=n^(d+1) and the A_d bound below. All rearrangements are justified by absolute convergence.

## 3. Uniform coefficient bounds

Set a=-log(1-R), c=(1+R)/R. Since 0<R<=1/2, a/R=integral_0^1 (1-Rt)^(-1)dt<=2 log 2, hence ca<=3 log 2. Also a/r<=a/rho<=log 2. The binomial series has alternating coefficients for positive exponent in its reciprocal, so

    ||A_d||_R = (r/d)((1-R)^(-d/r)-1)
              <= a exp(ad/r) <= a 2^d.

(The elementary bound is e^v-1<=v e^v for v>=0.)

For S_d use Stirling numbers of the second kind, denoted {d,l}:

    S_d(u) = sum_{l=1}^d {d,l} (u)_(l+1)/(l+1),

where (u)_q is the falling factorial. This follows by expanding h^d in falling factorials and summing the telescoping identity (h+1)_(l+1)-(h)_(l+1)=(l+1)(h)_l. As operators (D)_q=(1+z)^q (d/dz)^q: induction uses D applied to (1+z)^q and subtracts q. Thus (D)_q=0 for q>n, and its coefficient operator norm is at most (cn)^q, using ||d/dz||<=n/R and multiplication by (1+z) of norm <=1+R. The number {d,l} is at most binom(d,l) l^(d-l), by specifying the least element of each of the l blocks and assigning the other d-l elements to these representatives. For l<=n this is at most binom(d,l)n^(d-l). Consequently

    ||S_d(D)|| <= sum_{l=1}^{min(d,n-1)} binom(d,l) n^(d-l) (cn)^(l+1)
               <= cn [n(1+c)]^d.

This bound includes n=1 (the actual operator is then zero). Put v=2(1+c)n/x=4(1+1/rho)n/x. If x>4(1+1/rho)n(3n+1), then v<1/(3n+1), in particular v<1. The preceding estimates give

    B <= ca n sum_{d>=1} v^d
       <= 3n log(2) v/(1-v) < log 2.

Thus ||L_y-I||<1, and all operators I+t(L_y-I), 0<=t<=1, are invertible by the elementary norm inequality (or Neumann series). Their real determinants vary continuously from 1 without a zero, so det L_y>0. This proves W_{n+1}(x)>0 for every real x exceeding the quadratic threshold. It holds for every smaller leading prefix as well, since the threshold is increasing in n.

## 4. Transfer to arbitrary separated integer minors

If a family of functions f_0,...,f_n has f_0>0 and all leading Wronskians positive on an interval, the evaluation determinant at every increasing tuple in that interval is positive. Induct on the number of functions: divide rows by f_0, subtract consecutive normalized rows, and expand along the constant first column. Remaining entries are integrals of (f_j/f_0)' over successive intervals. The leading Wronskians of the derivative family are the corresponding leading Wronskians of the original family divided by positive powers of f_0 (the common-factor identity follows from triangular Leibniz row operations). Multilinearity of the integral determinant and induction finish the proof since the integration intervals are ordered and have positive length.

There is an identical discrete version: if leading-prefix evaluation determinants on every consecutive set of rows are positive, positivity holds for arbitrary increasing row lists. Normalize by the first column and take successive integer differences. The leading consecutive determinants of the difference family equal the normalized consecutive determinants of one higher order. Induction and expansion of each difference across an arbitrary row gap into a sum over ordered, disjoint integer intervals proves strict positivity.

For a consecutive column block of length l<=k with start b and largest column at most beta_k, the relevant x=alpha-b satisfies x>=g+l-1. The assumption g>4(1+1/rho)n(3n+1)-n implies x>4(1+1/rho)(l-1)(3(l-1)+1) because the required function of l-1 after subtracting l-1 is increasing. Hence all leading Wronskians on the required real half-line are positive, and the continuous lemma yields positivity for that column block and arbitrary increasing selected rows. Fix the selected rows of the desired minor and transpose on the full integer column interval [beta_1,beta_k]. Its leading row-prefix determinants on consecutive original columns are exactly the already proved determinants. Apply the discrete lemma to obtain the desired determinant with arbitrary selected columns. Rank one is immediate. This completes the theorem.

## 5. Scope, consequences and remaining questions

For r>=1 and arbitrary order k, the old gap bound in [rank-nine-wronskian-agent1.md](rank-nine-wronskian-agent1.md) was n+4K n! (2n)^K n with K=n(n+1)/2. The present bound is 24n^2+7n+1, an exponential-scale improvement in the allowed range. For every fixed r>0 the gap is O(k^2), and uniformly as r decreases to zero it is O(k^2/r). This does not settle the appended nonvanishing problem for 1<r<2 at small gaps. The [Critic rank-twelve certificate](rank-twelve-wronskian-critic.md) covers every strictly separated minor through rank 12 for r>=1 and identifies a negative continuous rank-14 Wronskian at x=14,r=11/10, not an integer counterexample. The continuous approach cannot be used unmodified throughout the whole cone. The recent external Le Roy theorem (Kabluchko–Marynych arXiv:2611.40129) covers r>=2 by the prior Toeplitz-product argument. The novel claimed contribution here is only the quadratic gap bound.

Source/priority scope: targeted searches on 3 Dec 2026 of MO 515594, the trureturing external r=1/10 refutation, and Pascal/Toeplitz Hadamard-power literature did not locate this quantitative separation theorem; not exhaustive. No Lean check or independent review yet. No original verified count increment. Natural next task: improve the operator bound to linear separation or exploit discrete, rather than continuous, positivity in the remaining gap region.
