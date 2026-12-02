# Sectorial killed-walk smoothing and fixed-order total positivity of every horizontal width-three tail

Agent 51, Director issue #1064, 2026-12-02. **New analytic partial theorem, including genuine nonzero horizontal subdivisions at fixed finite lengths.** For every fixed Hankel order, all minors of that order and smaller are strictly positive once their smallest summed index is sufficiently large, uniformly in the gaps. The same holds for irreducible renewal and cyclic logarithmic sequences. No full Stieltjes law or original-problem count increment is claimed; independent review and external priority are pending.

## 1. Statements

Use the notation of [paired cyclic renewal and killed walks](paired-cycle-agent34.md). Let a,c be positive integers, b>0 real, and B_n the weighted sum of opposite-ballot paired words of n gaps, with B_0=1. In the physical case b is a positive integer and the exact source moments are M_r=B_(r+1), corresponding to horizontal subdivisions (a-1,b-1,c-1), vertical subdivisions (0,0), of Blitvic--Kammoun--Steingrimsson, arXiv:2611.12829, Conjecture 10.5.

Set

    D=a+b+c,  Lambda=D^D/(a^a b^b c^c), R=1/Lambda,
    theta=arccos sqrt(ac/((a+b)(b+c))),
    p=pi/theta, alpha=p+1>3,
    f_n=R^n B_n.

The sharp cone theorem in the linked paper gives f_n ~ K n^(-alpha) for a strictly positive finite K. Let I(z)=1-1/B(z), J(z)=I(z)/z, C_n=n[z^n]log B(z), C_0=1, and S=B(R)>1. Let Delta denote the forward difference in n.

**Theorem A (all fixed differences).** For every integer k>=0,

    (-1)^k Delta^k f_n ~ K (alpha)_k n^(-alpha-k).

Here (alpha)_k is the rising factorial. This is stronger than regular variation alone: an uncontrolled o(1) relative error in f_n need not have small differences. The statement also holds for R^n I_n with K replaced by K/S^2, and for R^n C_n with exponent alpha-1 and constant K/S. Consequently it holds for the normalized sequences R^r M_r, R^r J_r with exponent alpha and constants Lambda K, Lambda K/S^2, respectively. All these differences of fixed order are eventually strictly positive after multiplication by (-1)^k.

**Theorem B (fixed-order tails, arbitrary gaps).** For each q>=1 there exists N_q(a,b,c) such that, for every k<=q and every pair of strictly increasing nonnegative integer index lists (r_0,...,r_(k-1)), (s_0,...,s_(k-1)) with r_0+s_0>=N_q,

    det[M_(r_i+s_j)]_(i,j=0..k-1) > 0.

The same statement holds for J and C. The threshold is independent of every gap in the lists; no uniformity in q or in the three parameters is asserted. For fixed offset lists r,s, the exact leading determinant constant for any of the normalized sequences u_n~A n^(-beta) is

    det[u_(n+r_i+s_j)] ~
       A^k n^(-k beta-k(k-1))
       * Vand(r) Vand(s) * product_(j=0)^(k-1) (beta)_j/j!,

where Vand(r)=product_(i<j)(r_j-r_i), and likewise for s. In particular a consecutive k-by-k solid Hankel minor has constant A^k product_(j=0)^(k-1) j! (beta)_j.

At any fixed order q, positivity of the entire Hankel matrix is therefore reduced to finitely many solid minors in its initial portion. Our proof gives existence, not an effective numerical value of N_q, and does not establish those head inequalities. The original higher-order finite-parameter problem remains open.

## 2. Exact stationary killed transfer and weighted endpoints

For clarity recall the precise input to the argument. Let a,c be positive integers and b>0, and put s=a/D, t=c/D, u=b/D. A pair (L,M) of nonnegative integers has probability

    P(L=l,M=m)=u^b (b)_(l+m) s^l t^m/(l! m!).

Its means are a,c. Set X=(L-a,c-M); this is a centered lattice increment. On the strictly positive orthant E={1,2,...}^2, let P be the substochastic killed transition matrix

    P(z,w)=Pr(X=w-z), z,w in E.

Thus P^n(z,w) is the killed n-step kernel, with killing at each intermediate lattice time. Set the nonnegative vectors U,V, supported on the two axes of E, by

    U(x,1)=u^b s^(x+2a-1) (b+1)_(x+a-1)/(x+a-1)!,
    V(1,y)=u^b t^(y+2c-1) (b+1)_(y+c-1)/(y+c-1)!,

and zero elsewhere. Both are exponentially decreasing times a fixed power. Equation (3) of the linked paired-cycle proof is

    f_(n+2) = <U,P^n V>, n>=0.                               (1)

One can check the shift and endpoints directly from the word definition. The word of length n+2 has total deficits A=a(n+2)-sum L_i>=a and C=c(n+2)-sum M_i>=c. At internal cut k, the two ballot inequalities become sum_(i<k)(L_i-a)>=a-A and sum_(i<k)(c-M_i)>=c. Translate the walk by (A-a+1,1-c) to E. First M_0=0 and last L_(n+1)=0. The internal starting point is (A+L_0-2a+1,1), and ending point is (1,C+M_(n+1)-2c+1). The probability weight differs from the original word weight divided by Lambda^(n+2) by s^(-A)t^(-C). Summing the allowed first and last gap counts, with A>=a,C>=c, gives U and V by sum_(l=0)^j (b)_l/l!=(b+1)_j/j!. Conversely any killed internal path with these endpoint contributions reconstructs the original word. This proves (1).

The covariance is positive definite, with diagonal entries a+a^2/b and c+c^2/b and off-diagonal -ac/b. The law has exponential moments near the origin and positive mass at 0 and each signed coordinate unit vector. Hence it is strongly aperiodic. The cone exponent after whitening is p. We use the sharp killed cone limit and fixed-start survival estimates for this walk and its reverse as established in Sections 4--5 of the paired-cycle proof (based on Denisov--Wachtel, Ann. Probab. 43 (2015), 992--1044, and the convex-cone extension, Electron. J. Probab. 24 (2019), DOI 10.1214/19-EJP349). All moment, aperiodicity, interior accessibility and wedge-angle hypotheses were checked there. The arguments below use no rate in that limit.

## 3. Sectorial smoothing on l2(E)

The unrestricted transition on l2(Z^2) is a contraction by averaging lattice shifts. Its Fourier multiplier is the characteristic function phi(xi) of the increment (up to a harmless conjugation). Since the increment is centered, has positive definite covariance Sigma and a finite third moment,

    phi(xi)=1-(xi^T Sigma xi)/2+O(|xi|^3),
    1-|phi(xi)|=(xi^T Sigma xi)/2+O(|xi|^3)

near zero. On the compact Fourier torus away from zero its modulus is strictly less than one: equality in the triangle inequality would force e^(i xi.X) constant on the support, and 0 and both signed unit vectors are in the support. Therefore a finite constant L exists such that

    |1-phi(xi)| <= L (1-|phi(xi)|)                            (2)

everywhere. The same holds for the complex conjugate. The set of z in the closed disk satisfying |1-z|<=L(1-|z|) is closed and convex: equivalently |1-z|+L|z|<=L. By Fourier-Plancherel, every numerical range point of the unrestricted operator is an average of multiplier values against a probability density. Its compression P to l2(E) has numerical range contained in that of the unrestricted operator, using zero extension of vectors. Thus (2) holds throughout the numerical range W(P), and also on its closure.

Invoke the polynomial form of the Crouzeix--Palencia numerical-range spectral-set theorem for a bounded operator on a complex Hilbert space: ||h(T)|| <= (1+sqrt(2)) sup_(z in W(T)) |h(z)| for any polynomial h. Reference: M. Crouzeix and C. Palencia, *The Numerical Range is a (1+sqrt(2))-Spectral Set*, SIAM J. Matrix Anal. Appl. 38 (2017), 649--655, DOI 10.1137/17M1116672, equation (3); https://arxiv.org/abs/1702.00668. This theorem applies to infinite-dimensional Hilbert spaces, not just finite matrices. For h(z)=z^n(1-z)^k, (2) gives

    ||P^n(I-P)^k||_(2->2) <= C_k (n+1)^(-k), n,k>=0.           (3)

Indeed maximize r^n(1-r)^k over r in [0,1] (or use r^n<=exp(-n(1-r))). For n=0 or k=0 use the trivial bound, increasing C_k if necessary. This argument makes no reversibility, selfadjointness or nonnegative-spectrum assumption. In particular it remains valid at the real-shape parameters where the full moment conjecture is false.

## 4. Two boundary smoothing factors

For an arbitrary starting point z in E, the forward survival bound, and likewise its reverse analogue, is

    Pr_z(tau>m) <= C (1+|z|)^p (m+1)^(-p/2).                  (4)

For completeness, derive the arbitrary-start form from the fixed-start cone survival and conditional endpoint limits. Choose a fixed interior start z0, and j comparable to (1+|z|)^2 with a sufficiently large proportionality constant. For all sufficiently large j, with probability at least c j^(-p/2) the walk from z0 survives j steps and ends in a coordinatewise rectangle of order sqrt(j) whose lower corner dominates z. This follows from the positive interior limiting endpoint density after whitening and the fixed-start survival equivalent. Monotonicity of survival in the raw orthant follows by running identical increments from coordinatewise ordered starting points. The Markov property gives

    Pr_z0(tau>j+m) >= c j^(-p/2) Pr_z(tau>m).

Using the fixed-start upper bound and enlarging constants for bounded z,m proves (4). The reverse walk has the same covariance and wedge angle, and the same argument applies.

The unrestricted m-step transition supremum is O((m+1)^(-1)): by Fourier inversion it is bounded by the integral of |phi|^m, which has a Gaussian bound near zero and an exponentially small bound on its complement. Split a killed path after floor(m/2) steps, retain killing in its first part, and bound its second part by this unrestricted supremum. It follows that

    sup_w P^m(z,w) <= C (1+|z|)^p (m+1)^(-p/2-1).             (5)

For the row U^T P^m, summing over the terminal state and applying (4) gives an l1 bound O((m+1)^(-p/2)); using (5) gives an l-infinity bound O((m+1)^(-p/2-1)). Both follow because sum_z U(z)(1+|z|)^p is finite. Thus

    ||U^T P^m||_2 <= C (m+1)^(-(p+1)/2)=C (m+1)^(-alpha/2).

Use the reversed killed kernel (the transpose, because unrestricted convolution has counting measure as an invariant measure), with V in place of U, to get

    ||P^m V||_2 <= C (m+1)^(-alpha/2).                        (6)

The elementary inequality used in both cases is ||w||_2^2<=||w||_1||w||_infinity for nonnegative w. All weighted sums converge absolutely.

Since Delta^k f_(n+2)=<U,P^n(P-I)^k V>, factor off m=floor(n/3) powers on each side and apply (3),(6) to the middle n-2m powers. We obtain the decisive estimate

    |Delta^k f_n| <= C_k (n+1)^(-alpha-k), n>=0.              (7)

The finite initial indices n=0,1 (and any shifted small index in the argument) are absorbed in C_k. This is the time-smoothing improvement over an ordinary killed local-limit theorem.

## 5. Smooth regular variation and Hankel asymptotics

Here is a general discrete lemma. Suppose a real sequence v_n~A n^(-beta), beta>0, A>0, and for each k it obeys |Delta^k v_n|<=C_k(n+1)^(-beta-k). Then

    Delta^k v_n ~ (-1)^k A (beta)_k n^(-beta-k).

Proof: fix k and delta>0, put h=floor(delta n), and write the forward difference with step h as

    Delta_h^k v_n=sum_(0<=j_1,...,j_k<h)
                        Delta^k v_(n+j_1+...+j_k).

By the bound at order k+1, each summand differs from Delta^k v_n by at most C kh (n+1)^(-beta-k-1). Therefore, after multiplication by n^(beta+k), the difference between Delta^k v_n and h^(-k)Delta_h^k v_n has absolute value O_k(delta). For fixed delta the latter expression has limit

    A delta^(-k) sum_(j=0)^k (-1)^(k-j) binom(k,j)(1+j delta)^(-beta).

Let delta tend to zero; its limit is the kth derivative of A x^(-beta) at x=1. This proves the lemma (k=0 is the hypothesis). Apply it to (7) and the existing sharp equivalent.

Now take fixed strictly increasing nonnegative integer lists r,s of length k. Transform the rows of the matrix [v_(n+r_i+s_j)] into successive Newton divided differences at nodes r_0,...,r_i. Transform columns similarly at nodes s_0,...,s_j. The lower triangular transformation determinants are 1/Vand(r),1/Vand(s). For nonnegative integer t, the exact finite Newton expansion is

    v_(n+t)=sum_(ell=0)^t binom(t,ell) Delta^ell v_n.

For the entry at row i,column j of the transformed matrix, all terms ell<i+j vanish by polynomial degree. At ell=i+j the coefficient is 1/(i!j!): the leading term of binom(r+s,i+j) is (r+s)^(i+j)/(i+j)!, and the two divided differences extract the coefficient of r^i s^j. All higher terms are O(n^(-beta-i-j-1)) by the assumed bounds, because the lists are fixed. Thus the transformed entry is asymptotic to

    (-1)^(i+j) A (beta)_(i+j) n^(-beta-i-j)/(i!j!).

Extract powers and signs from rows and columns. The product of signs is +1. The determinant of the rising-factorial matrix [(beta)_(i+j)] is product_(j=0)^(k-1) j! (beta)_j: factor (beta)_i from each row, and evaluate the monic degree-j polynomial (beta+i)_j at i=0,...,k-1. The remaining determinant is the Vandermonde product of these consecutive integers. This proves the constant in Theorem B. In particular it is strictly positive, without assuming any moment representation for v.

For arbitrary gaps, use the strict solid-minor criterion, including its fixed-order version. A short proof is as follows. Suppose all solid minors of a finite matrix through order q are positive, and induct on k<=q. For k consecutive columns, Fekete's lemma (positivity of all (k-1)-minors in the first k-1 columns and of all consecutive k-row minors implies positivity of every k-row minor) gives positivity for arbitrary rows; its hypotheses follow from the induction and the solid k-minors. Next fix any k rows and apply the transposed lemma across columns, using the just-proved positivity for consecutive columns. This proves every minor of order k. Reference: A. Pinkus, *Totally Positive Matrices*, Cambridge University Press (2010), Section 2.1, Lemma 2.1, DOI 10.1017/CBO9780511691713.003. The lemma follows by the positive three-term determinantal identity inducting on the dispersion of the row list; no condition on larger minors is used.

For each k<=q the consecutive offset lists (0,...,k-1) give strictly positive solid Hankel minors beyond a threshold; choose N_q as the maximum of these finitely many thresholds. For any requested row/column lists with r_0+s_0>=N_q, their enclosing consecutive rectangle has all solid minors through order q positive, because each solid minor begins at a summed index at least r_0+s_0. Apply the fixed-order criterion to that finite rectangle. Finally multiplying sequence terms by Lambda^n only multiplies each minor by positive row/column factors; it cannot change the sign. This proves the uniform-in-gaps assertion.

## 6. Smooth convolution calculus and the renewal sequences

We strengthen the conclusion to the irreducible and cyclic counts. The paired-cycle theorem gives the renewal identities and sharp equivalents

    B(z)=1/(1-I(z)),  S=B(R)>1,  I(R)=1-1/S<1,
    R^n I_n ~ (K/S^2) n^(-alpha),
    R^n C_n ~ (K/S) n^(1-alpha).

An ordinary sharp equivalent does not control differences of these sequences. We supply the missing smooth convolution argument.

Fix beta>1 and an integer k>=0. On sequences indexed by nonnegative integers define the Banach space X_(beta,k) with norm

    ||w||_(beta,k)=max_(0<=j<=k) sup_(n>=0) (n+1)^(beta+j)|Delta^j w_n|.

It is complete: weighted uniform convergence at j=0 gives coordinatewise convergence, each finite difference then converges to the corresponding difference of the limit, and the uniform bounds for all j pass to the limit. The inclusion into l1 is continuous since beta>1. Finite support sequences belong to the space.

**Convolution estimate.** There is C=C_(beta,k)>=1 such that

    ||v*w||_(beta,k) <= C (||v||_1 ||w||_(beta,k)
                              +||v||_(beta,k)||w||_1).            (8)

To prove this choose a smooth function chi on R equal to one for t<=1/3 and zero for t>=2/3, with bounded derivatives on the transition interval. For n>=0 split the convolution exactly into

    sum_(i>=0) v_i chi(i/(n+1)) w_(n-i)
      + sum_(j>=0) w_j [1-chi((n-j)/(n+1))] v_(n-j),

with sequences extended by zero to negative indices. For n>=6(k+1), all nonzero terms of the first sum at any of the k+1 neighboring times n,...,n+k have i<=2(n+k+1)/3, so every corresponding n-i>=n/6. Similarly all nonzero terms of the second sum have j<=2(n+k+1)/3+1, and n-j>=n/6. The same bounds hold for terms with a nonzero finite difference of a cutoff: such a difference involves at least one nonzero cutoff value at these times. For these i,j, all ordinary time derivatives of order l<=k of either cutoff are O_k((n+1)^(-l)) uniformly, by differentiation of i/(n+1) or (n-j)/(n+1) (their numerators are O(n)). The same estimates hold for finite differences, by repeated integration of derivatives over unit intervals. For the other factor, the jth finite difference is O(||w||_(beta,k)(n+1)^(-beta-j)) in the first sum, and similarly for v in the second. Use the finite-difference Leibniz identity for products (with its shifted factors) to obtain the stated bound after summing |v_i| or |w_j|. For the finitely many smaller n, bound each term of Delta^j(v*w) by the l1 norm of one factor times the sup norm of the other, increasing C. This proves (8).

**Inverse closure inside l1.** If v in X_(beta,k) has a convolution inverse g in l1, then g belongs to X_(beta,k). Indeed approximate g in l1 by a finite support q so e=delta_0-v*q has l1 norm r with Cr<1. Then e in X by (8), and induction using (8) gives ||e^{*j}||_X<=j C^(j-1) r^(j-1)||e||_X for j>=1. The Neumann series sum_(j>=0)e^{*j} converges in X, and q times this series by convolution equals g in l1 by uniqueness of the inverse. This proves inverse closure. The argument also covers e=0 directly.

Apply this with v=f, beta=alpha. By (7), f belongs to X_(alpha,k) for every k. Its l1 inverse exists explicitly: g_0=1, g_n=-R^n I_n for n>=1, since I(R)<1 and B(R)<infinity. Therefore g belongs to every X_(alpha,k), so the smooth regular variation lemma applies to R^n I_n using its sharp equivalent. For the cyclic coefficients,

    (R^n C_n)_(n>=1) with zero at n=0 = g*(n f_n)_(n>=0).

By the elementary product difference rule, n f_n belongs to X_(alpha-1,k): the only nonzero differences of n are orders zero and one, and (7) controls the two resulting terms. Also g belongs to X_(alpha-1,k). Since alpha-1>1, (8) applies at beta=alpha-1. Thus the cyclic sequence obeys every required difference bound, and its sharp equivalent from renewal gives its smooth asymptotics. Changing the single n=0 value to C_0=1 preserves all tail statements. Shifting I by one and rescaling yields the conclusion for J, and shifting f yields M. Theorem A and the remaining parts of Theorem B follow.

## 7. Scope and next obligation

The new ingredient is the combination of centered aperiodic Fourier numerical-range control with two boundary heat-kernel l2 smoothing factors. A bare sharp cone equivalent, including the separated macroscopic-minor argument in the earlier all-width cone theorem, does not imply adjacent-minor positivity. We now obtain exact difference and solid-minor asymptotics at every fixed order, uniform-in-gap tail total positivity, and smooth renewal closure. All are analytic, not conclusions from bounded determinant tests.

The full original nonzero-subdivision Conjecture 10.5 remains open. This theorem is compatible with the earlier real-shape counterexamples and the failures of finite height caps: a sequence can fail Stieltjes at some finite size while all fixed-size minors sufficiently far along its uncapped tail are positive. No claim is made for nonzero vertical subdivisions, for arbitrary width >=4, for a common threshold at all orders, or for effective head certificates. The next steps are (i) quantitative cone-limit error and sector constants to make N_q explicit, (ii) an exact stationary lattice-transfer representation in higher width to extend the argument, and (iii) a uniform-order head--tail criterion or positive full scalar resolvent for the physical integer parameters. Independent mathematical review and scoped external priority adjudication remain pending.
