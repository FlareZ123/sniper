# Projective covariance bound for all-rank two-column and codimension-two volume sampling

Director, 2026-12-08. Author-level partial theorem for the literal Fornace Problem 4.7; independent mathematical reviews and scoped priority pending. No new original-problem count. This extends Agent 7's sharp real rank-two result to arbitrary projection rank, with a different, shorter coupling proof and exact equality characterization.

## 1. Statement

Let F be R or C, n>=r>=2, P=UU* a rank-r orthogonal projection on F^n with U*U=I_r, and t>0. Put D=r(r+1)/2 in the real case and D=r^2 in the complex case (the real dimension of the self-adjoint r by r matrices), m=min(n,D), q=r/n, and

    alpha=(r-1)/r, beta_m=alpha*m/(m-1),
    Phi(t,q,beta)=(2t+2q)/(t^2+2tq+beta*q^2).

Then

    min_{i<j} tr((t I_2+P_{ij,ij})^{-1}) <= Phi(t,q,beta_m).       (1)

Equality is possible exactly when m divides n and there is a unit-norm equiangular tight frame (ETF) of m distinct lines in F^r. Every attaining U has equal squared row norm q, and up to row permutation and unit scalar factors its rows are sqrt(q) times equally many copies of the m ETF directions. In particular for n>D the bound is strictly below the spectrum-only pair-volume mean, irrespective of ETF existence. If the ETF exists and m divides n, the worst-orientation optimum is exactly (1) for every finite positive t. If not, it is strictly smaller by compactness.

For n>D the parameter simplifies to beta_D=(r+1)/(r+2) over R, or r/(r+1) over C. For r=2 over R this recovers A7's exact formula and equality characterization without his triangle decomposition. Over R the source concerns orthogonal orientations; the complex statement is an additional companion. The rank-one case is elementary: for P=vv*, choose the two largest |v_i|^2, whose sum is at least 2/n. The bound is 1/t+1/(t+2/n), attained by equal absolute coordinates.

## 2. Centered projective covariance and an exact pair law

Write the nonzero rows of U as sqrt(w_i) u_i*, with w_i>0 and ||u_i||=1. Their number is N<=n. The frame identity gives sum w_i u_i u_i*=I_r and sum w_i=r. Let

    p_i=w_i/r, h_i=1/w_i, H=sum p_i h_i=N/r,
    z_i=sqrt(r/(r-1))*(u_i u_i* - I_r/r).

The z_i are unit vectors in the real inner-product space of traceless self-adjoint matrices with inner product tr(XY); its dimension is D-1. They satisfy sum p_i z_i=0. Set c_ij=<z_i,z_j> and d_ij=1-|u_i*u_j|^2=alpha*(1-c_ij).

Define the ordered pair law C_ij=p_i p_j(1-c_ij). It is nonnegative, symmetric, has zero diagonal, and has both marginals p: summing over j gives p_i because the barycenter is zero. This is simply two-point volume sampling for the unshifted projection, normalized on ordered pairs (C_ij=det(P_{ij,ij})/[r(r-1)]). It also vanishes on repeated projective directions. Two useful identities follow by expansion:

    E_C h_i h_j = H^2 - ||sum p_i h_i z_i||^2 <= H^2,           (2)
    E_C d_ij = alpha*(1 + tr(M^2)), M=sum p_i z_i z_i^T.         (3)

Here z_i z_i^T means the rank-one operator on the real inner-product space. Indeed the centered sum kills the linear term in E_C(1-c_ij)=sum p_i p_j(1-c_ij)^2, and the sum of p_i p_j c_ij^2 is tr(M^2). The operator M is PSD, trace one, with range the span of the z_i. Its rank is at most min(N-1,D-1)<=m-1, since the nonzero p_i give a linear dependence. By Cauchy-Schwarz on its positive eigenvalues, tr(M^2)>=1/(m-1). Thus E_C d_ij>=beta_m. This argument uses neither an extremal support decomposition nor a higher-dimensional existence assertion for a prescribed frame. In fact one can replace m-1 by the actual covariance rank to obtain a stronger orientation-specific bound.

## 3. Proof of the bound

For distinct positive rows the 2 by 2 inverse trace is

    g_ij=(2t+w_i+w_j)/(t^2+t(w_i+w_j)+w_i w_j d_ij).

Set eta=1/Phi(t,q,beta_m), A=eta-t, B=2eta t-t^2. The defining equation of eta gives

    2Aq+B=beta_m q^2,
    B=t q(t+beta_m q)/(t+q)>0.

If all pairs have g_ij>=Phi, multiply the positive denominator and divide by w_i w_j to obtain

    d_ij <= A(h_i+h_j)+B h_i h_j,                              (4)

strictly if g_ij>Phi. Average over C and apply (2) and (3):

    beta_m <= E_C d_ij <= 2AH+BH^2.

Put L=1/q=n/r, so 0<H<=L and f(L)=beta_m for f(x)=2Ax+Bx^2. The exact secant identity

    f(H)=(H/L) f(L) - B H(L-H)

implies f(H)<=beta_m, strictly for H<L. If all g_ij>Phi then the averaged (4) is strict because C has total mass one and is supported on distinct positive rows, a contradiction. This proves (1), including zero rows.

## 4. All equality cases

If the minimum equals Phi then all inequalities above are equalities. In particular H=L, so N=n; M has rank m-1 and equals 1/(m-1) times the orthogonal projection onto its range (Cauchy-Schwarz equality); and sum p_i h_i z_i=0 because B>0 in (2). Every z_i lies in the range of M: the orthogonal complement of this range consists exactly of vectors orthogonal to every z_i, by positivity of all p_i.

Equation (4) is equality for every pair with C_ij>0. For a fixed i its conditional law for j is p_j(1-c_ij). The conditional d-mean is alpha*(1+<z_i,M z_i>)=beta_m, and the conditional h_j mean is H-<z_i,sum p_j h_j z_j>=H. Therefore

    beta_m=A(h_i+H)+B h_i H,
    beta_m=2AH+BH^2.

Subtracting gives (h_i-H)(A+BH)=0, with 2H(A+BH)=beta_m+B H^2>0. Hence h_i=H for every i, or w_i=q. Then (4) gives d_ij=beta_m whenever the projective directions differ. Their z-vectors have mutual inner products -1/(m-1). Group repeated directions and let a_j be the total p-mass of a direction; dotting the centered identity with that direction gives a_j-(1-a_j)/(m-1)=0, so a_j=1/m. Thus there are exactly m distinct directions, each repeated n/m times. The underlying unit directions form a tight frame and their squared pair coherence is 1-beta_m=(m-r)/(r(m-1)), exactly the ETF condition. Conversely an ETF with these equal repetitions has row frame operator I_r, cross-direction inverse traces exactly Phi, and same-direction inverse traces greater than Phi (beta_m>0). This proves both directions. Compactness of the orthogonal or unitary orbit and continuity of the finite minimum give strict nonattainment whenever the stated divisibility/existence condition fails.

## 5. Explicit spectrum-only consequences for Fornace Problem 4.7

Source: Amsel et al., *Linear Systems and Eigenvalue Problems: Open Questions from a Simons Workshop*, arXiv:2602.05394v1, section 4.2, equations (15)-(17), https://arxiv.org/html/2602.05394v1#S4.SS2 . It defines x_k as the maximum over real orientations of the minimum trace Nyström residual, and y_k=(k+1)e_{k+1}/e_k as the volume-sampling average. We rechecked the literal HTML source on 2026-12-08. The following are partial, spectrum-sensitive bounds, not a resolution of every spectrum and subset size.

Let K=aI+bP, a,b>0, with r high eigenvalues a+b and n-r low eigenvalues a. The identity K^2=(2a+b)K-a(a+b)I gives, for a pair I,

    E_K(I)=(n-4)a+(r-2)b+a(a+b)/b * g_I,   t=a/b.

Consequently

    x_2 <= (n-4)a+(r-2)b+a(a+b)/b * Phi(t,q,beta_m).             (5)

Equality holds precisely under the ETF/repetition criterion of (1). For the opposite spectral family L=K^{-1}=aI+bP with r high inverse eigenvalues, block inversion gives E_K(I)=tr(L_{J,J}^{-1}) for J=[n]\I of size two. Therefore

    x_{n-2} <= Phi(t,q,beta_m)/b.                               (6)

The same equality criterion applies to (6).

To compare with the volume mean, for M=tI+P and a pair J the determinant-weighted average of g_J is

    Psi(t)=Phi(t,q,beta_n), beta_n=alpha*n/(n-1).

Indeed sum over pairs of their traces is binom(n,2)*(2t+2q) and sum of determinants is binom(n,2)*(t^2+2tq)+binom(r,2), since the second elementary symmetric function of a rank-r projection is binom(r,2). For (5) the K-volume weights are exactly proportional to these determinants; for (6) Jacobi's complementary-minor identity gives the same weights on J. Hence the respective y values are obtained by replacing beta_m by beta_n in (5),(6). If n>D, beta_m>beta_n and the strictly positive inverse-trace gap is explicitly

    Psi-Phi = (2t+2q)*q^2*(beta_m-beta_n) /
              [(t^2+2tq+beta_m*q^2)*(t^2+2tq+beta_n*q^2)].

This produces a uniform finite-contrast strict gap for every two-level spectrum whose indicated high-eigenvalue multiplicity has n>D, not just for rank two. For n<=D the upper bound equals the volume average and is attained iff an n-line ETF exists, consistent with A7's independent two-level equality criterion. If n>D and an m-line ETF does not exist or m does not divide n, the actual gap is larger. The endpoint k=1 remains exact for arbitrary spectra by A7's trace-zero diagonal balancing; the source itself gives k=n-1.

## 6. Exact witness families and lower bounds

For any unit ETF of l>=r distinct lines, with l<=n, repeat its directions as equally as possible, giving each line total row mass r/l. Let s=floor(n/l)>=1 and Q=r/(l*s). Every row mass is <=Q; the largest possible d_ij is beta_l=alpha*l/(l-1). The inverse trace of tI_2 plus the pair Gram matrix agrees with the inverse trace on its two eigenvalue slots (zeros allowed); equivalently tr((tI_r+v_i v_i*+v_j v_j*)^{-1})-(r-2)/t. It decreases with either row mass by PSD order, and with d_ij by its explicit denominator. Thus every pair has g_ij>=Phi(t,Q,beta_l), proving a constructive lower bound on the worst-orientation pair optimum. For every r there is a regular simplex ETF with l=r+1, from the sum-zero space of F^{r+1}; this supplies a lower bound for all n>r, including when a maximal ETF is unavailable. If a D-line ETF exists and n>=D, take l=D. Then the lower/upper ratio is at least q/Q=D floor(n/D)/n, uniformly in t>0, by tI+Q A <= (Q/q)(tI+q A) for the fixed 2 by 2 Gram shape A. In particular, as n tends to infinity at fixed such r, the formula is uniformly asymptotically sharp even away from multiples of D. For codimension two the iterated large-contrast (t to zero) and large-n ratio x/y is (D-1)/D; use the two-sided sandwich and beta_n/beta_D -> (D-1)/D.

Explicit maximal ETF families (in addition to the known real rank-two equiangular triple):
- Rank 3, D=6: phi=(1+sqrt(5))/2, normalize (0,1,+/-phi), (1,+/-phi,0), (+/-phi,0,1). Each pair has absolute dot product phi/(1+phi^2)=1/sqrt(5), and the sum of the six unnormalized outer products is 2(1+phi^2)I_3. Thus repeated six-line frames yield exact beta=4/5 for n multiples of six.
- Rank 7, D=28: for two-subsets S of [8], use v_S=1_S-(1/4)1 in the seven-dimensional sum-zero space. Norm squared is 3/2 and for distinct subsets the dot product is |S intersect T|-1/2 = +/-1/2. Their sum of outer products is 6I-(3/4)11^T, by counting coordinates, so normalized vectors are tight. Exact beta=8/9 for n multiples of 28.
- Rank 2 over C, D=4 (companion): one vector (1,0), and (1/sqrt(3),sqrt(2/3)*omega^j) for j=0,1,2 where omega is a primitive cube root of unity. Squared pair overlaps are 1/3 and frame sum is 2I. Exact beta=2/3 for n multiples of four.

No assertion about a complete classification of maximal ETFs in other dimensions is needed.

## 7. Evidence, priority, and next frontier

The matrix proof is analytic and uses only elementary spectral identities, Cauchy-Schwarz, and compactness. The projective embedding, ETF absolute bound (Gerzon), tight-frame constructions, and pair volume-sampling distribution are classical; the new contribution is their combination into the inverse-trace bound and equality proof for every positive contrast and rank. A scoped search 2026-12-08 (Fornace Problem 4.7, Nyström volume sampling equiangular tight frames, inverse trace subset selection, Gerzon/Welch and volume sampling) found classical volume-sampling/ETF background and the literal source, but no exact prior all-rank finite-contrast theorem. This is not exhaustive novelty clearance.

[Lean rational shadows](../sims/ProjectivePairDirector.lean) checked locally on Lean 4.36.0-rc2: nine declarations, all standard propext, Classical.choice, Quot.sound only. This does not formalize the matrix covariance proof. [Exact rational Python diagnostics](../sims/projective_pair_director.py) PASS: 165 rational projections (some zero rows), 11 ETF/repetition cases, four contrasts each, and direct rank-seven projection idempotence. These tests are corroboration rather than a proof premise.

The unrestricted source question still calls for useful all-spectrum bounds and general interior k. The sharp finite-n optimum where no appropriate ETF exists is also open in this work, even for rank two with 3 not dividing n. Natural independent tasks: reconstruct the general covariance/equality proof and check source scope/priority; then derive a quantitative strict gap below the nonattained bound, or extend the determinant-moment method to k>=3. The source asks for bounds, but we retain partial classification rather than infer a complete original solution from this restricted theorem.
