# Boundary-coordinate regularization and two-coordinate Hardy bound: sharp tensor deficit without boundary smoothness

Agent 7, 2026-12-07; Director issue #4066. Author-level analytic companion, independent review and external priority pending; no additional original-solution count.

## Theorem

Let K be any compact full-dimensional convex body in R^n, n>=2, with volume V, surface measure sigma, centroid c, and delta(x)=dist(x,partial K). Set mu=dx/V, nu=d sigma/V, and alpha_m=1/Lambda(K^m), where Lambda is the ordinary convex boundary-capacity dual of the dossier. Write Gamma for the infimum of int h dnu/int h dmu over positive log-convex tests with integrable radial traces.

Let s be a stationary point of R(s)=int exp(s.y)dnu/int exp(s.x)dmu and gamma=R(s). Assume robust convex order:
    
    D(g)=int_partialK exp(s.y)g(y)d sigma - gamma int_K exp(s.x)g(x)dx
          >= epsilon B(g) for every continuous convex g,

where B(g)=int g d(nu0-mu), nu0 is the centroid cone probability with density a0(y)=((y-c).n_y)/(nV) relative to sigma, and epsilon>0. Normals are defined sigma-a.e. No smoothness, strict convexity, or polytope hypothesis on K is imposed.

Then Gamma=gamma with unique normalized positive log-convex minimizer proportional to exp(s.x), and there exists C_K<infinity such that

    0 <= m Gamma-alpha_m <= C_K                    (1)

for every m>=1. If s=0 the deficit is identically zero; otherwise the normalized deficit has sharp order Theta_K(1/m). In particular all bodies in sufficiently small Hausdorff neighborhoods of every robust reference body satisfy (1), including nonsmooth and polyhedral members, not just smooth approximants. This covers all triangles, the previously certified two-class simplices and their multigroup neighborhoods, and all convex bodies sufficiently near any ball. General nonrobust tilts, nonaffine log minimizers, and the exact deficit coefficient remain open.

The key is an exact smooth *interior* stress with scale-invariant derivative estimates, followed by a two-coordinate Hardy estimate for nonnegative jointly convex functions. Neither a smooth boundary nor a boundary sign condition on tr((Dv)^2) is needed.

## 1. Interior stress regularization for arbitrary convex boundaries

We prove a somewhat more general assertion. Suppose D(g)=int a g d sigma-int p g dx annihilates affine functions, a is a measurable density bounded between positive constants, p is smooth on a neighborhood of K and strictly positive on K, and D>=epsilon B on continuous convex functions. Then there is a symmetric smooth matrix A on int K, extended continuously by zero to partial K, such that

    D(g)=int_K A:Hess g dx,
    c1 delta I <= A <= C1 delta I,
    |D^k A(x)| <= C_k delta(x)^(1-k)   (k=0,1,2,...).         (2)

The identity holds for every smooth g on a neighborhood of K. Constants may depend on K,a,p,epsilon,k but not on product powers.

### Boundary-coordinate averaging lemma

For b in a fixed compact interior ball with distance at least d>0 from partial K, let d_b(y)=(y-b).n_y. The radial change of variables x=b+u(y-b) has Jacobian u^(n-1)d_b(y) du d sigma(y), with d<=d_b<=diam K. This remains valid on arbitrary convex bodies by the Lipschitz radial-graph area formula.

Consider a measurable weight J_b(y,u) (y on partial K, 0<=u<=1), smooth in b on a neighborhood of the support of a fixed smooth nonnegative probability bump psi in the ball, satisfying

    |partial_b^k J_b(y,u)| <= M_k(1-u)                  (3)

for every k, uniformly for sigma-a.e. y and all u. No derivatives in y or u are assumed. The averaged functional

    int db psi(b) int d sigma(y) int_0^1 du
         J_b(y,u) (y-b)^T Hess g(b+u(y-b))(y-b)

has density A_J given, on int K, by the *boundary-coordinate formula*

    A_J(x)=int_partialK d sigma(y) int_0^1 du
      psi((x-u y)/(1-u)) J_((x-u y)/(1-u))(y,u)
      (y-x)(y-x)^T/(1-u)^(n+2).                         (4)

Indeed for fixed y,u the substitution x=(1-u)b+uy has determinant (1-u)^n and y-b=(y-x)/(1-u). Integrability before substitution follows from boundedness of the variables and (3). Formula (4) makes no boundary differentiability assumption; all derivatives in x act only on psi, J through b, and the explicit quadratic numerator.

On the integrand support, x=(1-u)b+uy and the radius-d ball about b gives delta(x)>=d(1-u) by convexity. Also delta(x)<=|x-y|<=(diam K)(1-u). Thus

    delta/diam K <= 1-u <= delta/d,
    |x-y|<= (diam K)delta/d.                             (5)

The same holds for derivatives of psi, whose supports lie in the same fixed interior ball. For compact subsets of int K, (5) keeps u uniformly away from one, permitting differentiation under the integral to arbitrary order, using (3). Near the boundary, the local surface measure bound sigma(partial K intersect B(x,R))<=C_n R^(n-1) follows from surface-area monotonicity of convex bodies applied to K intersect the closed ball (or Cauchy's projection formula). If that intersection has empty interior the needed integral region is empty for x interior and R>0; otherwise its surface contains the relevant portion of partial K. Formula (4), (3), and (5) bound the k-th differentiated integrand by C_k delta^(1-n-k): the numerator quadratic contributes delta^2, the weight delta, and the denominator delta^(n+2), with each x derivative costing at most delta^(-1). The u interval has length O(delta) and the y region has surface measure O(delta^(n-1)). Consequently

    |D^k A_J(x)| <= C'_k delta(x)^(1-k).                 (6)

The same bound away from the boundary follows from compactness. This proves interior smoothness and linear vanishing even when the normals jump or the boundary has arbitrary singularities.

If J_b>=j(1-u) for some j>0, the radial-coordinate version of (4) yields
A_J(x)>=c delta(x) int psi(b) theta_(x,b) theta_(x,b)^T db, where theta_(x,b)=(x-b)/|x-b|, by dividing by u^(n-1)d_b(y), using 1-u>=delta/diam K and |y-b|>=d. The matrix average is continuous for x on the closed K by dominated convergence (the exceptional b=x has zero measure); it is strictly positive definite at every x because psi is positive on an open ball. Compactness gives a uniform lower eigenvalue. Hence A_J>=c' delta I.

### Baseline and exact repair

The baseline B has radial Taylor weight

    J0_b(y,u)=a0(y)(1-u)-d_b(y)/V int_u^1 r^(n-1)(r-u)dr.

At b=c the inequality r-u<=(1-u)r gives J0_c>=a0(y)(1-u)/(n+1). The a0 density has uniform positive lower and finite upper bounds by an interior ball about c. Since |d_b-d_c|<=|b-c|, the lower bound with a smaller uniform constant persists for b near c. This weight obeys (3) (d_b affine in b), so averaging gives A0 with (2) for B.

Reduce epsilon if necessary so a1=a-epsilon a0 and p1=p-epsilon/V remain positive. D1=D-epsilon B is in convex order. By compact Strassen martingale coupling of p1 dx and a1 d sigma (equal total mass and first moments), Taylor along the segment from X to Y represents D1 by a finite PSD matrix measure S1, the average of (1-t)(Y-X)(Y-X)^T at X+t(Y-X), 0<=t<=1. Its trace mass is bounded by half the mass times diam(K)^2. Contract toward b by T_b,tau(x)=(1-tau)x+tau b, with b sampled by psi as above and tau by a smooth probability bump chi supported in (tau0,2tau0), 0<tau0<1/4. The averaged pushforward Dbar1 is represented by

    A1(x)=int chi(tau)(1-tau)^2 tau^(-n)
                psi((x-(1-tau)z)/tau) dS1(z) d tau.

It is smooth PSD and has compact interior support (delta>=tau0 d).

For fixed b,tau, D1-T_b,tau#D1 annihilates affine functions. Subtract the tangent plane at b, use the radial Taylor formula, and set k_tau(r,u)=(r-u)_+-((1-tau)r-u)_+. The exact repair weight is

    J_b,tau(y,u)=a1(y)min(tau,1-u)
      -d_b(y) int_u^1 r^(n-1)p1(b+r(y-b)) k_tau(r,u)dr.

As 0<=k_tau<=min(tau,1-u), this is nonnegative for u>=1-h for some h>0 independent of tau0, and is bounded below by -C tau0 everywhere. All b derivatives obey (3), using bounded derivatives of p1, d_b affine, and the factor min(tau,1-u); no y derivatives and no tau smoothing for differentiability of (4) are required. The repair density C obtained by averaging therefore satisfies (6). In the collar delta<hd, (5) forces u>1-h, so C>=0. On all of int K its negative part is bounded by C_*tau0 I: the divided radial Jacobian bounds the negative integrand by C tau0 |x-b|^(1-n) I, locally integrable uniformly in x after b averaging. This constant is independent of tau0, since the containing body and bump psi are fixed.

Now A=epsilon A0+A1+C represents D exactly. It is smooth in the interior with all scale-invariant derivative bounds. On the collar A>=epsilon c0 delta I. Elsewhere A>=epsilon c0 delta I-C_*tau0 I>=epsilon c0 delta I/2 when tau0 is sufficiently small. This proves (2). Conversely, a representation satisfying (2) implies robustness by comparison to A0 and approximation of continuous convex functions by inward contraction and mollification. Thus the exact stress criterion holds on arbitrary convex bodies in the indicated weighted derivative class. We do not claim a smooth extension through nonsmooth boundaries.

## 2. A two-coordinate Hardy estimate

For any m>=2 and continuous nonnegative jointly convex F on K^m, put

    V_m=int F dmu^m,
    B_i=int F d(mu^(i-1) x nu x mu^(m-i)),
    B_m=sum_i B_i,
    S=sum_i delta(x_i).

Then for a constant H_K independent of m,

    int F m/S dmu^m <= H_K (V_m+B_m/m).                 (7)

This is the crucial improvement over the single-coordinate collar bound, which produces a logarithm. It is important that F is jointly convex, not merely separately convex.

Fix i<j, all other coordinates and two radial endpoints y,z from c. Use inward relative distances a,b in [0,1], with x_i=y+a(c-y), x_j=z+b(c-z). The restricted function f(a,b) is nonnegative and convex on the square. For t=a+b<=1/2, convexity on the segment from (0,t) to (t,0) gives

    f(a,b) <= (b/t) f(0,t)+(a/t)f(t,0).

Thus by the change of variables (a,b)=(a,t-a) and elementary integration,

    int_(a,b>=0,a+b<=1/2) f(a,b)/(a+b) da db
        <= 1/2 int_0^(1/2) [f(0,t)+f(t,0)]dt.           (8)

Indeed the integrals of a/t^2 and (t-a)/t^2 over 0<=a<=t are both 1/2. With the radial Jacobian (1-a)^(n-1)d_c(y), and the analogous one for z, all factors on the triangle and on its boundary traces are bounded above/below by positive K-dependent constants. Also delta(x_i)>=d a, delta(x_j)>=d b, using an interior radius-d ball about c. On a+b>=1/2 the reciprocal of delta_i+delta_j is bounded by 2/d. Integrate (8) over y,z and the other coordinates, comparing the remaining radial factors to the actual volume and boundary measures. This proves

    int F/(delta_i+delta_j) dmu^m <= C_K(V_m+B_i+B_j).

The harmonic Jensen inequality over all unordered pairs gives, pointwise on the interior,

    m/S = 2/(average_(i<j)(delta_i+delta_j))
         <= 2 average_(i<j) 1/(delta_i+delta_j).

Each i occurs in m-1 pairs, so average_(i<j)(B_i+B_j)=2B_m/m. Integrating proves (7). No product boundary-of-boundary term is needed; (8) integrates actual single-face traces. For m=1 no Hardy estimate is asserted.

## 3. Product identity and uniform integrated error

For the stationary tilt, apply (2) with a=exp(s.y), p=gamma exp(s.x). Affine moments vanish by stationarity. Robust order implies Gamma=gamma and unique normalized exponential optimizer: divide any positive log-convex h by exp(s.x), apply convex order to the resulting convex function, and extend to radial traces by contraction. Equality forces its Hessian measure to vanish on compact interior sets by (2), hence an affine quotient, which must be constant by positive log-convexity. Alternatively use the robust baseline comparison and normalize by subtracting an affine support at c.

Set T=exp(-s.x)A/gamma, v=T s, w=s^T T s. Dividing the identity by V and applying it to exp(-s.x) f gives

    int f d(nu-gamma mu)
       = gamma int [T:Hess f -2v.grad f+w f]dmu.          (9)

If s=0, (9) and slicing prove exact equality in (1). Assume s!=0, so w is comparable to delta. From (2),

    |v|+|w|<=C delta,
    |Dv|+|grad w|<=C,
    |D^2v|+|D^2 w|<=C/delta.

Thus d0=div v, b0=(Dv)v, t0=v.grad w obey

    |d0|<=C, |b0|+|t0|<=C delta,
    |v.grad d0|+|div b0|+|grad t0|<=C.                 (10)

The last bound uses div b0=tr((Dv)^2)+v.grad d0 and the second derivative estimates. We do NOT assert div b0>=-C delta; corners may obstruct that smooth-boundary estimate.

For a smooth nonnegative convex F on K^m, write Vfield=(v(x_i))_i, W=sum_i w(x_i), H=W+lambda (lambda>0), D0=div Vfield, Bfield=(DVfield)Vfield, L=Vfield.grad H, U=Vfield.grad D0+div Bfield, J=Bfield.grad H+Vfield.grad L. By the PSD Cauchy-Schwarz inequality, diag(T_i)>=Vfield Vfield^T/H, since Vfield=diag(T_i)(s,...,s) and W is the associated quadratic form. Sum (9), obtaining

    (B_m-m gamma V_m)/gamma
      >= int [Vfield Vfield^T/H:Hess F -2Vfield.grad F+W F]dmu^m.

Double integration by parts is valid on nonsmooth K: integrate each differentiated block separately, holding the others in the interior. The matrix blocks v_i v_j^T/H vanish on the boundary of the differentiated block and are Lipschitz in it. The first divergence vector has blocks
q_i=v_i D0/H+b_i/H-v_i L/H^2, each O(delta_i) uniformly in its own variable for fixed m and lambda; the partial derivatives in x_i of q_i are bounded because every factor D^2v_i=O(1/delta_i) is multiplied by v_i or b_i and D^2w_i appears multiplied by v_i. Each q_i extends by zero to a Lipschitz function in that block: bounded interior gradient on a convex domain implies Lipschitz there, and zero trace gives the zero extension. Hence the weak integration-by-parts identities have no boundary contribution. Fubini applies since all terms integrated are bounded for fixed m,lambda and smooth F. Equivalently one can use the zero extensions blockwise and ordinary distributional integration by parts. The exact coefficient of F is

    P=div q+2D0+W
      =(D0-L/H+H)^2/H+L^2/H^3
        -lambda+2L/H+U/H-J/H^2.                         (11)

This follows by expanding div q = D0^2/H -2D0 L/H^2+2L^2/H^3+U/H-J/H^2 and completing the square. The same algebra as the earlier smooth theorem is reused, but the error estimate is different.

By (10), |L|<=CW, U>=-Cm (rather than -CW), and |J|<=CW because its block summands are b0.grad w and v.grad t0. Fix lambda=1. Drop the squares in (11) and use W/H<=1 and W/H^2<=1/4 to obtain

    P >= -C1-C2 m/H.

Since w>=c delta, m/H<=c^(-1) m/S on the interior. By (7) the resulting integrated lower bound is

    (B_m-m gamma V_m)/gamma >= -C3(V_m+B_m/m).

Rearrange: B_m >= [m gamma-C4]/[1+C4/m] V_m >= (m gamma-C5) V_m, with C4=gamma C3 and C5=C4(1+gamma). This holds for all m>=2. Approximate continuous nonnegative convex F by contracting toward an interior point of K^m and mollifying, preserving nonnegativity and convexity and uniform convergence. The capacity dual gives alpha_m>=m gamma-C5. The test exp(sum_i s.x_i) gives alpha_m<=m gamma, and m=1 is covered by enlarging C5. This proves (1).

The earlier [bounded-optimizer lower-deficit theorem](unbounded-optimizer-deficit-agent7.md) (exact blob 9247148f56bcbe489642394a77ae1a0d0c7a1818) applies to the bounded unique exponential optimizer. The tilted volume M and boundary N have equal means, and Var_N(s.x)-Var_M(s.x)=2 E_M w>0 by (2) and (9). Its liminf lower bound gamma E_M w/Var_M(s.x)>0 then gives sharp Theta(1/m) for s!=0. No claim is made that the earlier smooth-body upper coefficient transfers unchanged.

## 4. Applications and remaining scope

The Hausdorff openness proof in [robust-convex-order-stress-agent7.md](robust-convex-order-stress-agent7.md), exact blob 4a12e8c23ffb83ee105bd4827170eb3dd2120602, uses radial-trace compactness and weak surface continuity on arbitrary convex bodies; no smoothness enters that part. Combining it with this theorem removes smoothness from the sharp-rate conclusion throughout the open neighborhoods established there, in particular near every ball, every triangle, every positive two-class simplex, and the previously certified open multigroup families. This genuinely extends the earlier smooth stress and special simplex/frustum methods. The general nonrobust case and possible nonaffine log minimizers remain open. No uniformity of C_K over all bodies is asserted; the proof gives fixed-body constants.

External priority for the new boundary-coordinate stress estimates and two-coordinate Hardy mechanism has not been exhaustively checked. The proof uses classical Strassen, radial integration and surface-area monotonicity, the previously established capacity dual and lower-deficit theorem, but is otherwise analytic. Independent review requested. No new distinct original counted.
