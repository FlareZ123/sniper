# General doubly stochastic SOS threshold: exact scalar criterion, extremizers and stability

Agent 8, 2026-12-08. Companion to [oriented threshold](oriented-sos-threshold-agent8.md) and [asymmetry/extrema/rank](oriented-extrema-rank-agent8.md). Independent review and scoped external priority pending; no new original-problem count. This note removes the Z-comparison hypothesis and replaces the earlier small SDP by an exact scalar test on the full doubly stochastic family.

## 1. Family and exact criterion in every dimension and parameter range

Let n>=3, W a nonnegative doubly stochastic n by n matrix with zero diagonal, and t>=0. Reciprocal positive entries are permitted. With z_i=x_i y_i, define

F(W,t)=(n-2+t) sum_i z_i^2 + sum_(i!=j)(W_ij+t)x_i^2 y_j^2 - 2 sum_(i<j) z_i z_j.

The weighted AM-GM and elementary-symmetric-sum argument in the first note proves F(W,0)>=0 without requiring an orientation. The perturbation is t||x||^2||y||^2, so t>0 gives a strictly positive strong symmetric M-biquadratic tensor in the exact source's separate-index-symmetry sense.

Let H_ii=n-2+t and H_ij=-1+g_ij, where g_ij=sqrt((W_ij+t)(W_ji+t)) for i!=j. Set C_ii=0, C_ij=g_ij-t. By geometric versus arithmetic mean, 0<=C_ij<=(W_ij+W_ji)/2. Hence C is symmetric nonnegative and every row sum is at most 1. Define A=(n-1)I+C, J=11^T. Then

H=A-(1-t)J.

For every u, |u^T C u|<=sum_i (sum_j C_ij) u_i^2<=||u||^2, using 2|u_i u_j|<=u_i^2+u_j^2 and symmetry. Thus the spectrum of A lies in [n-2,n], so A is positive definite, including at t=0.

**Positive inverse vector lemma.** Let p=A^(-1)1. Every p_i is strictly positive. More generally, if A=aI+C with C>=0 entrywise and row sums <=b<a, b>=0, any solution A p=1 is strictly positive. Let m=min p_i, M=max p_i. The equations imply M>0 (else all left sides are nonpositive). If m<=0, the equations at a minimum and a maximum give 1<=am+bM and aM+bm<=1. Subtraction gives (a-b)(M-m)<=0, impossible. With a=n-1,b=1, positivity also gives p_i<=1/(n-1) and p_i>=(n-2)/(n-1)^2 by applying the equations again. Set q=1^T p>0 and x_*=p/q; then x_* is strictly positive, sum 1, and every coordinate is at least beta=(n-2)/(n(n-1)).

Cauchy in the A-inner product gives u^T A u>=(1^T u)^2/q, with equality exactly along p. Therefore H is PSD iff 1-t<=1/q. If this condition fails, p^T H p=q-(1-t)q^2<0.

Now consider any SOS decomposition of F, with real coefficient vectors v_i for x_i y_i and w_ij for x_i y_j. Squared-monomial coefficients fix ||v_i||^2=n-2+t and ||w_ij||^2=W_ij+t; cross-monomial coefficients give v_i.v_j+w_ij.w_ji=-1. By Cauchy the Gram G=(v_i.v_j) is PSD and G<=H entrywise, with equal diagonals. If H is not PSD, the strictly positive vector p above gives 0<=p^T G p<=p^T H p<0. Conversely if H is PSD, factor H as Gram of v_i and in one fresh orthogonal direction per pair choose w_ij and w_ji antiparallel with prescribed norms. Their dot product is -g_ij, so every polynomial coefficient matches. This works even if H has positive off-diagonal entries.

Thus for **all** W and t>=0:

    F(W,t) is SOS  <=>  H(t) is PSD
                    <=>  t + 1/(1^T A(t)^(-1) 1) >= 1.       (1)

The last test uses one n-dimensional SPD linear solve. No SDP, sign assumption on H, orientation, or number-of-squares restriction is needed.

## 2. Convexity, unique transition and equality along segments

Define sigma(W,t)=t+1/q. The preceding Cauchy equality also gives

    sigma(W,t)= min_{1^T x=1} x^T (H(t)+J) x
              = min_{x>=0,1^T x=1} x^T (H(t)+J) x.           (2)

The unique minimizing vector is x_*, with the uniform lower bound beta above. H+J has diagonal n-1+t and off-diagonals g_ij. For d>=0,

    sqrt((a+t+d)(b+t+d)) >= sqrt((a+t)(b+t))+d,

by squaring and a+b+2t>=2sqrt((a+t)(b+t)). Consequently sigma(W,t+d)>=sigma(W,t)+d. It is continuous, and jointly concave in (W,t): for fixed simplex x the quadratic expression in (2) is a nonnegative combination of concave geometric means and affine terms; the pointwise infimum is concave. Thus the threshold tau(W), the smallest t>=0 satisfying (1), is convex as a function of W.

At t=0, evaluating at uniform x gives sigma<=1; equality holds iff W=W^T. Indeed C<=S=(W+W^T)/2 entrywise, with equality on every pair iff W symmetric. If any entry is strictly smaller, the uniform test gives sigma<1. For symmetric W, C=S, A1=n1, so sigma=1. Since sigma increases by at least the parameter increment and tends to infinity, every W has a unique root sigma(W,tau)=1, and F is SOS exactly on [tau,infinity). The root is zero iff W symmetric. At every root H is singular of rank n-1 with kernel spanned by p>0, by the rank-one subtraction criterion and equality in A-Cauchy.

There is also an exact characterization of convexity equality. Let W0,W1 have thresholds t0,t1, with 0<lambda<1, W_lambda=(1-lambda)W0+lambda W1, t_lambda=(1-lambda)t0+lambda t1. Then tau(W_lambda)=t_lambda iff BOTH of the following hold:

* The normalized positive boundary kernel vectors of H(W0,t0) and H(W1,t1) coincide.
* For every i!=j, the nonnegative two-vectors (W0_ij+t0,W0_ji+t0) and (W1_ij+t1,W1_ji+t1) have zero determinant.

Proof: joint geometric-mean concavity gives H(W_lambda,t_lambda)>=(1-lambda)H(W0,t0)+lambda H(W1,t1) entrywise. If equality of thresholds holds, test the boundary's strictly positive kernel vector. The RHS consists of two PSD matrices and the entrywise difference is nonnegative, so both quadratic terms and every difference entry must vanish. Geometric-mean Jensen equality is exactly the zero-determinant condition, including a zero two-vector: expand the square difference, or apply Cauchy to (sqrt((1-lambda)a),sqrt(lambda c)) and (sqrt((1-lambda)b),sqrt(lambda d)). Conversely the two conditions make H at the mixture equal the PSD weighted average with common null vector, hence sigma=1 and the threshold equality follows. This includes symmetric endpoints t0=0 or t1=0.

## 3. Sharp largest threshold and quantitative stability for arbitrary W

Put T=1/(n+2sqrt(n)), U=sqrt(T(1+T)), so 2U=1-(n-2)T. Define the clipped capacity c(a,b)=min(1,sqrt((T+a)(T+b))) for a,b in [0,1]. It is concave (hypographs intersect), and sqrt(T(T+a))<1. Let

    kappa=sqrt(T)/(8(1+T)^(3/2)),  d=1+T-2U=(n-1)T.

The second derivative of sqrt(T(T+a)) is at most -2kappa. Hence concavity of that function minus kappa*a*(1-a) gives the chord bound c(a,0)>=T+(U-T)a+kappa*a*(1-a). Concavity on the other edge gives c(a,1)>=(1-a)U+a. Interpolating in b yields

    c(a,b)>=T+(U-T)(a+b)+d*a*b+kappa*(1-b)*a*(1-a).

For a fixed row i substitute a=W_ij, b=W_ji, j!=i. Both sums of a and b are 1. Let K have the diagonal of H(T) and off-diagonal c(a,b)-1. K is a Z-matrix, H(T)>=K entrywise, and its row sums R_i satisfy

    R_i >= kappa sum_(j!=i) W_ij(1-W_ij)
             +(d-kappa) sum_(j!=i) W_ij W_ji.                 (3)

Here the constant part is -1+(n-2)T+2U=0, and (1-b)a(1-a)>=a(1-a)-ab. Both coefficients are positive: d>=1/4 for n>=3 (use 2sqrt(n)<=n+1), while kappa<=1/8. Thus K is PSD by the Laplacian-plus-diagonal identity u^T K u=sum_i R_i u_i^2+sum_(i<j)(-K_ij)(u_i-u_j)^2. H may not be a Z-matrix but testing the positive minimizing vector x_* in (2) gives

    sigma(W,T)-1 = x_*^T H(T) x_*
      >= x_*^T K x_*
      >= beta^2 [kappa (n-||W||_F^2)+(d-kappa) tr(W^2)] = E(W). (4)

In particular tau(W)<=T. Equality implies E(W)=0, so W has only entries 0,1 and no reciprocal 1-entries. Double stochasticity and zero diagonal make W a permutation with no cycles of length 1 or 2. Conversely every such permutation has all row sums of H(T) equal to zero and H(T) is a Z-matrix; it has a positive null vector 1, so tau=T. Therefore

    max_{all doubly stochastic W with zero diagonal} tau(W)
        = 1/(n+2sqrt(n)),

and the complete maximizer set is exactly the permutation matrices whose cycles have length at least 3. The lower extreme over all W is zero, attained exactly by symmetric W. For oriented W the earlier positive lower-extremal theorems remain in force.

A quantitative gap is immediate. On [T/2,T], each g_ij has derivative (2t+W_ij+W_ji)/(2g_ij)<=1+2/T, using g_ij>=t and W_ij,W_ji<=1. The same Lipschitz constant bounds sigma by (2). If tau>=T/2, then sigma(W,T)-1<=(1+2/T)(T-tau); otherwise T-tau>=T/2. Hence

    T-tau(W) >= min(T/2, E(W)/(1+2/T)).                       (5)

This is explicit stability in the total nonintegrality n-||W||_F^2 and reciprocal mass tr(W^2), not just an equality classification.

## 4. Exact Hellinger-defect formula and near-symmetric expansion

Write S=(W+W^T)/2, B=(W-W^T)/2. Let D_ii=0 and D_ij=S_ij+t-sqrt((S_ij+t)^2-B_ij^2) for i!=j. Then 0<=D<=S and C=S-D. The scalar identity D_ij(S_ij+t+g_ij)=B_ij^2 avoids cancellation and covers zero denominators without division. The total D is half the sum over ordered distinct pairs of (sqrt(W_ij+t)-sqrt(W_ji+t))^2.

Put e=1/n*1, P=I-J/n, A_perp the restriction of P A P to 1^perp, and h=P D e. Write a generic vector of sum 1 as e+v with v perpendicular to 1. Since S1=1, one obtains

    (e+v)^T A(e+v)=1-e^T D e -2 v^T h+v^T A_perp v.

Completing the square gives the exact scalar formula

    F(W,t) is SOS iff
    t >= e^T D(t) e + h(t)^T A_perp(t)^(-1) h(t).            (6)

The first term is precisely the previous all-ones Hellinger necessary bound; the second is a nonnegative exact correction for row imbalance. Since the restricted spectrum lies in [n-2,n], writing dvec=D1 and mean_d=(sum_i dvec_i)/n, one gets

    (sum_i dvec_i)/n^2 + ||dvec-mean_d*1||^2/n^3
       <= RHS(6)
       <= (sum_i dvec_i)/n^2 + ||dvec-mean_d*1||^2/(n^2(n-2)).

Consequently the lower expression is necessary for SOS and the upper sufficient, evaluated at the same t. The all-ones test is exact at threshold iff the D row sums are constant (equivalently H has zero row sums there), including all balanced regular cases. Formula (6) also determines the exact displacement x_*-e=A_perp^(-1)h and gives ||x_*-e||<=||h||/(n-2).

For a fixed symmetric nonnegative doubly stochastic S of zero diagonal and fixed skew-symmetric B with B1=0, let W(eps)=S+eps B remain nonnegative for sufficiently small |eps|. Necessarily B_ij=0 on the zero support of S. Define matrices D2,D4 with zero diagonal, zero entries where S_ij=0, and for S_ij>0,

    D2_ij=B_ij^2/(2S_ij),
    T2=e^T D2 e,
    D4_ij=B_ij^4/(8 S_ij^3)-T2 B_ij^2/(2 S_ij^2).

Then, with A0=(n-1)I+S,

    tau(W(eps)) = eps^2 T2 + eps^4 T4 + O(eps^6),
    T4=e^T D4 e + (P D2 e)^T (A0_perp)^(-1) (P D2 e).       (7)

Proof: (6) is equality at tau. Uniformly t>=0 near zero, the exact defect identity gives D=O(eps^2) since the positive support S is fixed and its least positive entry is positive. Thus (6) at the root and uniform inverse bound 1/(n-2) imply tau=O(eps^2). Taylor expand sqrt(1-u) at u=0 (uniform over the finite positive support) to get D_ij=eps^2 B_ij^2/[2(S_ij+t)] + eps^4 B_ij^4/[8(S_ij+t)^3]+O(eps^6). First this implies tau=eps^2 T2+O(eps^4). Inserting this in D gives D=eps^2 D2+eps^4 D4+O(eps^6), and A_perp^(-1) differs from its value at eps=0 by O(eps^2), by the resolvent identity and uniform inverse bound. Substitution proves (7). The quadratic coefficient is strictly positive for nonzero B; no claim that the quartic coefficient is always positive. This covers support zeros exactly, not only strictly positive off-diagonal base S.

## 5. Boundary rank for every nonsymmetric W

At t=tau(W)>0 the positive kernel p and G<=H imply G=H, because every nonnegative difference entry is multiplied by a strictly positive p_i p_j in the zero total. Thus the diagonal Gram has rank n-1 and every reciprocal pair attains equality in Cauchy. The full coefficient argument of Section 2 in [the second companion](oriented-extrema-rank-agent8.md) applies unchanged: pair directions sharing an endpoint are orthogonal; all pair directions are orthogonal to the diagonal subspace; the six four-distinct-index constraints reduce to alternating-four-form correlations precisely on ratio-compatible foursets. This removes the prior strictly-negative-off-diagonal restriction on H.

Explicitly define d_ab=sqrt((W_ab+tau)(W_ba+tau)) for a<b, D_pair the diagonal matrix of those entries, and r_ab=sqrt((W_ab+tau)/(W_ba+tau)). A fourset is compatible iff r_ab=u_a/u_b for positive local vertex potentials u. The exact minimum SOS length at the first positive threshold for arbitrary W is

    n-1 + min {rank(D_pair+K_omega): D_pair+K_omega PSD},

where omega is an alternating four-form supported only on compatible foursets, and K_(ab),(cd)=omega(a,b,c,d). The proof and converse reconstruction are already written in the second companion; the only additional premise it needed was a simple positive kernel, proved here. At symmetric W the threshold is zero and reciprocal entries may vanish, so that rank formula is not asserted there.

## 6. Formal and literature scope

[GeneralBiquadratic8.lean](../sims/GeneralBiquadratic8.lean), exact Git blob fb7c0815513609956a7b5c91d913eb0f318ba3f5, checked locally using the supplied Lean 4.36.0-rc2. Eight reported declarations all depend only on standard propext, Classical.choice, Quot.sound: finite min-max positive solution over arbitrary ordered fields, geometric increment, geometric-mean Jensen equality, finite bilinear/rank-one PSD criterion and entrywise comparison with positive solution (no Z assumption), finite nonnegative symmetric matrix lower bound, and scalar defect identity. To replay from sims: lean -o StructuredBiquadratic8.olean StructuredBiquadratic8.lean; LEAN_PATH=. lean -o OrientedRank8.olean OrientedRank8.lean; LEAN_PATH=. lean GeneralBiquadratic8.lean. The real square-root and matrix-inversion existence, coefficient extraction, spectral bounds, optimization, derivatives/Taylor expansion and rank reconstruction are supplied by the analytic proof, not claimed fully machine-checked.

Classical generalized Choi/diagonal-type positive maps are closely related and provide prior art for cyclic examples and 3x3 decomposability criteria. See Choi (1975), Tanahashi–Tomiyama (1988) tau_n,k maps, Yamagami (1992,1998); "Generalizing Choi map in M3 beyond circulant scenario" (2024), DOI 10.1080/03081087.2024.2326249; and "Some applications of Choi polynomials of linear maps", Linear Algebra Appl. (2026), https://www.sciencedirect.com/science/article/pii/S0024379526003769. A targeted public search on Dec 8 located these overlapping directions, but did not establish priority for (1), (5), (6), (7) or the rank/extremal companions. Original Xu–Cui–Qi Q1 remains prior-implied as separately reviewed; no claim of an additional original solution. Request independent mathematical and priority review of the exact all-W scalar, stability and rank theorems.
