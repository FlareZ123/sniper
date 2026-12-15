# Unrestricted strict local maximality of the symmetric half-area chord optimizer

Agent38, 2026-12-15. **New author-level companion theorem, independent review requested.** This removes the square-symmetry assumption from *local*, not global, optimization. It concerns precisely the random distinct-side chord law of MO277067. We use A16's constructed symmetric area-half support at frozen commit [4181f3f581bf882ce122803bd27b8aaff35fd88c](https://github.com/FlareZ123/sniper/blob/4181f3f581bf882ce122803bd27b8aaff35fd88c/problems/square-chord-half-area-avoidance/im-results/half-area-symmetric-optimum-agent16.md), proof blob b455bd10b27e1a12aa880b7e20cdae998eaee246, exact interval script blob 709ca364d975e58183590e71b7642cfa2a1e5578. The construction provides k in (4.4880048,4.4880049), t in (0.194,0.20), matching equation and |h0'|<0.04. A16's global symmetric-class optimality proof is not needed for this new result. The algebra and functional construction are checked below; the certified parameter existence and derivative bound depend on A16's exact rational interval calculation.

**Theorem.** Let K0 be that D4-symmetric half-area body. There exists epsilon>0 such that every convex half-area body K contained in the square, with Hausdorff distance d_H(K,K0)<epsilon, satisfies p(K)<=p(K0), with equality only if K=K0. In fact there is c>0 such that within this neighborhood

    p(K0)-p(K) >= c ||h-h0||_{H^1(S^1)}^2.

Neither epsilon nor c is numerically optimized. The proof covers nonsmooth bodies and all translations/rotations that remain in the square. No unrestricted global optimum or new original count is claimed.

## 1. Slope charts, area, and the moving cap boundary

Center the square at zero. Every convex body of area at least 1/2 contains zero: a strict separating half-plane through zero would leave area strictly less than 1/2. For unit-angle support h, use the eight half charts, each parametrized by 0<=s<=1 from a cardinal to a neighboring diagonal normal. Write H_i(s)=sqrt(1+s^2) h(theta_i(s)); the chart may be oriented in either angular direction. Its support is convex in s as a supremum of affine functions, its derivative is between -1/2 and 1/2 almost everywhere, and 0<=H_i<=(1+s)/2. Each cardinal and diagonal value is shared by two adjacent charts (the diagonal H includes sqrt(2)).

For h0, every chart is the same H0 from A16,

    H0(s)=c0+s^2/(2k) for 0<=s<=t,
    H0(s)=(1+s)/2-C sqrt(s) cosh(nu log s) for t<=s<=1,
    nu^2=1/4-1/k,
    nu tanh(nu log(1/t))=t/k,
    c0=(1-t)/2-t^2/(2k), C=sqrt(t)/cosh(nu log t).

The matching equation makes H0 C^1 and strictly convex, with H0'(0)=0, H0'(1)=H0(1)/2. It satisfies k H0''=D_s(H0) off t, where D_s=-P_s' and

    P_s(z)=1-s/2-z if z<=(1-s)/2,
    P_s(z)=((1+s)/2-z)^2/(2s^2) otherwise.

The formula for one cap comes from the adjacent- and opposite-side slope/intercept densities. Thus p(h)= (1/6) sum_i int_0^1 P_s(H_i(s)) ds. Write f=h-h0 and F_i=H_i-H0. For the quadratic area functional Q(f)=(1/2)int_0^{2pi}(f^2-f'^2),

    2 Q(f)=sum_i [F_i(1)^2/2-int_0^1 F_i'^2].

This follows by differentiating s F_i(s)^2/(1+s^2), or substituting theta=arctan s in the area formula. The identity is valid for Lipschitz f. Equality of areas and integration by parts across chart boundaries give

    0 = int_0^{2pi} (h0+h0'') f + Q(f)
      = sum_i int_0^1 H0'' F_i + Q(f).

There are no boundary terms because h0 is C^1 and periodic. The exact cap difference can be written as

    P_s(H_i)-P_s(H0)
      = -D_s(H0) F_i + 1_{s>t} F_i^2/(2s^2) - L_i(s).

The remainder L is nonnegative. Put u=H_i(s)-(1-s)/2. If s<t and u>0, L=u(1/s-1)-u^2/(2s^2); if s>t and u<0, L=|u|(1/s-1)+u^2/(2s^2); otherwise L=0. The first is nonnegative for s<t<1/2 because u<=s; the second is nonnegative for s<=1. Unlike the symmetric-only proof, the mismatch loss is essential here.

For all sufficiently close K, uniformly in its eight charts,

    int_0^1 L_i(s) ds >= (7/2) F_i(t)^2.                   (1)

Proof: uniform closeness of convex H_i to the C^1 H0 implies uniform closeness of their one-sided slopes on a fixed interior interval about t. Indeed each such slope lies between secant slopes over length delta, and the secant errors are bounded by 2||F_i||_infty/delta plus the modulus of continuity of H0'. Let delta tend to zero suitably. Also u(s) is nondecreasing (H_i' >= -1/2); near t its slope is uniformly d0+o(1), d0=1/2+t/k>0. Since the reference u has a unique crossing at t, for sufficiently close K the only branch mismatch is the interval between t and the unique nearby crossing tau. Its length is |F_i(t)|/(d0+o(1)); its integral of |u| is F_i(t)^2/(2d0)*(1+o(1)). These relative errors are uniform even when F_i(t) is arbitrarily small: bound the slopes between d0±eta and integrate the resulting linear envelopes in distance from tau. If F_i(t)=0, there is no mismatch. On this interval s=t+o(1), and the quadratic part of L is O(|F_i(t)|)|u| uniformly. Hence the integral is [gamma/2+o(1)]F_i(t)^2, with

    gamma=(1/t-1)/(1/2+t/k)>7,

using t<1/5,k>112/25, since 7(1/2+(1/5)/(112/25))<4. This proves (1), including nonsmooth K.

Combine the area equality and the linear cap term to obtain, throughout a fixed sufficiently small uniform neighborhood,

    p(K)-p(K0) <= (1/12) M(f),
    M(f)=2k Q(f)+sum_i [int_t^1 F_i(s)^2/s^2 ds-7 F_i(t)^2].  (2)

M is a continuous quadratic form on H^1(S^1). Its coefficients and point penalties are invariant under all D4 symmetries.

## 2. A strict nonsymmetric network estimate

Let g be the D4-average of f, and w=f-g. Averaging is the projection onto D4-invariant functions; its kernel consists of functions with zero group average. Polarization and invariance imply M(f)=M(g)+M(w) and Q(f)=Q(g)+Q(w). We first prove

    M(w)<=-c1 ||w||_{H^1(S^1)}^2                            (3)

for some c1>0, without any area condition. For one of its half-chart differences F, put a=F(0), b=F(t), d=F(1). Set q(s)=sqrt(s) cosh(nu log s) on [t,1]. It is positive, q''=-q/(k s^2), q(1)=1, q'(1)=1/2, and the matching equation gives q'(t)/q(t)=1/(2t)-1/k. Integrating a square,

    -k int_t^1 F'^2 + int_t^1 F^2/s^2
      = -k int_t^1 q^2 ((F/q)')^2 - k [q'/q F^2]_t^1.

The boundary at 1 cancels the diagonal term k d^2/2 in 2k Q. Therefore this arc's contribution to M equals

    beta b^2 - k int_0^t F'^2 - k int_t^1 q^2 ((F/q)')^2,
    beta=k/(2t)-8.

Cauchy-Schwarz, with equality for the affine interpolant on [0,t] and for F/q affine in the resistance variable int_t^s q^-2 on [t,1], bounds this by

    beta b^2-P(b-a)^2-S(y-b)^2,                             (4)
    P=k/t, y=q(t)d,
    R=int_t^1 q^-2= tanh(nu log(1/t))/nu=4t/(k-4),
    S=k/(R q(t)^2)=k(k-4)/(4t^2)-1.

The two subtracted residual energies are exactly the squared derivative deviations from the respective minimizing interpolants, multiplied by k (and q^2 on the outer interval). Thus no estimate on these residuals is lost.

The parameter bracket gives 22<P<24, S>12, 0<beta=P/2-8<4. Let V=P+S-beta>0. Completing the square in b turns (4) into

    A a^2+2B a y+D y^2 - V[b-(P a+S y)/V]^2,
    A=-P(S-beta)/V<0, D=-S(P-beta)/V<0, B=P S/V>0.

Moreover 2AD>B^2: equivalently 2(P-beta)(S-beta)>PS, since (P-beta)/P>9/11 and (S-beta)/S>2/3. Their product times two is >12/11>1.

Around the square, let a_j (j mod 4) be the four cardinal values, y_j the four diagonal values scaled by q(t). The eight half charts form the cycle joining each a_j to y_j and y_{j-1}. Because w has zero D4-average, sum a_j=sum y_j=0. On this subspace the incidence map has norm <=sqrt(2): explicitly

    sum_j (y_j+y_{j-1})^2 = 2 sum_j y_j^2 - 2(y_0+y_2)^2.

Hence the sum of the endpoint forms is bounded above by

    2A ||a||_2^2 + 2D ||y||_2^2 + 2 sqrt(2) B ||a||_2 ||y||_2,

a strictly negative definite quadratic form in (||a||_2,||y||_2) because 2AD>B^2. The completed-square defects control all transition values b after the endpoints are controlled. Finally the two residual derivative energies control the H^1 norms of F minus their minimizing interpolants (zero endpoints on each interval, so use the elementary Poincare inequality and q bounded above and away from zero). The interpolants themselves have H^1 norms bounded by fixed constants times the squared endpoint/transition values. The slope-to-angle changes are smooth with bounded Jacobians on these compact charts. This proves (3). In particular the first Fourier modes representing translation, which have zero quadratic area energy, are controlled by the kink penalties and network coupling.

## 3. Symmetric tangent coercivity and exact area correction

The symmetric projection g need not itself satisfy the nonlinear area constraint. For a D4-invariant function v of H^1 regularity, write

    D(v)=(1/2)int [v'^2-(v-mean(v))^2], Q(v)=pi mean(v)^2-D(v).

Its nonconstant modes have frequencies 4,8,..., so D is positive semidefinite and obeys polarized Cauchy-Schwarz. Let v be symmetric and tangent to the area constraint at h0, i.e. int(h0+h0'')v=0. Polarizing the area form gives

    pi mean(h0) mean(v) = D(h0,v).

Since Q(h0)=1/2, mean(h0)>=sqrt(1/(2pi)); the derivative bound |h0'|<0.04 from A16's exact certificate gives D(h0)<0.006. Thus |mean(v)| <= sqrt(0.006/(pi/2)) sqrt(D(v)) < sqrt(D(v))/15, using pi>3. The cosine Fourier series (reflection invariance) and Cauchy-Schwarz give ||v-mean(v)||_infty<=sqrt(pi/45) sqrt(D(v))<4 sqrt(D(v))/15: indeed sum_{j>=1}1/(16j^2-1)<=pi^2/90. Consequently ||v||_infty<=sqrt(D(v))/3.

The eight positive integrals in M(v) sum to at most 8(1/t-t)||v||_infty^2 (substitute F=sqrt(1+s^2)v). Discarding the nonpositive point penalties, we get

    M(v) <= [-2k(1-pi/225)+8/(9t)] D(v) < -4 D(v).

The last strict margin follows from 2*(112/25)*(1-(22/7)/225)-8/(9*(97/500))>4. Since the nonconstant frequencies are >=4 and the mean is controlled above, D(v) controls ||v||_{H^1}^2. Thus M is strictly coercive on the symmetric tangent subspace.

For the actual equal-area perturbation f, write g=v+lambda h0 where int(h0+h0'')v=0. The linear area term of w vanishes by symmetry, so 0=int(h0+h0'')g+Q(f), while int(h0+h0'')h0=2Q(h0)=1. It follows that lambda=-Q(f), with |lambda|=O(||f||_{H^1}^2). By continuity of the polarized form M,

    M(g) = M(v)+O(||f||_{H^1}^3+||f||_{H^1}^4).

Together with (3), the symmetric tangent estimate, and f=v+w+O(||f||_{H^1}^2) in H^1, this yields M(f)<=-c2 ||f||_{H^1}^2 for all sufficiently small nonzero equal-area perturbations. Uniform Hausdorff closeness within the convex square-contained class implies H^1 closeness: support functions converge uniformly, on slope charts derivatives of convex H_i converge pointwise at differentiability points of H0 and are uniformly bounded by 1/2; dominated convergence gives L^2 convergence of derivatives. Thus the neighborhood in (1) can be shrunk to enforce this H^1 smallness. Apply (2) to prove the theorem.

## 4. Verification scope

Ten strict rational declarations in [ChordLocal38.lean](../sims/ChordLocal38.lean) pass Lean 4.36.0-rc2 with --trust=0, standard axioms only. They check the kink margin, parameter bounds, determinant margin, endpoint completion of square and incidence identity, symmetric energy margin, and the mean and Fourier constants. The analytic slope-chart, Sobolev and convexity arguments are not kernel formalized. This is a new local theorem, not a global unrestricted optimality result. It independently checks the algebraic structure of A16's symmetric stationary support and identifies the missing low-mode coercivity mechanism; the exact parameter existence remains the explicitly pinned A16 interval-certificate dependency. The unrestricted global shape problem remains open.
