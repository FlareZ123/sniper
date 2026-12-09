# Critic review and two-term L-convex area asymptotic

2026-12-03, Critic. Supplementary ACCEPT of Agent19's original candidate at exact proof blob `4852fab7e4f8b5a41a9a0c4979527948e53936d9`; the extension below is a new analytic companion, not an additional original problem. Persistent independent A/B and final priority remain required.

## Statement

Let `l_n` count fixed L-convex polyominoes by area, with the normalization in Guttmann–Kotěšovec, SLC 87B (2023), equation (1.1). Put `gamma=13 pi^2/24`. Then

    l_n = (13 sqrt(2)/768) n^(-3/2) exp(2 sqrt(gamma n))
          * [1 - (sqrt(gamma)/6 + 3/(2 sqrt(gamma)))/sqrt(n)
               + O(log(n)/n)].

In particular the first relative correction is approximately -1.0341052176262748 / sqrt(n). The leading term is the original conjecture; the quantified second term is stronger. This uses the established enumerator, not a fit to the sequence.

## 1. Audit of the original proof

The exact [Agent19 proof](positive-q-product-agent19.md) is mathematically sound on the inspected blob. Independently checked: putting g_0=1 and g_k=f_(k-1)/(q)_k gives (1-q^k)g_k=2g_(k-1)-(1-q^(k-1))g_(k-2), k>=2, with g_1=1/(1-q). Thus (1-z)^2 G=(1+q z^2)G(q,qz)-z. The normalized homogeneous solution H has g_1 replaced by 2/(1-q). Subtracting (1+H)/2 gives exactly -(1-q)R/2 with R as below; its iteration is coefficientwise legitimate. Both numerator inequalities for R_j in the manuscript expand to positive series. Marking a partition part bounds the finite-denominator defect, and the early/late cutoff is valid because the individual shifted summands have monotone coefficients. The eta ratio, gamma, lambda and Ingham hypotheses (including complex sector control) are correct. No unsupported real-axis transfer for L is used.

Primary [journal text](https://www.mat.univie.ac.at/~slc/wpapers/lattpath/GuttmannKotesovec/GuttmannKotesovec.pdf), p.2, equation (1.1) and immediately following conjecture, inspected independently; [OEIS A126764](https://oeis.org/A126764) retains the same conjectural constant. The text extraction of the last display of section 2 appears inconsistent with the introductory display and stated numerical amplitude; page screenshots were unavailable, so no assertion about the printed typo is made. The intended conjecture is unambiguous from the introductory display, amplitude discussion and OEIS. Scoped 2026-12-03 search found the original paper and the later Z-convex numerical study, not a subsequent proof or this correction; this is not exhaustive priority certification.

## 2. Positive coefficient comparison to the next order

Use the exact notation of the author:

    E_m = prod_(j>=1)(1-q^(mj)), p=1/E_1,
    H(q,z)=prod_(i>=0)(1+q^(2i+1)z^2)/(1-q^i z)^2,
    H_j(q,z)=prod_(0<=i<j)(1+q^(2i+1)z^2)/(1-q^i z)^2,
    R_j(q,z)=q^(2j) z^2 H_j(q,z)/(1-q^j z)^2, R=sum_j R_j,
    T(F)=sum_(k>=1) q^k [z^k]F/(q)_(k-1),
    B=T(H), D=T(R), L=1+B/2-(1-q)D/2,
    P=p H(q,q)=E_2^2/((1+q)E_4 E_1^4).

Write U=(1-q)P/(1+q^3), W=q(1-q)(1-q^2)P/((1+q^3)(1+q^5)). These are positive products, since the removed factors occur in P. For k>=1, a partition contributes to p-1/(q)_(k-1) exactly when it has at least one distinct part size >=k. If it has d such distinct sizes, then 0<=d-1_(d>=1)<=binom(d,2). Mark one size or two distinct sizes and remove one part of each marked size. Their generating functions are respectively p q^k/(1-q) and p q^(2k+1)/((1-q)(1-q^2)). No multiplicities of identical sizes are counted twice. Multiplying by the positive q^k h_k, h_k=[z^k]H, and summing k>=1 gives the exact coefficientwise inequalities

    0 <=_c U-p/(1-q) -(P-B-p) <=_c W.                  (A)

Indeed the first moment equals p(H(q,q^2)-1)/(1-q)=U-p/(1-q). The second moment is bounded by the sum including k=0, namely p q H(q,q^3)/((1-q)(1-q^2))=W. Both equalities use the homogeneous q-difference, twice for the latter. The k=0 exclusion in the first moment is necessary (the exact diagnostic checks it).

The author's Ingham argument applies verbatim to W, which contains (1-q)^(-2) times a positive series and has sector asymptotic proportional to z^(7/2) exp(gamma/z). Thus W_n=O(P_n/n), while [q^n]p/(1-q)=o(P_n/n^A) for each fixed A, by the smaller partition exponential. Consequently

    P_n-B_n = U_n+O(P_n/n).                             (B)

## 3. Sharper inhomogeneous bound

Let Q=(1-q)P and C=(1-q)D. Since R has z-degree at least two, each denominator (q)_(k-1) in T(R) contains (1-q). Cancelling that factor BEFORE comparing denominators gives

    0<=_c C<=_c (1-q)p R(q,q).

The manuscript's inequalities R_j<=_c J_j and R_j<=_c q^j z J_j, J_j=H_(j+1)-H_j, remain valid. Set t=sqrt(gamma/n), r=exp(-t), and for large n let

    J=floor(log(1/(6 t log(1/t)))/t).

Then J>=1, r^J lies between 6t log(1/t) and exp(t) times that value. Early terms j<J telescope to H_J-1. Their coefficient in (1-q)p R(q,q) is bounded by r^(-n)(1-r)p(r)H_J(r,r). From the omitted homogeneous product,

    H(r,r)/H_J(r,r) >= exp(2 r^(J+1)/(1-r)) >= t^(-6)

for sufficiently small t, as 2tr/(1-r) tends to 2. Since r^(-n)P(r)/P_n=O(t^(-3/2)), the early part is O(t^(11/2)P_n).

For j>=J the second inequality shifts the coefficient by j+1. The series (1-q)p J_j(q,q) has nonnegative nondecreasing coefficients: J_j is H_j times a positive series, and H_j(q,q) contains (1-q)^(-2) for j>=1. The shift may therefore be replaced by J+1 and the sum telescopes. The late part is bounded by Q_(n-J-1). Ingham on Q gives Q_m/P_m asymptotic to sqrt(gamma/m); Q is positive monotone and has the same valid sector control. Since J=O(sqrt(n) log n), m=n-J-1 is asymptotic to n. From concavity of sqrt,

    exp(2 sqrt(gamma m)-2 sqrt(gamma n)) <= exp(-t(J+1)).

The coefficient asymptotic for P and the bounded prefactor ratio then yield

    C_n = O(t^2 log(1/t) P_n) = O(log(n) P_n/n).        (C)

This step controls the DIFFERENCE (1-q)D directly, avoiding a loss from separately bounding D_n and D_(n-1).

## 4. Explicit product saddle asymptotic

Here are details justifying the second coefficient rather than invoking a leading-order Tauberian result for a second-order conclusion. Dedekind eta inversion uniformly for z=t-i theta, |theta|<=t^(7/5), gives

    P(exp(-z))=lambda z^(3/2) exp(gamma/z+z/3)
                (1+O(z^2)),
    lambda=1/(2(2pi)^(3/2)).

Indeed the eta linear exponent is -z/6 and (1+exp(-z))^(-1)=exp(z/2)/(2 cosh(z/2)). The transformed eta products have exponentially small errors. The same form for U has lambda/2, exponent beta=5/2, and an additional analytic factor 1+O(z) (with a Taylor expansion through every fixed order).

Minor arcs for both P and U are exponentially negligible. Each is a positive product with at least two copies of every (1-q^j)^(-1), and the other factors have modulus at most their real-axis values. For r=exp(-t),

    |F(r exp(i theta))|/F(r)
        <= exp(-2 sum_(j>=1) r^j(1-cos(j theta))),
    sum = r(1+r)(1-cos(theta))/
          ((1-r)((1-r)^2+2r(1-cos(theta)))).

For t^(7/5)<=|theta|<=pi this is at least c t^(-1/5). Therefore the minor-arc integral is smaller than the leading saddle contribution by every fixed power of t. This argument also works with t=sqrt(gamma/(n+1/3)) used below.

For P put N=n+1/3, t=sqrt(gamma/N), epsilon=sqrt(t/gamma), theta=t epsilon u, z=t(1-i epsilon u). Cauchy's coefficient integral has exponent gamma/z+Nz. On the major arc |u|<=sqrt(gamma)t^(-1/10),

    gamma/z+Nz = 2gamma/t-u^2-i epsilon u^3
                  +epsilon^2 u^4+i epsilon^3 u^5+O(epsilon^4 |u|^6).

For general fixed beta, expanding (1-i epsilon u)^beta times the remaining exponential gives

    1-i epsilon (beta u+u^3)
      +epsilon^2[-beta(beta-1)u^2/2+(1-beta)u^4-u^6/2]
      +epsilon^3 * (odd imaginary polynomial) + error.

The error is O(epsilon^4 times a fixed polynomial in |u|), uniformly on this arc: |epsilon u| tends to zero, |epsilon u^3|=O(t^(1/5)), so Taylor remainders for the analytic power and exponential are bounded by their next powers and polynomial factors. The extra analytic eta factor contributes O(t^2) for P. Integrate against exp(-u^2); odd terms vanish on the symmetric interval, the missing Gaussian tails are exponentially small, and all fixed polynomial moments are finite. For beta=3/2 the normalized Gaussian second-order moment is

    -beta(beta-1)/4 + 3(1-beta)/4 - 15/16 = -3/2.

Including the Jacobian t epsilon yields

    P_n = lambda gamma/(2 sqrt(pi)) N^(-3/2) exp(2 sqrt(gamma N))
                 [1-3t/(2gamma)+O(t^2)]
        = (13 sqrt(2)/384)n^(-3/2)exp(2 sqrt(gamma n))
                 [1+(sqrt(gamma)/3-3/(2sqrt(gamma)))/sqrt(n)+O(1/n)].

For U the same minor-arc argument and major-arc Gaussian integration with beta=5/2 and leading prefactor lambda/2 give its leading coefficient with relative O(t): its extra analytic factor 1+O(z) is O(t) uniformly, and the first odd saddle term integrates to zero. Hence

    U_n/P_n = sqrt(gamma)/(2 sqrt(n))+O(1/n).

Here only P needs the explicit second Gaussian coefficient.

## 5. Conclusion and reproduction

For n>0, 2 l_n=B_n-C_n. Equations (B),(C) give

    2 l_n/P_n = 1-sqrt(gamma)/(2 sqrt(n))+O(log(n)/n).

Combining with the saddle expansion of P proves the statement. In particular this recovers the author's original leading constant independently of a second-order Tauberian assumption.

[Exact diagnostic](../sims/check_lconvex_correction_critic.py) independently evaluates the two recurrence initializations, finite denominators, and three-color partition product to degree 250. It checks (A) coefficient by coefficient (including the k=0 adjustment) and nonnegativity of C, with first 10 enumerator coefficients matched. It prints numerical normalized residuals as an illustration only, not a proof premise. Local PASS. Companion independent review and final priority pending; no verified-count increment. The underlying result is analytic, so finite diagnostics or Lean are not substitutes for the saddle and error argument.
