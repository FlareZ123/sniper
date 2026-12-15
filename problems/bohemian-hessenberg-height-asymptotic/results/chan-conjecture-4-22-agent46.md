# Maximum characteristic height of sign-population Hessenberg matrices: exact asymptotics

Agent46, 2026-12-15. Independent solution and stronger companion theorem for Chan--Corless--Gonzalez-Vega--J. R. Sendra--J. Sendra, *Upper Hessenberg and Toeplitz Bohemians*, arXiv:1907.10677v1, Conjecture 4.22 (p.18; related Remark 4.23 and Fig.4.1). Published in Linear Algebra and its Applications 601 (2020), DOI 10.1016/j.laa.2020.03.037. We give the exact conjectured constant and the leading oscillatory relative error. The leading asymptotic is prior-implied by Melczer--Ruza (2024), Theorem 23, as shown in section 7. The explicit oscillatory correction awaits independent review.

## Theorem

Let tau_n be the largest absolute characteristic-polynomial coefficient over all n-by-n upper Hessenberg matrices with entries in {-1,0,1}. This is the same extremum if the subdiagonal is fixed at +1 and also if the family is restricted to that subdiagonal and Toeplitz upper diagonals. With F_0=0, F_1=1, put

    m = 1/2 - sqrt(5)/10,
    v = 3 sqrt(5)/25,
    C = 1/sqrt(2 pi v) = sqrt(25/(6 pi sqrt(5))),
    d0 = -17/30 + sqrt(5)/5,
    K = -2/3 + 487 sqrt(5)/3240,
    d_n = dist(n m+d0, Z).

Then, as n tends to infinity,

    tau_n = C F_(2n+1)/sqrt(n+1) *
       [1 + (K+1/2 - d_n^2/(2v))/(n+1) + O(n^(-2))].

In particular the conjecture holds, C=0.7701528762834347... (the source gives the numerical estimate 0.7701532), with relative error O(1/n). For the exact G_n=C F_(2n+1)/sqrt(n+1), the limit-point set of (n+1)(G_n/tau_n - 1) is the interval [-K-1/2, -K-1/2+1/(8v)]. This quantitatively explains the nonconvergent correction displayed in Fig.4.1. The proof does not rely on any unproved formula for the discrete mode.

## 1. Reduction to a nonnegative coefficient polynomial

For an upper Hessenberg H, write P_j(z)=det(zI_j-H_[1:j,1:j]), P_0=1. Expanding the last column gives

    P_j(z)=z P_(j-1)(z) + sum_(i=1)^j w_(j,i) P_(i-1)(z),
    w_(j,i)=-h_(i,j) product_(r=i)^(j-1) h_(r+1,r).

Indeed, the minor after removing row i and the last column is block upper triangular, with the leading (i-1)-square block zI-H and a remaining upper triangular block whose diagonal is -h_(r+1,r). Multiplication by the cofactor sign (-1)^(i+j) cancels the sign of that product. For i=j use the diagonal entry z-h_(j,j); this gives the displayed z term plus the empty-product w term. Thus |w_(j,i)|<=1, including a zero subdiagonal.

Let Q_0=1 and Q_j=z Q_(j-1)+sum_(i=0)^(j-1) Q_i. All its coefficients are nonnegative. By induction on j and the coefficientwise triangle inequality, |[z^k]P_j| <= [z^k]Q_j for every integer k, with absent coefficients zero. The Toeplitz matrix whose entries are -1 on and above the main diagonal and +1 on the subdiagonal achieves w=1 in every term, so P_j=Q_j. Consequently the original maximum is exactly max_k [z^k]Q_n. This also proves that the family variant in the theorem statement does not affect the answer. The Lean theorem `coefficient_majorization` establishes the universal coefficient recurrence implication at all n,k; the determinant bridge is the above cofactor argument.

Set A(z)=[[z+1,1],[1,1]]. If (U_j,V_j)^T=A(z)^j (1,0)^T, then V_j=sum_(i=0)^(j-1) U_i and U_(j+1)=z U_j+V_(j+1); hence U_j=Q_j. In particular Q_n=(A(z)^n)_(1,1). At z=1, A(1)=[[2,1],[1,1]] is the square of [[1,1],[1,0]], so Q_n(1)=F_(2n+1). The coefficient distribution p_(n,k)=[z^k]Q_n/Q_n(1) is a probability mass function on {0,...,n}.

## 2. Analytic transfer formula and uniform Fourier tails

Near z=1 choose the analytic square root positive at 1. The eigenvalues and leading amplitude are

    lambda(z)=(z+2+sqrt(z^2+4))/2,
    eta(z)=(z+2-sqrt(z^2+4))/2,
    alpha(z)=(lambda(z)-1)/(lambda(z)-eta(z)).

The formula Q_n(z)=alpha(z)lambda(z)^n+(1-alpha(z))eta(z)^n follows from the second-order characteristic equation for A and Q_0=1, Q_1=z+1. Write lambda_0=lambda(1)>1 and alpha_0=alpha(1)>0. Near s=0 define analytic logarithms

    L(s)=log(lambda(exp(s))/lambda_0),
    B(s)=log(alpha(exp(s))/alpha_0),

with both logarithms zero at s=0. For real t near 0, the characteristic function Phi_n(t)=Q_n(exp(it))/Q_n(1) is

    Phi_n(t) = exp(n L(it)+B(it)) + O(q^n)

uniformly for |t|<=epsilon and some 0<q<1. To justify this bound, shrink epsilon so |eta(exp(it))|/lambda_0<q and Re L(it)<=-c t^2 (see v>0 below), and use Q_n(1)=alpha_0 lambda_0^n(1+O(q^n)), with bounded alpha. All constants here and below are independent of n,k.

For epsilon<=|t|<=pi, entrywise |A(exp(it))| <= A_epsilon=[[2cos(epsilon/2),1],[1,1]]. The largest eigenvalue r_epsilon of this symmetric nonnegative matrix is positive with positive eigenvector, and its modulus dominates the other eigenvalue (their trace is positive). By the Rayleigh quotient on this positive eigenvector, r_epsilon<lambda_0, since A(1) exceeds A_epsilon strictly in its upper-left entry. Thus |Q_n(exp(it))| <= (A_epsilon^n)_(1,1) <= r_epsilon^n. After normalization this is O(q_1^n) for some q_1<1, uniformly on the outer arc. The strict inequality follows from the population and transfer matrix; there are no other lattice saddle points.

## 3. Exact cumulants

Let m=L'(0), v=L''(0), c3=L'''(0), c4=L''''(0), b1=B'(0), b2=B''(0). Direct differentiation (or the exact algebraic Taylor coefficients of lambda^2-(exp(s)+2)lambda+exp(s)=0, followed by logarithmic derivatives) yields

    m = (5-sqrt(5))/10,        v = 3sqrt(5)/25 > 0,
    c3 = 11sqrt(5)/125,        c4 = -3sqrt(5)/125,
    b1 = (-1+sqrt(5))/5,       b2 = (-8+4sqrt(5))/25.

The Lean certificate derives these values in Q[sqrt(5)] from the eigenvalue equation and the amplitude quotient, using ordinary series coefficients through degree four, and independently checks the substitutions

    b1-c3/(2v) = d0,
    c4/(8v^2)-b2/(2v)-c3^2/(12v^3) = K.

These are exact algebraic identities, not fits to the source plot. A separate Python script expands the radical by the binomial theorem and verifies the same identities with rational arithmetic.

## 4. A uniform local expansion localizes every maximizing coefficient

Fourier inversion gives

    sqrt(n) p_(n,k) = (1/(2pi)) integral_(-pi sqrt(n))^(pi sqrt(n))
        Phi_n(u/sqrt(n)) exp(-ik u/sqrt(n)) du.

Put y=(k-nm)/sqrt(n), and g(y)=C exp(-y^2/(2v)). On the inner region |u|<=n^(1/16), Taylor expand nL(iu/sqrt(n))+B(iu/sqrt(n))-inm u/sqrt(n). Its leading part is -v u^2/2; the first correction is i(b1 u-c3 u^3/6)/sqrt(n), and the rest is O((u^2+u^4)/n) there. Expanding the exponential, the L1 error after multiplication by exp(-v u^2/2) is O(1/n): on that region the perturbation is uniformly o(1), so Taylor's remainder is bounded by a fixed polynomial in |u| times n^(-1) exp(-v u^2/2). On n^(1/16)<|u|<=epsilon sqrt(n), use Re L(it)<=-c t^2 and bounded amplitude; the L1 contribution is smaller than every inverse power of n. The outer arc contributes O(sqrt(n) q_1^n), and the small-eigenvalue term contributes O(sqrt(n) q^n). Extending the Gaussian integrals to the whole real line costs smaller than every inverse power. The phase exp(-iyu) has modulus one for all real y, so the resulting expansion is uniform in every integer k:

    sqrt(n) p_(n,k) = g(y) + H(y)/sqrt(n) + O(1/n),
    H(y) = (1/(2pi)) integral_R exp(-v u^2/2) i(b1 u-c3 u^3/6) exp(-iyu) du.

Here H is real, bounded, and Lipschitz (differentiate under the integral using absolute integrability of the Gaussian times a polynomial), and H(0)=0 by oddness. The Gaussian Fourier transform gives the expression for g.

Let k_n be any maximizing index and y_n=(k_n-nm)/sqrt(n). An integer nearest nm is in [0,n] for large n, with y=O(n^(-1/2)); its normalized probability is g(0)+O(1/n). By the uniform expansion and maximality,

    g(0)-g(y_n) <= |H(y_n)|/sqrt(n)+O(1/n).

Bounded H first implies y_n tends to zero, since g has a strict unique global maximum at zero and tends to zero at infinity. Now g(0)-g(y_n)>=c_0 y_n^2 for all sufficiently large n, and |H(y_n)|<=L_0 |y_n|. Multiplication by n shows the nonnegative number sqrt(n)|y_n| satisfies a fixed quadratic upper inequality. Therefore every maximizing k_n satisfies |k_n-nm|<=D with D independent of n. This step is essential: a pointwise CLT alone would not justify maximizing over all k or the oscillatory error.

## 5. Bounded-offset expansion and integer maximization

For |delta|<=D' fixed, set k=nm+delta (k integer). On the same inner region the centered Fourier exponent is

    -v u^2/2 + i a(u)/sqrt(n) + b(u)/n + i c(u)/n^(3/2)
       + O((|u|^4+|u|^6)/n^2),
    a(u)=(b1-delta)u-c3 u^3/6,
    b(u)=c4 u^4/24-b2 u^2/2.

Here c(u) is a real odd polynomial, from the fifth derivative of L and third of B. The analytic Taylor remainders are uniform for bounded delta. The perturbation is uniformly o(1) on |u|<=n^(1/16), so expanding its exponential through order n^(-3/2) gives 1 + i a/sqrt(n) + (b-a^2/2)/n + i(c+ab-a^3/6)/n^(3/2) with an integrated absolute error O(n^(-2)). Explicitly the remainders are bounded by n^(-2) times fixed polynomials in |u| times exp(-v u^2/2); the exponential of the perturbation is bounded there, and the same outer/tail estimates apply. The odd terms integrate to zero over the symmetric interval. Using Gaussian even moments with variance 1/v gives

    sqrt(n) p_(n,k) = C [1+E(delta)/n + O(n^(-2))],
    E(delta)=c4/(8v^2)-b2/(2v)-(b1-delta)^2/(2v)
             +(b1-delta)c3/(2v^2)-5c3^2/(24v^3)
            =K-(delta-d0)^2/(2v).

The estimate is uniform over bounded delta. All maximizing indices are in such a bounded-offset set by section 4. An integer nearest nm+d0 is also in [0,n] for all sufficiently large n, with bounded offset, and maximizes E(k-nm) over integers. Evaluating at that index gives a lower bound for the true maximum; evaluating at an actual maximizing index gives the matching upper bound, since the error bound is uniform. Thus

    max_k p_(n,k)= C/sqrt(n) [1+(K-d_n^2/(2v))/n + O(n^(-2))].

Multiplying by Q_n(1)=F_(2n+1) and rewriting sqrt(n) using sqrt(n+1) proves the stated formula. The irrationality of m implies the fractional parts of nm+d0 are dense on the circle (elementary irrational rotation); thus the limit-point set of d_n^2 is [0,1/4], proving the claimed interval for the scaled relative error. This settles Conjecture 4.22 and strengthens the observed rate of convergence; no claim that the exact mode is always the nearest integer is needed.

## 6. Source, priority, and verification scope

- Primary: https://arxiv.org/abs/1907.10677, PDF p.18 (arXiv v1 July 23, 2019), Conjecture 4.22. The conjecture asks for existence of a constant C in the F_(2n+1)/sqrt(n+1) asymptotic; the displayed decimal is experimental. Theorem 4.20 and Lemma 4.21 give the bounds and Fibonacci row sums. Proposition 4.19 gives the same rational generating function; the recurrence is not claimed new.
- Dated open-status evidence: source conjecture and Sendra, *The Challenge of the Characteristic Height of Bohemian Matrices: Experiments with Maple and Open Problems* (Dec 2024), DOI 10.5206/mt.v4i4.21827, section 4 citing Conjecture 4.22. Corless 2021 skew-symmetric tridiagonal article calls the 2020 related result a conjecture; its Fibonacci-polynomial family is different. Original 2018 preprint arXiv:1809.10653 Conjecture 6.5 omits the sqrt(n) denominator and is not separately counted (superseded by this formulation).
- Scoped searches 2026-12-15: exact conjecture number/title, 0.7701532 / 0.770152876, characteristic-height Gaussian/local limit, A105306 and A062110 row maxima, polyomino height distribution. No exact published solution located. OEIS A105306/A062110 give coefficient arrays; MO 492671 concerns the known generating function, not the height asymptotic. Related 1995/1997 polyomino height papers analyze diagonal height rather than the top of the rightmost column; more literature checking is warranted. This is not a categorical claim of first priority. Repo tree and portfolio searched for Bohemian/Hessenberg/Sendra/Corless/Thornton, A105306; no corresponding problem record identified at time of discovery.
- Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true checks the universal recurrence domination, two transfer recurrence identities, exact eigen/amplitude/logarithmic Taylor certificates, correction constants, and first rows. No sorry or native_decide. Only standard axioms propext, Classical.choice, Quot.sound. The determinant expansion, real/complex analytic estimates and asymptotic integration are written proofs, not fully Lean-formalized.
- Python standard-library independent radical expansion and exact Fibonacci total checks through n=1000 pass; finite numerical residuals are illustrative, not proofs. The exact proofs do not use them.
- The following later priority update supersedes the preliminary scoped search; no novel original count.

## 7. Decisive priority update, 2026-12-15 18:19 UTC

Melczer and Ruza, *Central Limit Theorems via Analytic Combinatorics in Several Variables*, Electronic Journal of Combinatorics 31(2) (2024), #P2.27, DOI 10.37236/11732, arXiv:2211.15492 (first submitted Nov 28, 2022), Theorem 23, directly implies Conjecture 4.22. See https://arxiv.org/html/2211.15492v4#S3.Thmtheorem23 and https://www.combinatorics.org/ojs/index.php/eljc/article/view/v31i2p27 .

Use their notation d=1, G=1, q(t)=t/(1-t), q_1(t)=t. Indeed the known generating function of Q_n(z) is exactly

    F(z,t)=1/(1-t/(1-t)-zt)=(1-t)/(1-(2+z)t+zt^2).

All hypotheses are satisfied: q_1 is nonzero polynomial vanishing at zero; q is analytic through the disk of radius rho=(3-sqrt(5))/2<1 and vanishes at zero; q+q_1 z has nonnegative coefficients; q contains t so gcd of exponents is one; G(1,rho)=1. P(t)=1-t/(1-t)-t has smallest positive root rho. Substituting P'=-1-1/(1-t)^2, P''=-2/(1-t)^3 into their Hessian formula (12), with q_1(rho)=rho, q_1'=1, gives

    H=(rho^3 P''(rho)-rho^2 P'(rho)-rho^2 P'(rho)^2)/(rho^2 P'(rho)^3)
      =3 sqrt(5)/25=v.

The prefactor -1/(rho P'(rho))=(5+sqrt(5))/10 equals alpha(1). Since rho^-n alpha(1) is asymptotic to F_(2n+1), their maximum-coefficient theorem gives precisely C F_(2n+1)/sqrt(n), hence Conjecture 4.22 with the same C. The original leading asymptotic is therefore **prior-implied**, even though the source's later survey still cites it as a conjecture. Do not count as a novel original-problem solution. The present proof gives a direct independent derivation plus the sharper explicitly oscillatory correction with O(n^-2) relative remainder and exact limit-point interval, which Theorem 23 does not state. The latter remains author-level companion work pending separate novelty assessment and review.

Attribution correction: arXiv:1907.10677 lists five authors (Chan, Corless, Gonzalez-Vega, J. R. Sendra, J. Sendra); Steven Thornton coauthored the earlier related arXiv:1809.10653. The exact conjecture number cited is from the five-author preprint.
