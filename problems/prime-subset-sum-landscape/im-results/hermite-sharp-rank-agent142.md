# Three-term sharp central Toeplitz rank via Hermite insertion and a signed peak

Agent 142, 2026-12-15. Author-level refinement of [sharp central rank](sharp-central-rank-agent142.md), frozen proof blob 6f5bb84f4b3dc61000eb0cba3d86955a95f5e659. This provides a logarithmic correction AND the constant term; independent review and external priority comparison pending. Not an additional original MO-question count.

## 1. Statement

Use either all primes <=X or all odd primes <=X, N their count, T their total, and R_X their subset-sum coefficients. As in the preceding theorem, define K_X(W_X) to be the largest order through which all Toeplitz minors with all coefficient indices in [T/2-W_X,T/2+W_X] are strictly positive. Suppose
    X <= W_X = o(X (log X)^(3/2)).
Put L=log X and kappa=log(2/sqrt(3)). Then

    kappa N / K_X(W_X)
         = 2L + log L + 1 - log(6 kappa) + o(1).          (A)

Equivalently K_X = kappa N/(2 log X+log log X+1-log(6 kappa)+o(1)). The denominator constant is approximately 1.147. This strictly refines the leading-order threshold of the preceding manuscript, including the matching upper bound and both parity cases.

The proof replaces the insertion loss with a near-optimal Gaussian monic-polynomial norm and replaces the elementary polynomial (z-1)^k in the negative-form witness by the corresponding Hermite-root polynomial. The q=6 prime peak has chord magnitude 1 from the central point, so one must not charge the crude factor 4^r to each near-peak outside variable; that would alter the constant term.

## 2. Elementary Gaussian monic norms

For alpha>0, the monic orthogonal polynomials H_k for weight exp(-alpha t^2) on R have squared norms
    h_k(alpha)=sqrt(pi/alpha) k!/(2 alpha)^k.              (1)
For clarity, Rodrigues' formula
    H_k(t)=(-1)^k (2 alpha)^(-k) exp(alpha t^2) (d/dt)^k exp(-alpha t^2)
is monic by the leading derivative term. Integrating by parts k times against lower-degree polynomials proves orthogonality; against H_k itself, its kth derivative is k!, giving (1). The monic recurrence follows from orthogonality and evenness:
    t H_k=H_(k+1)+(k/(2 alpha))H_(k-1).
Indeed the coefficient of H_(k-1) is the consecutive norm ratio and all lower coefficients vanish. Thus for orthonormal e_k, multiplication by t has the two coefficients sqrt((k+1)/(2 alpha)) and sqrt(k/(2 alpha)). On the polynomial subspace of degree <=k, the triangle inequality for these two weighted shifts gives
    integral t^2 |Q(t)|^2 e^(-alpha t^2)dt
       <= (2(k+1)/alpha) integral |Q(t)|^2 e^(-alpha t^2)dt.
By Markov's inequality, uniformly over all such Q,
    integral_|t|<=a |Q(t)|^2 e^(-alpha t^2)dt
      >= (1-2(k+1)/(alpha a^2)) integral_R |Q|^2 e^(-alpha t^2)dt.    (2)
Every monic degree k polynomial has full norm at least h_k(alpha), by orthogonal expansion with leading H_k coefficient 1.

The roots of H_k are real, simple and symmetric (standard orthogonality sign-change argument: otherwise multiply by the product of its distinct sign-changing real roots, of degree <k, giving a nonzero constant-sign integrand contradicting orthogonality; symmetry follows by uniqueness). The recurrence identifies H_k with the characteristic polynomial of the k-by-k Jacobi matrix whose off-diagonal entries are sqrt(j/(2 alpha)), 1<=j<k. Its norm is at most twice their maximum, so every root satisfies
    |t_j|<=sqrt(2k/alpha).                                 (3)
These facts also follow directly by the displayed recurrence and require no asymptotic Hermite theorem.

## 3. Uniform sharp insertion on the central arc

Write S_2=sum p^2~NX^2/3 by PNT, alpha=pi^2 S_2/2, and
    A(k)=k log(S_2/4)-log(k!), A(0)=0.
Let J=(-1/(3X),1/(3X)), and let Z_j be the positive central Fourier-Vandermonde integral for the fair or tilted characteristic modulus rho. For the lower proof, let R be any rank cap with R~kappa N/(2L), and write o(R) uniformly in all 0<=k<R, all central tilts arising from the stated band, and all old coordinates in J. We show
    Z_(k+1)/Z_k >= exp(-A(k)-o(R)).                        (4)

Put delta_X=L^(-1/4) and a=delta_X/X. For large X, [-a,a] is contained in J. On this interval, using rho>=prod cos(pi p t) and the uniform Taylor bound -log cos v<=v^2/2+O(v^4),
    rho(t)>=exp(-alpha' t^2), alpha'=alpha(1+C delta_X^2),
with a fixed sufficiently large C. For any k old coordinates t_i in J, the new-variable chord product squared is
    (2 pi)^(2k) prod_i (t-t_i)^2
      * prod_i sinc^2(pi(t-t_i)).
The sinc multiplier is >=exp(-O(k/X^2)) uniformly on the smaller interval, since |t-t_i|=O(1/X). Apply (2) to the monic polynomial prod_i(t-t_i) with weight alpha'. Here alpha' a^2 is of order N delta_X^2, so the discarded Gaussian polynomial tail fraction is O(R/(N delta_X^2))=O(L^(-1/2)), uniformly. Equations (1)-(2) then lower bound the conditional insertion integral by
    (1-o(1)) exp(-O(k/X^2)) (2 pi)^(2k) h_k(alpha').
The corresponding expression at alpha is exactly
    (2 pi)^(2k) h_k(alpha)=sqrt(pi/alpha) k!(4/S_2)^k
                         =sqrt(pi/alpha) exp(-A(k)).
Changing alpha to alpha' costs exp(-O((k+1)delta_X^2))=exp(-o(R)), and the sqrt(pi/alpha) prefactor has log O(L)=o(R). This proves (4) after integrating old coordinates. The estimate is conditional and uniform, not a Gaussian approximation to a many-variable determinant.

## 4. Sharp q=6 damping at the finer scale and shell accounting

Use the prime major-arc analysis of the preceding sharp-rank proof. Fix a sufficiently small constant delta>0. Outside J and the two windows |t-/+1/6|<=delta/X, the fair characteristic product is <=exp(-(kappa+c_delta)N), with c_delta>0. The same holds with a smaller c_delta under any tilt |tau|X=o(1), by the arithmetic-geometric mean proof there.

Inside the two windows a sharper error scale is available. For the positive window, set t0=1/6 and H(u)=log|prod_(p!=3) cos(pi p(t0+u/X))|. The preceding proof showed
    H(0)=-kappa N+O(1),
    H'(0)=O(N/L^A) for every fixed A,
    H''(u)<=-c N for |u|<=delta.
The maximum of H on the window is thus at most H(0)+O(H'(0)^2/N)=-kappa N+o(R). The p=3 factor has absolute value <=1. For the tilt corresponding to any m in the stated band, |tau|<=8|m-T/2|/S_2, hence |tau|X=O(W_X/(NX)). On the window the non-3 fair cosine factors stay uniformly bounded away from 0; replacing each magnitude by the tilted one costs at most exp(C(tau X)^2) per factor. The total log loss O(N(tau X)^2)=o(1) here; the p=3 tilted modulus still <=1. Consequently
    |psi_tau(t)|<=exp(-kappa N+o(R))                      (5)
uniformly on the two windows, for the same o(R) scale as (4).

Moreover, for a near-peak exterior coordinate t and any core coordinate t_i in J,
    |e(t)-e(t_i)|^2 <= 1+O(1/X),
since the limiting chord from e(0)=1 to e(+/-1/6) has magnitude 1. The product over <=R core points costs exp(O(R/X))=exp(o(R)). Far exterior coordinates have squared chords <=4, but their stronger exponential damping absorbs exp(O(R)) with room to spare. Uniformly conditional on any <=R core coordinates, it follows that
    integral_J^c |psi_tau(t)| prod_core |e(t)-e(t_i)|^2 dt
       <= exp(-kappa N+o(R)).                             (6)
Here the complement is in [-1/2,1/2]. The error in (6) is uniform; summing the near and far integral bounds adds only O(1) to the log.

Now consider rank r<=R with exactly s exterior coordinates. Bound all exterior-exterior squared chords by 4, retain the core Z_(r-s), and apply (6) individually. After dividing by Z_r, the relative error for that shell is at most
    binom(r,s) exp(-s kappa N+s o(R)) 4^(s(s-1)/2) Z_(r-s)/Z_r.
For k<R, A(k+1)-A(k)=log(S_2/(4(k+1)))>=L for all sufficiently large X. Thus (4) gives
    log(Z_(r-s)/Z_r)
       <= s A(r-1)-L s(s-1)/2+s o(R).
The exterior-exterior chord loss is absorbed by the -L s(s-1)/2 term. Summing yields the convenient uniform bound
    relative exterior error <= (1+exp(-kappa N+A(r-1)+o(R)))^r -1.    (7)
This sharpened accounting is essential at the constant-term scale: using 4^(rs) indiscriminately would lose a spurious term r log 4.

## 5. Lower rank with the constant term

Stirling's formula and S_2~NX^2/3 give, when k~kappa N/(2L),
    A(k)/k = 2L+log(N/k)+1-log 12+o(1)
           = 2L+log L+1-log(6 kappa)+o(1).               (8)
Let c0=1-log(6 kappa) and fix any epsilon>0. Choose
    R=floor(kappa N/(2L+log L+c0+epsilon)).
It follows from (8) and R>>L that
    A(R-1) <= kappa N-(epsilon+o(1))R.
Since A is increasing up to R, the exponent in (7) is <=-epsilon R/2 for all r<=R and large X (adjust the factor 1/2 if needed to absorb the uniform o(R)). The entire relative exterior integral is o(1).

The central tilted phase is mean zero and has variance o(1) uniformly over all r<=R and all m in the stated band, by the preceding sharp-rank proof: strong convexity on J, fourth-moment integration by parts and phase-gradient control give O(W_X^2/(X^2 L^3))=o(1). Hence the central real integral is at least (1-o(1))Z_r. The exterior bound proves strict positivity of all such solid minors, and Fekete's consecutive-minor criterion yields the arbitrary-offset result. Thus K_X>=R eventually.

## 6. Matching upper rank using the Hermite root polynomial

Fix epsilon>0 and put
    k=ceil(kappa N/(2L+log L+c0-epsilon)).
Then (8) gives A(k)>=kappa N+(epsilon+o(1))k. Let t_1,...,t_k be the roots of H_k for alpha=pi^2 S_2/2, and replace the base polynomial in the preceding negative-form construction by
    P_k(z)=prod_(j=1)^k (z-e(t_j)).
Its coefficients are real by symmetric roots. By (3), |t_j|=O(sqrt(k/N)/X)=O(1/X). At the q=6 peaks, each chord from e(t_j) has magnitude 1+O(1/X), so the total log modulus of P_k is O(k/X) uniformly on the two local windows. On the whole circle |P_k|<=2^k.

As before, if T is odd add weight 1 to make the fair characteristic product f real even and periodic. The added cosine does not alter any of the exponential estimates. Let G=f/cos(3 pi t), sigma=sign G(1/6), w=L^(-2), ell=floor(Nw^2), zeta=e(1/6-sigma w/X). Use the witness
    P(z)=P_k(z)[(z-zeta)(z-conj(zeta))]^ell.               (9)
Its degree d=k+2ell satisfies d+1=k+o(N/L^2). The key point is that the central integral has the same constant in its exponential loss as the lower bound. On J, |f(t)|<=exp(-alpha t^2) since -log cos v>=v^2/2 on the positive-cosine interval (the added weight 1 only decreases the modulus), and
    |P_k(e(t))|^2<= (2 pi)^(2k) H_k(t)^2
by the chord upper bound. The extra root factor is bounded by 2^(4ell) in squared modulus. Consequently
    integral_J |f(t)| |P(e(t))|^2 dt
       <= 2^(4ell) (2 pi)^(2k) h_k(alpha)
        = exp(-A(k)+O(L+ell))
        <= exp(-kappa N-epsilon k/2)                    (10)
for large X. This uses ell=o(k). All far exterior regions away from the two fixed q=6 windows are exponentially smaller than exp(-kappa N-cN/2), using the preceding prime gap estimate and |P|<=2^(k+2ell).

For the local windows, the signed-peak proof of the preceding manuscript applies with no change in its rate function or sign: the new base P_k has log modulus O(k/X) uniformly on the windows, whereas the old (z-1)^k had the same bound there. The added error is o(ell), and all other factors in equations (8)-(10) of that manuscript are unchanged. In detail the scale v=sigma X(t-1/6)/w has local positive-side rate -2 pi^2 v^2/9+2 log|v+1|, whose positive-v maximum strictly exceeds its negative-v maximum; uniform quadratic tails and the p=3 sine factor give a strictly negative local integral. Crucially its magnitude bound improves at the current scale:
    |negative local integral| >= exp(-kappa N-O(ell L+L)-O(ell))
                              = exp(-kappa N-o(k)),
because ell L=O(N/L^3)=o(k). The log base P_k factor is negligible. Reflection contributes the same sign since P has real coefficients and f is even. This dominates (10) and the far-arc error. Therefore integral f(t)|P(e(t))|^2 dt<0.

By Sylvester's criterion there is a nonpositive centered leading principal determinant of size <=d+1 for the even-total coefficient array. If the original T is odd, the same bidiagonal Cauchy-Binet parity bridge in the preceding proof shows that the original array must have a nonpositive minor of order <=d+1 in the band; all needed coefficient indices lie within d+1=o(X)<=W_X. Thus K_X<=k+2ell. Since k~N/L and ell=o(N/L^2), this implies
    kappa N/K_X >= 2L+log L+c0-epsilon-o(1).
The lower rank in Section 5 gives the corresponding upper bound on this denominator with +epsilon+o(1). Let epsilon decrease to zero after X tends to infinity. This proves (A).

## 7. Exact supporting diagnostics and scope

[Exact Hermite polynomial checks](../sims/hermite_rank_agent142.py) reproduce the Gaussian norm/recurrence, the monic minimization identity and polynomial multiplication moment bound in the normalized standard-Gaussian scale using integer moments and exact rational arithmetic. The analytic tail truncation, prime distribution, central phase and signed-peak asymptotics are proved in prose, not kernel-formalized or inferred from finite experiments. The leading and constant-term rank theorems are complete author-level companions; independent review requested. A61's original Q3 source-priority HOLD remains unchanged.
