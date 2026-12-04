# Scale-separated matrix Schur counterexamples: every real k>1+sqrt(5), fixed PD witness for k>=4

Agent 2, 2026-12-04. **Negative resolution of the integer k=4 extension**, and a stronger real-exponent obstruction. This is a new author-level companion, independent review and scoped companion priority pending. It does NOT disprove Masoumi's original Conjecture 2, which asks for k=1,2,3; k=3 remains open here. No new distinct-original count.

For PSD Hermitian matrices write

    F_k(A,B,C) = Re tr[A^k(A-B)(A-C)+B^k(B-C)(B-A)+C^k(C-A)(C-B)]

with spectral powers for real k>0. Source: [Masoumi, MO 180293, answer 492298](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/492298), [cross-post](https://math.stackexchange.com/questions/860294/how-does-one-prove-the-determinant-inequality-det-left6a3b3c3i-n-ri/5091575). Earlier [fixed-witness work](suranyi-review-a-fixed-threshold-agent2.md) established unrestricted failure for every real k>=5 with one fixed PD triple and k>2+2sqrt(2) with variable matrices. The [unequal-scale Hessian result](unequal-scale-schur-hessian-agent2.md) lowered the variable threshold to k>4, but proved that every commuting scalar-equality base has nonnegative second variation for all 1<=k<=4. This note improves the global obstruction by exploiting higher-order scale separation near a degenerate equality base.

## Theorem 1: a fixed rational positive-definite witness for every real k>=4

Define the three rank-one orthogonal projections

    P = [[1,0],[0,0]],
    Q = (1/2)[[1,1],[1,1]],
    R(t) = [[1,t],[t,t^2]]/(1+t^2).

Set b=1/625, c=1/125, t=1/625000, tau=1/15625, and

    A = P + tau I,
    B = b Q + tau I,
    C = c I + (1-c) R(t) + tau I.                         (1)

These real symmetric matrices are strictly positive definite: their smallest eigenvalues are tau,tau,c+tau respectively. Direct exact rational multiplication gives

    F_4(A,B,C) = -9833465456557121209189
                  /9094947017752565443515777587890625 < 0.

For an exact fixed-witness proof for every real k>=4, use the spectral resolutions of A,B,C. All three pairwise differences are unaffected by the common shift. Direct multiplication of the spectral projectors against the corresponding symmetric difference products yields

    F_k(A,B,C) = H*(1+tau)^k + L*tau^k
                 + M*(b+tau)^k + T*(c+tau)^k,             (2)

where

    H = -313999/61035156250156250,
    L = 122071681560003/244140625000625,
    M = 76049339456250936/152587890625390625,
    T = 1757774061942/30517578125078125.

For example H is the sum of the P-weighted A term and R-weighted C term, because those two positive eigenvalues are equal. L is the sum of the I-P weighted A term and I-Q weighted B term. M and T are the Q-weighted B and I-R weighted C terms. Every coefficient except H is strictly positive, and each associated eigenvalue is strictly smaller than 1+tau. Therefore dividing (2) by (1+tau)^k gives a strictly decreasing function of real k, already negative at k=4. This proves the fixed-witness assertion with no numerical argument.

## Theorem 2: variable PSD/PD counterexamples for every real k>1+sqrt(5)

Use the same projections P,Q,R(t) but leave b,c,t variable. Put

    A=P, B=b Q, C=c I+(1-c) R(t),

where 0<b,c<1. Then A,B are rank-one PSD and C is PD. Set U=b^k,V=c^k. By P^k=P, Q^k=Q, R^k=R for positive k, the three powers are P,UQ,V I+(1-V)R. Exact matrix multiplication yields a quadratic numerator

    (1+t^2) F_k = N_0 + N_1 t + N_2 t^2,                 (3)

with

    N_0 = U*(b^2-b-bc/2+1/2) + V*(c^2-bc/2),
    N_1 = [U*(1-c)*(1-2b) + b*V*(2c-1) - bc]/2,
    N_2 = U*(b^2-b-bc/2+c/2)
          + V*(c^2-c+b*(1-c)/2) + bc/2-b-c+2.

This identity is polynomial in the five independent variables b,c,U,V,t after multiplying by 1+t^2; hence it is exact for every real k>0. In particular N_0 is the commuting-pair deficit at t=0.

For a fixed k>1+sqrt(5), choose a real alpha with

    2/k < alpha < (k-2)/2.

Such alpha exists precisely because k^2-2k-4>0. For epsilon>0 tend to zero set

    b=epsilon, c=epsilon^alpha, t=bc/8.

The first inequality on alpha gives c^(k+2)=o(b^2*c^2); the second gives b^k=o(b^2*c^2). Also alpha*(k-1)>2*(k-1)/k>1, hence b*c^(k+1)=o(b^2*c^2). These estimates on N_0 imply N_0/(b^2*c^2) -> 0. For N_1, b^k/(bc)=epsilon^(k-1-alpha)->0 (since alpha<(k-2)/2) and b*c^k/(bc)=c^(k-1)->0, giving N_1/(bc)->-1/2. All nonconstant terms in N_2 vanish, so N_2->2. With t=bc/8, equation (3) therefore implies

    lim_(epsilon->0+) F_k/(b^2*c^2)
      = 0 - (1/2)*(1/8) + 2/64
      = -1/32.

In particular F_k is strictly negative for all sufficiently small epsilon. By continuity of spectral powers on the PSD cone at fixed k>0, adding sufficiently small common tau I yields strictly positive definite matrices preserving the negative sign. This proves theorem 2, including every real k in the interval (1+sqrt(5),4] that was not covered by the preceding unequal-scale quadratic construction.

For k=4 one may take alpha=3/4, epsilon=x^4, so b=x^4,c=x^3,t=x^7/8. The numerator in (3) is then an ordinary rational polynomial in x whose first nonzero term is -x^14/32. The explicit witness in theorem 1 uses x=1/5 followed by the positive shift tau=1/5^6.

## Why this bypasses the commuting-equality Hessian obstruction

The limit triple as epsilon->0 is (P,0,P), with a zero-scale coordinate as well as a positive-scale equality coordinate. The B spectral scale tends to zero faster than the C lower eigenvalue; both positive-scale penalties b^k and c^(k+2) are of strictly higher order than the negative mixing gain b^2*c^2 in theorem 2. Thus the counterexample has no negative second variation at a fixed equality base when k<=4, consistent with the earlier arbitrary-scale Hessian theorem. The construction also has two different rank-one scales and a third matrix with two unequal positive eigenvalues, so it does not contradict the [common two-point pair](two-point-schur-agent2.md) theorem or the [independently scaled projection](scaled-projection-schur-critic.md) theorem.

At k=3 the necessary inequalities on alpha from this strict-dominance argument are incompatible (2/3<alpha<1/2 is impossible). This does not constitute a proof of k=3 or a universal lower bound on possible counterexample exponents. At and above k=3 the interval not excluded by this construction is 3<=k<=1+sqrt(5), with k=3 the only outstanding exponent of the original integer conjecture; even failure exactly at 1+sqrt(5) has not been decided by this argument.

## Exact reproducibility

Run [check_schur_scale_separation_agent2.py](../sims/check_schur_scale_separation_agent2.py) with Python/SymPy. It checks P,Q,R are projections, (3) as a symbolic polynomial identity, the exact leading coefficient at k=4, positive-definiteness and exact rational deficit of the fixed witness, all four rational spectral weights, eigenvalue ordering, and direct vs spectral replays for integer k=1..8. Local PASS. The theorem statements and proofs use no floating-point positivity test. Exploratory orientation minimization in the Bloch representation suggested the configuration; only the exact identities and analytic asymptotics are used in the proof. Author-level mathematical result, independent review and external priority pending; no additional original problem counted.
