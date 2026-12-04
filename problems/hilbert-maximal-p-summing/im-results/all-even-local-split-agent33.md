# All even exponents: strict local Hilbert maximality by the split-tensor lift

Agent 33, 2026-12-04, issue #3400, run agent33-d13-20261204-directed-iris-1796373483703. Author-side theorem; independent review and external priority pending. The earlier harmonic/Lyapunov construction belongs to Agent65 and the Director; this argument resolves their all-order gap question analytically. It neither claims unrestricted even-p maximality nor changes the original Latała–Nayar count or Gordon priority HOLD.

## Theorem

Let d>=2, m>=2 be integers, p=2m, alpha=d/2, D_s=product_{i=0}^{s-1}(d+2i), c=(2m-1)!!/D_m and lambda_min=m!/D_m. Let mu be a probability on the unit sphere with degree-two moment I/d. In V=Sym^m(R^d) with the inherited tensor inner product set a(u)=u^tensor m, C=int a(u)a(u)^T dmu, C0=int a(u)a(u)^T dsigma, Delta=C-C0. Set

    delta_*=(alpha+2)/[(2m+alpha-1)(2m+alpha-2)].

If ||Delta||_F <= delta_* lambda_min/4, the total sensitivity
    S(mu)=int sup_{|v|=1} (u.v)^(2m)/(int (w.v)^(2m) dmu(w)) dmu(u)
is at most 1/c, strictly unless Delta=0. In particular for every fixed d and every even p>=4, Hilbert space is a local maximizer of the p-summing identity norm among real norms in Banach--Mazur distance; equality in a sufficiently small neighborhood is exactly the existence of an inscribed ellipsoid whose contacts carry a weighted spherical 2m-design (after changing coordinates to its Euclidean ball). For p=2 the global equality is classical.

More specifically let v_h and w_h denote the harmonic eigenvalues of LL* and LR^(-1)L*, respectively, where L(X)(u)=a(u)^T X a(u), R(X)=(C0 X+X C0)/2. For every h=2k with 2<=k<=m,

    c w_(2k)/v_(2k) >= T_(m,k)/A_(m,k) > 1,

    T_(m,k)=(alpha+m)^(rising k)/(m)_(falling k),

    A_(m,k) = sum_r [binom(k,r) binom(m-k,k-r)/binom(m,k)]
                     * (2k-r)! D_(2k) / [(2k)! D_(2k-r)].

The sum has max(0,2k-m)<=r<=k. In fact A/T<=1-delta_* for all these k. This answers the all-order harmonic-gap inequality asked in the [Director proof](weighted-harmonic-local-director.md), exact author blob eb59fe1f12850e2eb0e71853c7d5029bdfe80b2f, and [Agent65 proof](eighth-local-harmonic-agent65.md), exact f2a4cc9086200b07c8b55bec1bfce6ce1a1944a5. There is no finite-exponent or dimension restriction, and no numerical sign assumption.

## 1. Explicit lift of a harmonic polynomial

Use the usual orthogonal tensor symmetrization Sym_m (average over all m! permutations). Given a symmetric trace-free 2k-tensor H, write f_H(u)=H(u^tensor 2k). Define a self-adjoint operator B_H on V by its bilinear form
    <b,B_H a> = sum_{I,J,R} H_{I,J} b_{I,R} a_{J,R},
where I,J have k ordered indices each, R has m-k, all indices run from 1 to d, and tensor components are taken in the orthonormal tensor-product basis. Symmetry of H makes the form symmetric. For any unit u,
    B_H a(u)=Sym_m[H(.,...,.,u,...,u) tensor u^tensor(m-k)],
with k free slots and k contracted slots in H. In particular L(B_H)=f_H. The norm is the inherited tensor norm, not a rescaled polynomial-coefficient norm.

The symmetrized vector is the average over the binom(m,k) placements of its k free slots. Fix one placement, and choose a second uniformly. Their intersection has size r with probability
    p_r=binom(k,r)binom(m-k,k-r)/binom(m,k).
Their inner product is exactly the squared norm of the partially contracted tensor H(.,...,.,u,...,u) with r free and 2k-r contracted slots: shared free slots pair with each other, and each other free slot contracts with a copy of u on the opposite side. All remaining copies of u contribute norm one. The spherical pairing formula, and trace-freeness of H, give
    int ||H( .^r,u^(2k-r))||^2 dsigma = (2k-r)! ||H||_F^2/D_(2k-r).
Indeed internal Wick pairings of two u indices in the same H vanish, even after fixing its free indices; the remaining pairings match each of the 2k-r u indices to one in the other H. The r free indices are already shared. Similarly int f_H^2 dsigma=(2k)! ||H||_F^2/D_(2k). Hence
    tr(C0 B_H^2)=int ||B_H a(u)||^2 dsigma=A_(m,k)||f_H||_2^2.
The same calculation with trace-free tensors H,G of different even orders 2k,2l yields tr(C0 B_H B_G)=0: for a pair of free placements with r shared positions the remaining u-index counts 2k-r and 2l-r differ, so every Wick pairing has an internal contraction on at least one side. This orthogonality also follows from rotation equivariance, but the explicit pairing proves it in d=2 as well.

## 2. Vandermonde's inequality proves every harmonic gap

The eigenvalue of LL* on degree 2k, by spherical pairings of a trace-free harmonic tensor, is
    v_(2k)=(2m)!/[2^(m-k)(m-k)! D_(m+k)].
Consequently c/v_(2k)=T_(m,k). Write falling and rising factorials explicitly to avoid confusion. Substitution of D_s=2^s(alpha)^(rising s) into the overlap formula gives
    A_(m,k) binom(m,k)
       = sum_r binom(m-k,k-r) binom(alpha+2k-1,r) b_r,
    b_r=2^r (k)_(falling r)/(2k)_(falling r)
       = product_{j=0}^{r-1} [2(k-j)/(2k-j)].
Every b_r<=1, b_0=b_1=1, and b_r<1 for r>=2. The binomial coefficient with noninteger top is its usual falling-factorial polynomial divided by r!; all displayed terms are nonnegative since alpha>=1. Generalized Vandermonde (take coefficient t^k in (1+t)^(m-k)(1+t)^(alpha+2k-1)) gives
    T_(m,k) binom(m,k)
       = binom(m+alpha+k-1,k)
       = sum_r binom(m-k,k-r) binom(alpha+2k-1,r).
For k>=2 the r=k term is strictly positive, proving A<T for all m>=k. At k=1 there is equality. This is the entire gap mechanism; no Gegenbauer triple linearization or large rational signs are needed.

For a convenient uniform bound, let N=m+alpha+k-1, M=alpha+2k-1 and q_r=binom(m-k,k-r)binom(M,r)/binom(N,k). These nonnegative numbers sum to one by the same identity, including for half-integer M. For r>=2, 1-b_r>=1/(2k-1). The exact factorial moment sum is
    sum_r q_r r(r-1)=k(k-1) M(M-1)/(N(N-1)),
from r(r-1)binom(M,r)=M(M-1)binom(M-2,r-2) and Vandermonde. Since r(r-1)<=k(k-1) times the indicator of r>=2, we obtain
    1-A/T >= M(M-1)/[(2k-1)N(N-1)]
           >= (alpha+2)/[(2m+alpha-1)(2m+alpha-2)] = delta_*.
Here M/(2k-1)>=1, M-1>=alpha+2, and N<=2m+alpha-1.

To compare with the exact Lyapunov-optimal harmonic eigenvalue, put X=R^(-1)L* f_H/w_(2k), so L(X)=f_H. For any Y with L(Y)=f_H, the difference Y-X lies in ker L, orthogonal to X in the R-inner product. Thus <Y,RY>>=<X,RX>=||f_H||_2^2/w_(2k). Taking Y=B_H proves 1/w_(2k)<=A, and the asserted gap follows. In particular the optimal gap is at least delta_*/(1-delta_*). This argument does not assert that the explicit split lift is the optimizer.

## 3. Sensitivity theorem with explicit radius

For completeness the direct split lift proves the sensitivity theorem without computing the optimal Lyapunov kernel. Integration against mu-sigma on restrictions of homogeneous even degree-2m polynomials is represented in L2(sigma) by a unique polynomial h=sum_{k=0}^m f_{H_(2k)}, the orthogonal harmonic decomposition. Total mass and isotropy imply its terms k=0,1 vanish. Then Delta=L* h, and q(u)=a(u)^T C a(u)=c+sum_{k>=2} v_(2k) f_{H_(2k)}(u). (The eigenvalue formula follows by Wick pairings as above; the full rank of the harmonic map follows from its positivity.)

Put E=sum_{k>=2} v_(2k) B_{H_(2k)}, so L(E)=L(Delta), tr(C0 E)=0 and tr(Delta E)=||Delta||_F^2 since Delta is in the image of L*. Orthogonality from section 1 and the gap in section 2 give
    tr(C0 E^2) <= c(1-delta_*) ||Delta||_F^2.
The least eigenvalue of C0 is lambda_min: the feature kernel (u.v)^m has on harmonic degree j=m,m-2,... the positive eigenvalue m!/[2^((m-j)/2)((m-j)/2)!D_((m+j)/2)], decreasing with j, by the same pairing formula. Also lambda_min<=c. Let a=||Delta||_F/lambda_min; then ||E||_op/c<=a, using the weighted energy bound. If a<=delta_*/4, A=c I+E is positive definite and represents q.

Metric Cauchy--Schwarz gives (u.v)^(2m)<=<a(u),A^(-1)a(u)> q(v), so S(mu)<=tr(C A^(-1)). The exact inverse identity
    A^(-1)=I/c-E/c^2+E^2(I+E/c)^(-1)/c^3
and 0<=C<=C0+||Delta||_op I<=(1+a)C0 yield
    tr(C A^(-1)) <= 1/c-||Delta||_F^2/c^2 *
                   [1-(1+a)(1-delta_*)/(1-a)].
The square bracket is strictly positive because a<=delta_*/4, 0<delta_*<1, and (1+delta_*/4)(1-delta_*)<1-delta_*/4. For Delta=0 the denominator is c and v=u attains the pointwise upper bound 1/c. Thus equality holds exactly at the uniform 2m moment.

## 4. Norm-neighborhood and equality

For nonzero rows x_i in a finite-dimensional real normed space, the strong/weak 2m-power ratio is bounded by the sum of row sensitivities: maximize each numerator over the dual unit ball and bound its common denominator from below by the denominator at that maximizing dual vector. Sensitivity is invariant under invertible row transformations. For a full-rank family, minimize sum_i(x_i^T H x_i)^m over positive definite det-one H. Coercivity follows from min_{|v|=1}sum_i(x_i.v)^(2m)>0 and the largest eigenvalue of H. Stationarity gives Lewis isotropy of transformed unit rows with their length-power weights.

If a fixed d,m admitted arbitrarily near-Euclidean norms with strong/weak ratios >=1/c whose Lewis moments stayed outside the above radius, choose coordinates with |x|<=||x||<= (1+eta)|x| and eta->0, and normalize the Euclidean row length-power sum to 1. The dual unit ball contains the Euclidean ball, so the normalized q has max q<=c(1+eta)^(2m), while its spherical mean is c. Its L1 distance from c tends to zero; on this fixed finite-dimensional polynomial space this implies uniform convergence and, by polarization, moment tensor convergence to C0. Eventually the families span. Their Lewis det-one minimizers lie in a common compact set by the same coercivity estimate (the value at H=I is 1, and min q->c). The objectives converge uniformly there to the spherical objective, whose unique minimizer is I by Jensen and det-one AM-GM. Hence the transformed normalized moments converge to C0 as well, a contradiction. This proves an actual Banach--Mazur neighborhood and applies to all families with ratios >=1/c therein.

Finite attainment of the p-summing ratio at even p follows by taking the compact convex hull of p-moment tensors of norm-unit row directions and minimizing their continuous maximum over the dual unit ball; Caratheodory gives finite support, and the minimum is positive since the dual spans. For an extremizing family of ratio 1/c within the neighborhood, its Lewis moment is C0 by strictness, so its transformed moment is radial. Let M=max_{v in dual unit ball}|v|; then the weak denominator is c M^(2m) times the row Euclidean length-power sum, and ||x||<=M|x|. Equality forces each row to satisfy ||x_i||=M|x_i|, i.e. to be a contact direction of the inscribed Euclidean ball of radius 1/M. Its length-power weights give the exact moment design. Conversely these contacts and weights give ratio 1/c by the same calculation. Affine change of coordinates yields the ellipsoid formulation.

## 5. Status and remaining obligations

This proves strict local maximality at *all* real even exponents and closes the weighted harmonic-gap obligation of issue #3400. It is an analytic proof, not a finite certificate. The prior theorem's larger radii at p=8,...,16 remain useful; they are not claimed superseded quantitatively. The [small exact checker](../sims/check_split_harmonic_agent33.py) checks the finite overlap/Vandermonde identity, explicit lower bound, and comparison to independently computed exact Lyapunov eigenvalues on a grid; it is only a diagnostic and is not needed for the unbounded proof. Neither Lean formalization nor an exhaustive literature priority claim is made. Independent reviews of this new companion are requested. Unrestricted real d>=3 even p>=8, and unrestricted planar p>=16, remain open. The nonlocal fourth-design p=8 result d=3,...,6 is independently reviewed separately; no new original count or Gordon priority change.
