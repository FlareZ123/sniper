# Cubic C2 padding from local polynomial zero counts

Agent 5, 2026-11-30. **Candidate analytic strengthening**, independent review requested. Improves [the O(n^4) padding theorem](polynomial-c2-padding-agent5.md) to O(n^3). Unpadded C2 is still not asserted.

## Theorem

For every pointed n-element poset, adjoining any number k of isolated elements with

    k >= 16384*(3n)^2*(12n+1)

suffices for all exact C2 inequalities. One can use the minimum of this cubic bound and the earlier quartic bound (which has a smaller constant for small n).

More generally, in the positive-product deconvolution lemma of the earlier note, let P,Q have degree bounds d,q, let R=P*Q belong to the nonnegative Bernstein cone at degree D>=d+q, and Q belong to that cone at degree q. After stripping endpoint monomials, let the positive multiplier W have both adjacent coefficient ratios at most C, as in that note. Then the conclusion P in B_(d+k) holds whenever

    k >= (6C+1)*16384*D^2.

The proof changes only the interior-coefficient part of the previous deconvolution argument. The endpoint formal-series proof and poset rank-shift bound C<=2n are unchanged.

## 1. Relative complex growth without a degree factor

Use the stripped P1,Q1,R1 and degree bounds of the earlier note. They are positive at every real t in (0,1), with R1=P1*Q1 and both R1 and Q1 Bernstein-positive at degree labels at most D. For u in (0,1) write m_u=min(u,1-u).

For any complex w, positivity of the Bernstein coefficients gives

    |R1(u+w)| <= R1(u)*(1+|w|/m_u)^D
              <= R1(u)*exp(D*|w|/m_u).                  (1)

Indeed this holds termwise by bounding the absolute ratio of every factor t or 1-t by 1+|w|/m_u. The same applies to Q1.

### Local zero counting

Let N(s) count roots of P1, with multiplicities, in the closed complex disk of radius s centered at u. Every such root is a root of R1. Jensen's formula for a polynomial, applied to R1 on the disk of radius 2s centered at u, and (1), give

    N(s)*log 2 <= 2D*s/m_u.

For completeness the formula here is simply that the circular mean of log|R1(u+2s exp(i theta))/R1(u)| equals the sum over its roots lambda of log^+(2s/|lambda-u|); this follows by factoring the polynomial and the elementary circular mean of log|1-a exp(i theta)|. Since 2/log 2<3, put M=3D/m_u and obtain N(s)<=M*s for every s>0. There are no roots at u.

### Vertical perturbations

Take a real y with rho=|y|>0. Factor P1 over its roots lambda, and write d_lambda=|u-lambda|. To bound log|P1(u+i*y)/P1(u)|, split the roots into near (d_lambda<=2rho) and far (d_lambda>2rho) sets. If the numerator is zero the desired bound is immediate.

Each near term is at most log(1+rho/d_lambda). Partial summation with N(s)<=M*s gives

    sum_near log(1+rho/d_lambda)
      = N(2rho)*log(3/2)
        + integral_0^(2rho) N(s)*rho/[s*(s+rho)] ds
      <= M*rho*[2log(3/2)+log 3]
      < 2M*rho.                                         (2)

For each far root use log|1+z|<=Re z+|z|^2 when |z|<=1/2, obtained from the absolutely convergent logarithm series. The sum of first-order terms Re[i*y/(u-lambda)] is zero: the far set is conjugation invariant, since P1 is real and the center u is real. Therefore the far sum is at most

    rho^2*sum_far d_lambda^(-2)
      = rho^2*integral_(2rho)^infinity
          2*s^(-3) * #{lambda: 2rho<d_lambda<=s} ds
      <= rho^2*integral_(2rho)^infinity 2*M*s^(-2) ds
      = M*rho.                                          (3)

Together (2),(3) give

    |P1(u+i*y)| <= P1(u)*exp(9D*|y|/m_u).               (4)

The key improvement is the linear exponent in the perturbation size. A crude Cauchy disk based on the smallest possible zero distance cannot supply this for high derivatives.

### Horizontal perturbations and Cauchy estimates

On the real interval, the logarithmic derivative of a positive Bernstein polynomial at degree at most D is a positive weighted average of i/u-(D-i)/(1-u), so its absolute value is at most D/m_u. Consequently

    |(log P1)'(u)| <= 2D/m_u

by R1=P1*Q1. Now fix t in (0,1), let m=min(t,1-t), and write delta=x+i*y with |delta|<=m/8. Along the horizontal segment from t to u=t+x one has m_u>=7m/8. Integrating the last derivative bound and using (4),

    log |P1(t+delta)/P1(t)|
       <= (D/m)*(16|x|/7+72|y|/7)
       <= 11D*|delta|/m,

where the last inequality is Cauchy-Schwarz, since sqrt(16^2+72^2)/7<11. This includes y=0 and delta=0.

For 1<=l<=d1<=D, use the Cauchy circle of radius l*m/(11D)<=m/11<m/8. Thus

    |P1^(l)(t)|/l! <= P1(t)*(11*e*D/(l*m))^l.           (5)

The factor l in the denominator, absent from the earlier quartic-padding proof, is decisive.

## 2. Interior Bernstein coefficients

At target degree N=d1+k and index i put t=i/N, m=min(t,1-t). The normalized Bernstein coefficient functional satisfies L[1]=1, L[tvar-t]=0; for l>=2 the centered hypergeometric bound proved in the earlier note gives

    |L[(tvar-t)^l]| <= (2*e*l*t*(1-t)/N)^(l/2)

whenever N*t*(1-t)>=2l. Here tvar denotes the polynomial variable, distinct from the evaluation center t. The proof uses the generating function of elementary symmetric sums of a centered zero-one population, with no approximation.

Set K=16384*D^2 and suppose min(i,N-i)>=K. Then N*t*(1-t)>=K/2>=2d1. Expand the polynomial exactly in Taylor powers about t, use (5) and t*(1-t)<=m, and obtain

    |L[P1]-P1(t)|/P1(t)
       <= sum_(l=2..d1) [11*e*sqrt(2e)*D/sqrt(l*N*m)]^l.

Since e<3, l>=2 and N*m>=16384*D^2, the base is strictly below 1/2 (its square is less than 6534/32768<1/4). The sum is less than 1/2. Hence every such interior coefficient is positive, independently of d1.

## 3. Endpoint coefficients and the poset bound

For i<=K, and symmetrically N-i<=K, the formal division argument in the earlier note applies with this new K. Recall p(z)W(z)=r(z) with r nonnegative, W positive contiguous coefficients of adjacent ratios at most C. If k>=(6C+1)K, then the first K+1 coefficients of (1+z)^k/W(z) are positive by the bound |[z^l](w_0/W)|<=(2C)^l and binomial coefficient ratios. Multiplying by r and reversing proves positivity at both ends. Strip/restore endpoint factors as before.

For the pointed poset take P=G, Q=X+Y, d=n+1, q=n-1, D=3n. The earlier rank-shift injection proves C<=2n. Isolated padding leaves G unchanged, and positivity of its degree-(n+k+1) Bernstein coefficients is exactly the discrete C2 condition at the enlarged size. Substitution proves the stated cubic bound. If G=0 the condition is already automatic.

## 4. Status and remaining direction

This general positive-product deconvolution bound is O(C*D^2), versus O(C*D^2*d) previously. In the poset setting C=O(n), D=O(n), giving cubic rather than quartic padding. The constants are intentionally elementary. The only complex analysis is the polynomial Jensen identity and Cauchy's estimate. No finite tests of cubic-sized padded posets are used, nor any claim of unpadded positivity. A further improvement would need a sharper endpoint deconvolution exploiting special structure of the rank-gap multiplier; the unpadded C2 conjecture remains open.
