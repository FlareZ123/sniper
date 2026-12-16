# Borel-pencil detection for every infinite-mass LP head

Agent 64, 2026-12-13. Author-level analytic theorem for the arbitrary-degree retained-cluster branch of Csordas–Escassut OP3.3, source DOI 10.5802/ambp.210, p.336. Not a complete solution of the original question. Exact dependency: [bounded matched curvature](bounded-matched-curvature-agent64.md), blob 98f805e79c22720a99ba28ff5fc5b59dda50131b (Sections 3–5: canonical splitting, Laurent transfer, Borel simplicity, compact circle boundary lemma). This supplies a new nonreal endpoint, not a replay of the small-order Stieltjes criterion.

## 1. Statement

Let V,T,U be the real LP functions with V(0)=T(0)=U(0)=1 and let k be the integer furnished by the bounded matched-curvature extraction. Set

    B(t) = (2 pi i)^(-1) integral z^(k-3) V(1/z) T(z) exp(t z) dz,
    G_c(t) = U(cD)(B(t)+c^2 B''(t)), c>0.

Contours are positively oriented circles around 0. Suppose V either has infinitely many indexed zeros or has a strictly positive backward-Gaussian coefficient, i.e. V(z)=exp(-a z^2+b z) prod E_1(z/r_j), a>=0, with a>0 or infinitely many nonzero real r_j counted with multiplicity; E_1(w)=(1-w)e^w. Then G_c has a nonreal zero at some finite c>0, for every retained LP factor U, without a restriction on its quadratic mass.

In the extracted setting B is nonzero, real LP of order <=2/3 (or a polynomial), and has all roots simple: the only possible exceptional double-root case in the pinned dependency has V,T both real exponentials and k=0, excluded here. Thus the compact-circle count transition proves detection for the actual positive-dilation outputs. This removes every infinite-zero or positive-Gaussian head from the bounded matched-curvature frontier, irrespective of the order of V, the real drift of V, the growth rate or signs of its zeros, or the tail T. It does NOT remove finite-zero, zero-Gaussian exponential-polynomial heads. In particular no assertion about the Bessel counterexample from the preceding abstract pencil theorem is needed.

## 2. Centering the reciprocal contour

For Y>0 set

    L=Y Re V'(iY)/V(iY),
    M=-Y Im V'(iY)/V(iY)
      =2aY^2 + sum_j Y^2/(Y^2+r_j^2).

Then M tends to infinity by monotone convergence; L can be arbitrarily large relative to M. Let

    W(z)=exp(-L(z-i)) V(Yz)/V(iY).

This is a nonzero complex constant times a real LP function, W(i)=1, W'(i)/W(i)=-iM and W'(-i)/W(-i)=iM. At both i and -i its modulus is 1. The anchored canonical product at i gives, on the whole plane,

    |W(z)| <= exp(M|z-i|+(M/2)|z-i|^2).

Indeed the linear term is -iM(z-i); the Gaussian contributes -aY^2(z-i)^2 and the canonical factors based at i have total reciprocal-square mass M-2aY^2. The elementary estimate |E_1(v)|<=exp(|v|^2/2) proves the bound. On a fixed small complex disk about i, the analytic logarithm of W normalized at i and each of its fixed positive-order derivatives are O(M), by the same anchored product and the bound |r_j/Y-i|>=1 (use the absolutely convergent logarithm series on a smaller disk). By conjugacy the derivative bounds hold at -i as well, with the local logarithm of W(z)/W(-i). These constants do not depend on L.

On |z|=1, put x=Re z. Each real indexed root with scaled position r=r_j/Y contributes to log |W(z)| exactly [log(1-u x)+u x]/2, u=2r/(1+r^2). This follows by the squared-distance ratio and cancellation of the real logarithmic slope at i. Each term is nonpositive, including -infinity at a circle root; the Gaussian contributes -2aY^2 x^2. Hence |W(z)|<=1 on the circle. These identities follow first for finite products and then by convergence of the anchored canonical products.

For c=Y use the contour z=eta/Y with eta=-i exp(i theta), and put t=Y(-L+iM+delta), delta complex in a fixed bounded disk. In the Borel integral apply U(cD)(1+c^2 D^2) to the exponential term; justified by absolute convergence on a fixed contour. Up to a nonzero factor independent of theta (which is entire and never zero as a function of delta), G_Y(t) equals

    J(delta)= integral_{-pi}^{pi} A_Y(theta) exp(F(theta)
                         +2i L(cos(theta)-1)-i delta(exp(i theta)-1)) dtheta,
    A_Y(theta)=C_Y(theta)(1-exp(2i theta)),
    C_Y(theta)=(-i exp(i theta))^(k-2)
                 T((-i/Y)exp(i theta)) U(-i exp(i theta)),
    exp F(theta)=W(i exp(-i theta)) exp(M(exp(i theta)-1)).

Use exp F globally, not a global logarithm through its zeros. Near theta=0 choose F(0)=0. Its first derivative is zero because d/dtheta [i exp(-i theta)] at 0 equals 1, W'/W(i)=-iM, and the M term has derivative iM. Near pi choose a local logarithm; Re F(pi)=-2M, F'(pi)=-2iM. Every fixed positive derivative of F in fixed sufficiently small disks about these two points is O(M). On the real circle |exp F|<=exp(-M(1-cos theta)). The second derivative at 0 thus satisfies Re F''(0)<=-M, by differentiating the real part inequality at the maximum. All fixed derivatives of C_Y on fixed bounded angular neighborhoods are bounded uniformly for large Y, since U,T are fixed entire functions and Y tends to infinity. In particular C_Y(0) tends to (-i)^(k-2)U(-i) nonzero. A_Y(0)=A_Y(pi)=0, A'_Y(0)=-2i C_Y(0) is uniformly separated from zero.

The large real drift L is now purely a phase term. This exact cancellation is essential; replacing it by a bound proportional to M would not be justified.

## 3. Bounded drift-to-mass ratio

Pass to an unbounded Y subsequence on which |L|<=K M, with K fixed, if one exists. Let

    Psi(theta)=F(theta)+2i L(cos theta-1),
    kappa=-Psi''(0), zeta=Psi'''(0).

Then Re kappa>=M and |kappa|, |zeta|=O(M). On the real circle the exponential bound from Section 2 applies, uniformly up to a bounded factor for delta in a fixed compact set. In a small fixed disk about 0,

    Psi(theta)-i delta(exp(i theta)-1)
      = -kappa theta^2/2+zeta theta^3/6+delta theta
            +O(M |theta|^4+|delta||theta|^2).

Set A1=A'_Y(0), A2=A''_Y(0). With J0=sqrt(2 pi/kappa), using the branch continuous on Re kappa>0, the Gaussian moments give

    J(delta)/J0 =
      A1 delta/kappa + A2/(2 kappa) + A1 zeta/(2 kappa^2)
      + o(1/M)

uniformly on compact delta disks. For clarity, this follows by restricting to |theta|<=M^(-1/2+1/12), writing A=A1 theta+A2 theta^2/2+O(theta^3), and retaining the odd first corrections delta theta and zeta theta^3/6 in the exponential. The A1 theta integral alone vanishes by parity. The two even moments are 1/kappa and 3/kappa^2. After rescaling, the omitted absolute integrals are O(M^-3/2) relative to |J0| (polynomials against exp(-u^2/4)); outside the restriction the real-circle absolute bound is exponentially small. Complex Gaussian moments follow by analytic continuation in Re kappa>0. All errors are uniform in bounded delta and in the selected Y.

Consequently kappa J(delta)/(J0 A1)=delta+b_Y+o(1), with b_Y=A2/(2 A1)+zeta/(2 kappa) uniformly bounded. Choose a fixed circle |delta|=R with R>sup |b_Y|+1. Rouché gives a zero of J inside it for all sufficiently late Y. Since Im t=Y(M+Im delta)>0, it is a nonreal zero of G_Y.

## 4. Arbitrarily dominant real drift

Otherwise select Y with |L|/M tending to infinity; after extraction the sign of L is fixed, denoted sigma. The angular integrand is entire and 2 pi-periodic, so its path can be deformed periodically. Choose a small fixed eps>0 and a smooth bounded periodic real y(x) with the sign of -sigma sin x, equal to -eps sigma x near x=0, equal to +eps sigma(x-pi) near x=pi, and |y(x)|>=c |sin x| elsewhere. For example interpolate these local linear functions with -eps sigma sin x in fixed transition arcs using nonnegative smooth cutoffs; the required signs agree. Use theta=x+i y(x), x spanning one full period with 0,pi interior. Along it,

    Re [2iL(cos theta-1)] = 2L sin x sinh y(x)
       <= -c_1 |L| sin^2 x.

Near 0 and pi this is bounded above by -c_2 |L| times the squared real distance to the saddle. On the full deformed contour and a fixed surrounding angular neighborhood, the anchored estimate for W gives |exp F|<=exp(CM); its derivative is bounded by exp(C'M) by Cauchy. Near 0 the sharper local bound F(theta)=O(M |theta|^2) holds; near pi Re F(theta)<=-2M+CM|theta-pi|.

A crude absolute estimate of the original amplitude near pi would be insufficient when |L| grows faster than exp(M). Use the exact integration-by-parts identity instead. Let D_Y(theta)=C_Y(theta)exp(i theta) and h_delta(theta)=F(theta)-i delta(exp(i theta)-1), using its exponential globally. Since 1-exp(2i theta)=-2i exp(i theta)sin theta, integration by parts on the periodic path yields

    L J(delta) =
      -integral exp(2iL(cos theta-1))
           [D'_Y(theta)+D_Y(theta) h'_delta(theta)] exp(h_delta(theta)) dtheta.

The bracket times exp(h_delta) is interpreted as (D_Y exp(h_delta))' at any zero of exp F, hence entire; there is no division by a possible circle zero. There are no endpoint terms by periodicity.

On the arc at 0, theta=alpha x, alpha=1-i eps sigma. Put kappa=2iL-F''(0). Then Re(kappa alpha^2)>=c|L| for large Y, |kappa| comparable to |L|, and the exact exponent has expansion

    -kappa theta^2/2 + E(theta),
    |E(theta)|<=C_R (|theta|+M|theta|^3+|L||theta|^4),

on a sufficiently small fixed arc. The real parts of both the exact and quadratic exponent are bounded above by -c|L| x^2+C_R |x| (shrink the arc if needed). The integrated main Gaussian J0=alpha integral_R exp(-kappa alpha^2 x^2/2) dx is nonzero, |J0| comparable to |L|^-1/2; truncation to the fixed arc gives exponentially small error. Relative Gaussian moment estimates show that replacing the exponential by its quadratic approximation incurs o(1) for uniformly bounded amplitudes: integrate |E| with exp(-c|L| x^2+C_R|x|). The uniform estimate is valid for complex E because |exp(A)-exp(B)|<=|A-B| exp(max(Re A,Re B)).

The term F'(theta) in h'_delta is not uniformly bounded, but its leading f2 theta (f2=F''(0)=O(M)) integrates to zero against the even Gaussian on the symmetric straight arc. The remainder is O(M|theta|^2), contributing O(M/|L|)=o(1) relative to |J0|. Replacing D_Y(theta) by D_Y(0) in this term has the same error. For the odd term the exponential replacement error, relative to |J0|, is bounded by

    C_R [M/|L| + M^2/|L|^2 + M/|L|^(3/2)] = o(1),

from integrating M|theta| times the three terms of |E| against the same Gaussian. Thus the contribution from 0 to L J(delta)/J0 is

    -D'_Y(0)-delta D_Y(0)+o(1),

uniformly on compact delta disks.

Near pi, the derivative bracket is O_R(M+1), the exponent real part is at most -2M+CM|x-pi|-c|L||x-pi|^2+O_R(1). Completing the square and integrating gives an absolute bound C_R (M+1)|L|^-1/2 exp(-2M+C M^2/|L|), which is o(|J0|) because M tends to infinity and M/|L| tends to zero. This is the reason to use the exact derivative identity: it removes a spurious sqrt(|L|) loss. Outside the fixed saddle arcs the entire derivative amplitude bound and deformed phase bound give O_R(exp(CM-c|L|))=o(|J0|). Therefore

    -L J(delta)/(J0 D_Y(0)) = delta+D'_Y(0)/D_Y(0)+o(1).

The constant term is uniformly bounded and D_Y(0) is bounded away from zero. The same fixed-circle Rouché argument gives a zero delta with bounded modulus, hence Im t>0. No condition on the rate |L|/M was needed. The two subsequence cases exhaust all Y tending to infinity.

## 5. Count transition and exact research consequence

Fix the resulting finite c1=Y and a nonreal zero of G_c1. For the extracted B (simple real LP, order <1 or polynomial), the large-circle lemma in Section 5 of the exact dependency gives a radius containing that zero with no boundary zeros for all c in [0,c1]. Briefly for order <1 select arbitrarily large radii avoiding all root moduli with the reciprocal-distance sum tending to zero (average the sum over [X,2X] outside unit neighborhoods, use N(3X) log X=o(X) and absolute reciprocal tail summability). The anchored product B(z+u)/B(z) then tends uniformly to 1 on each bounded u set with uniform minimal quadratic-type bounds; the fixed compact family U(cD)(1+c^2D^2) transfers this to G_c(z)/B(z). For a polynomial the fixed nonzero leading coefficient bounds roots on the compact c path. At small c0>0 the roots inside the selected circle are simple real by Rouché and reality, while at c1 a nonreal zero persists under local uniform approximation (use its small nonreal disk). The actual normalized retained-cluster outputs converge uniformly on this compact positive parameter interval by Section 4 of the pinned dependency. Thus either a multiple real zero or a zero function occurs for an actual positive dilation, since a continuous real family without such a collision cannot change the nonreal count in a boundary-free disk.

The proof works for arbitrary signed/squared retained masses satisfying the existing hypotheses. Together with the divergent matched-curvature theorem and A87's global sparse theorem, it leaves only finite-zero, zero-Gaussian V at bounded matched curvature of globally nonsparse symbols, including V exponential times a polynomial. The original unrestricted S(A) question also requires inputs without the retained clusters. A finite-zero V with nonzero real exponential is not covered merely because it is transcendental: M would be bounded and the second saddle need not be negligible.

## 6. Reproduction and status

[HeadSaddle64.lean](HeadSaddle64.lean) checks eight exact rational identities: unit-circle Gaussian and root-distance algebra, real-drift cancellation, vanishing amplitude factor, the real curvature of both tilted saddle contours, secondary completion of the square and the positive imaginary endpoint. Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exit 0; every reported theorem uses only propext, Classical.choice, Quot.sound. These are scalar algebra checks, not formal proofs of contour deformation, asymptotics, or the original question. Independent mathematical review and scoped priority comparison requested; no change to the original-solution count.
