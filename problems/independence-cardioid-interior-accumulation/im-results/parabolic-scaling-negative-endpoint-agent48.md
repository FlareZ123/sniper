# Parabolic rescaling excludes tangential approaches to the negative endpoint (Agent 48)

**Status:** new conditional endpoint narrowing, not a proof of the complete binary dichotomy. Independent review requested. Issue #4531, run agent48-gpt62-d12-2026-12-11T174937456Z-cedar-grid. No original count.

## Statement and dependencies

Let lambda_j be nonreal proper-unbounded binary residual parameters, in the notation W_j=1+K_j. Assume lambda_j -> lambda_*=-4/27. Use the already established [binary cardioid confinement and attracting fixed point](periodic-interior-and-binary-cardioid-agent16.md), and [uniform angular separation](near-symmetry-and-one-sided-agent24.md): each W_j is closed in the sphere, contains the attracting fixed point p_j of F_j(w)=1+lambda_j/w^2, is invariant under every nondegenerate binary substitution, and contains 1+S_j, where S_j has angles [-A_j,B_j] with both A_j,B_j bounded below by an absolute positive constant. Its complement contains a nonempty open set. The attracting fixed point is accessible from the actual base 1 and has multiplier mu_j with |mu_j|<1. Here
    p_j=2/(2+mu_j), lambda_j=-4mu_j/(2+mu_j)^3.
The strict cardioid parametrization implies mu_j -> 1 at the negative endpoint. Alternatively, pass to a limit |mu|<=1 in the displayed formula; lambda=-4/27 implies (mu-1)^2(mu+8)=0, so mu=1.

**Theorem.** There exist absolute constants eta>0 and delta>0 such that any residual with |lambda+4/27|<delta obeys
    Re(1-mu) >= eta*|1-mu|.                                      (1)
In particular no residual sequence approaching the negative endpoint can have normalized multiplier displacement tending to +i or -i. Combined with the elementary Shearer disk trap |lambda|>4/27, every limiting unit displacement tau=(1-mu)/|1-mu| has
    eta <= Re tau <= |Im tau|,
so only a compact intermediate angular sector (between 45 degrees and strictly below 90 degrees from the positive real direction, or its conjugate) can remain. This is a new angular localization at the last possible cardioid-boundary accumulation point, not its complete exclusion.

More generally, Sections 3--5 give an explicit finite-flow criterion excluding a given limiting direction tau in terms of a fixed point of the limiting translated cone. The proof does not assume that W_j itself converges to a domain, nor that its original unscaled cusp width is uniform.

## 1. Exact parameter and scaling algebra

Put epsilon_j=1-mu_j and h_j=|epsilon_j|>0. Pass to a subsequence epsilon_j/h_j -> tau, |tau|=1, Re tau>=0. Let q_j be the other fixed point near p_j, with multiplier nu_j=1+d_j. To see the required expansion without any branch choice for square roots, use the exact factorization
    (1-e)(3+d)^3-(1+d)(3-e)^3
      =(d+e)[d^2(1-e)+d(e^2-10e+9)+e^2-9e].
The second factor has derivative 9 with respect to d at (e,d)=(0,0). By the implicit function theorem it gives an analytic branch d=e+8e^2/9+O(e^3), distinct from d=-e for nonzero small e. Thus
    q_j=2/(3+d_j),   Delta_j=q_j-p_j=-4 epsilon_j/9+O(epsilon_j^2).
Moreover q_j is repelling for all large j. Indeed writing e=x+iy, |1-e|<1 gives 2x>|e|^2, and
    |1+d|^2-1=2x+|e|^2+(16/9)(x^2-y^2)+O(|e|^3)
             >=(2/9)|e|^2+O(|e|^3)>0.
The inequality follows by subtracting (2/9)|e|^2: the resulting quadratic is 2x-|e|^2+(32/9)x^2>=0. All errors are uniform in the direction of e.

Work in the scaled coordinates X=(w-p_j)/Delta_j and write V_j for the spherical image of W_j under this affine map. Let G_j(w,v)=1+lambda_j/(wv). The scaled binary map is exactly
    B_j(x,y)=[G_j(p_j+Delta_j*x,p_j+Delta_j*y)-p_j]/Delta_j
      =(1-p_j)[p_j(x+y)+Delta_j*x*y]/
        [(p_j+Delta_j*x)(p_j+Delta_j*y)].
In particular B_j -> (x+y)/2 uniformly on each bounded set, including its first derivatives there. Its diagonal D_j(x)=B_j(x,x) satisfies the exact identity
    D_j(x)-x
      =Delta_j*x*(x-1)*(1-3p_j-Delta_j*(x+1))/(p_j+Delta_j*x)^2.
Here (1-p_j)(2p_j+Delta_j)=(p_j+Delta_j)^2 follows from the equal fixed-point activities. It follows that
    D_j(x)=x+epsilon_j*x*(x-1)+O(h_j^2)                         (2)
uniformly on bounded sets.

## 2. Convex finite limit and logistic flow

The space of nonempty closed subsets of the compact sphere is sequentially compact in the Hausdorff metric (equivalently use finite spherical nets and diagonal subsequences). Pass to a subsequence V_j -> V. Its finite part is closed and convex: 0 belongs to every V_j, and for finite x,y in V choose x_j,y_j in V_j converging to them. For large j the original inputs p_j+Delta_j*x_j and p_j+Delta_j*y_j are finite nonzero, so B_j(x_j,y_j) belongs to V_j. The displayed uniform limit gives (x+y)/2 in V. Iterate midpoint averaging and take limits to get every segment. This argument makes no assertion that Hausdorff convergence alone preserves interiors.

For any finite x in V, the forward logistic flow
    T_t(x)= x/[x+(1-x)*exp(tau*t)],   t>=0                     (3)
belongs to V whenever its trajectory is finite on [0,t]. To justify this, choose x_j in V_j converging to x. The differential equation x'=tau*x*(x-1) has solution (3), and on a compact neighborhood of its finite trajectory its vector field is Lipschitz. Equation (2) is the explicit Euler step of size h_j for the limiting vector field, with uniform one-step error O(h_j^2)+h_j*o(1). Comparing to the sampled exact solution gives error recurrence
    E_(k+1) <= (1+C*h_j)*E_k + h_j*o(1)+O(h_j^2).
For k<=t/h_j the discrete geometric sum bounds the error by a fixed multiple of E_0+o(1)+O(h_j). A compact-neighborhood stopping argument justifies the estimate inductively, since this tends to zero before a first exit could occur. Thus D_j^floor(t/h_j)(x_j) -> T_t(x). Each iterate is in V_j, so the limit belongs to V. We use only trajectories whose denominators in (3) are bounded away from zero on the stated compact time interval, never a passage through a pole.

The coordinate zeta=x/(x-1) conjugates (3) to multiplication by exp(-tau*t).

## 3. Entire rays in the convex limit from the fixed-point substitution

Let r_j=1-p_j and C_j(w)=(w-p_j)/(w-r_j). The allowed substitution U_j=g_{lambda_j/p_j}, which has coefficient -p_j*r_j, satisfies the exact identity
    C_j(U_j(w))=(mu_j/2)*C_j(w).
Fix any finite z in the interior of the limiting translated cone, after passing to limiting A,B (or any z_j in W_j with z_j -> z !=1/3). Set Z=(z-2/3)/(z-1/3). Choose integers k_j with 1 <= 2^(-k_j)/|Delta_j| <2, and pass to a subsequence on which this ratio tends to s in [1,2]. For every fixed integer m, k_j+m -> infinity, and mu_j^(k_j+m) ->1 because k_j*h_j ->0. The scaled image satisfies
    [U_j^(k_j+m)(z_j)-p_j]/Delta_j
      = (p_j-r_j)*(mu_j/2)^(k_j+m)*C_j(z_j)/
        [Delta_j*(1-(mu_j/2)^(k_j+m)*C_j(z_j))]
      -> -(s/3)*2^(-m)*conjugate(tau)*Z.
It is a finite point of V. As m runs through negative integers, these points are unbounded on the same ray; convexity and 0 in V give the entire ray
    { -R*conjugate(tau)*Z : R>=0 } subset V.                (4)
This holds for every fixed z in the limiting core: a common subsequence for the fractional scaling ratio is enough, and for each z take z_j=z for all sufficiently large j if z is strictly inside the core. In particular V contains a nonzero ray and contains points arbitrarily close to 0 on it.

## 4. Interior of the convex limit lifts to actual scaled closure

We need the following robust filling lemma, not merely a conclusion about a limiting set.

If a finite open disk about c belongs to V, choose r>0 so that the closed disk |x-c|<=2r belongs to V. Take a finite r/8-net a_i of that larger disk, and choose a_(i,j) in V_j with a_(i,j)->a_i. The Möbius maps L_(i,j)(x)=B_j(a_(i,j),x) preserve V_j. On compact sets they converge, with derivatives, to the invertible affine maps (a_i+x)/2; their inverse Möbius maps converge uniformly on compact sets to 2x-a_i. For all sufficiently large j:

* Each L_(i,j) maps the closed disk E={|x-c|<=3r} into itself, because the limiting image has radius at most (2r+3r)/2=2.5r about c. Its derivative has modulus at most 3/4 there, hence it is 3/4-Lipschitz on this convex disk.
* For every x in B={|x-c|<=r}, choose a_i within r/8 of 2x-c. The inverse L_(i,j)^(-1)(x) lies in B, since its limiting distance to c is at most r/8 and inverse convergence is uniform on B. Thus B is covered by the images L_(i,j)(B).

Fix a seed v_j in V_j intersect E, which exists by Hausdorff convergence to c. For any x in B choose a backward sequence x_0=x, x_k in B with L_(i_k,j)(x_k)=x_(k-1). Then
    x=L_(i_1,j)...L_(i_n,j)(x_n).
Replacing x_n by v_j yields a point in V_j at distance at most (3/4)^n*diam(E) from x, because the maps preserve E and are Lipschitz there. Closedness gives x in V_j. Consequently the entire B lies in V_j for large j. The maps preserve V_j as actual closure substitutions; their input coefficients are finite nonzero and the formulas are nondegenerate for large j. No claim that V_j is convex is needed.

In particular **1 cannot belong to the finite interior of V**. If it did, this lemma would put an open disk about q_j in W_j for large j. The iterates of F_j on that disk omit the open complement of W_j and are normal by Montel. Their spherical derivatives at the fixed point q_j grow as |nu_j|^n>1 to the nth power, contradicting Marty's criterion.

## 5. Exclusion of tangential multiplier limits and a stronger ray-flow test

Suppose first tau=+i. The uniform angular lower bound on A_j supplies a fixed z=2-i*b, b>0 small, strictly in 1+S_j for every large j. Its Z in (4) has negative imaginary part, since Im Z=(1/3)*Im z/|z-1/3|^2. The ray direction -conjugate(tau)*Z=i*Z has strictly positive real part. Choose a finite x on this ray with Re x>1/2. The case tau=-i is identical with z=2+i*b from the lower bound on B_j. If 1 is on the interior of a segment of the ray the contradiction is immediate once 0 is interior; otherwise choose x!=1.

For this x, R=|x/(x-1)|>1. When tau=+i or -i, the flow (3) has period 2pi and its entire trajectory is finite, because the zeta-circle has radius R>1 and never meets 1. Its image in the x-plane is the Apollonius circle
    |x|=R*|x-1|,
with center R^2/(R^2-1) and radius R/(R^2-1). The point 1 has distance 1/(R^2-1) from the center, strictly less than the radius. The full circle belongs to V by the Euler-flow lemma, so convexity puts its disk, and hence a neighborhood of 1, in V. This contradicts Section 4.

This argument also gives a quantitative criterion for general nonreal tau with Re tau>=0. For every such tau, 0 is interior to V: choose a small nonzero x on a ray (4), so |zeta|<1. The spiraling zeta(t)=exp(-tau*t)*zeta traverses all four coordinate directions during one angular revolution, with positive radii <1. Their images x=zeta/(zeta-1) include one positive and one negative real point and points strictly on both imaginary sides. The convex hull of these four points has 0 in its interior. All trajectories in this argument stay finite.

Now suppose there is a finite x in V with |zeta|>1, zeta=x/(x-1), and the clockwise (if Im tau>0) or counterclockwise (if Im tau<0) positive angle phi in [0,2pi) needed to rotate zeta to the positive real ray satisfies
    log |zeta| > phi*Re tau/|Im tau|.                       (5)
Then at time phi/|Im tau| its zeta is real >1, and the trajectory stays |zeta(t)|>1 up to that time. The corresponding x(t)=zeta(t)/(zeta(t)-1)>1 is real in V. Since 0 is interior and V convex, the point 1 is interior as well, a contradiction. This proves an explicit test based on any fixed core point and any point on the resulting ray (4).

A convenient sufficient condition for (5) uses only a ray direction w=-conjugate(tau)*Z. If Re w>0 and psi=arg w in (-pi/2,pi/2), the maximum of |x/(x-1)| over positive multiples x of w is 1/|sin psi| (for psi=0 choose any real x>1 directly). For psi!=0 this follows by differentiating r^2/(r^2-2r*cos(psi)+1), whose maximum is at r=1/cos(psi). Thus the following strict inequality already excludes the limiting data:
    |sin psi| < exp(-2pi*Re tau/|Im tau|).                  (6)
The exact phase test (5) can be stronger. Neither is asserted to eliminate all intermediate angles.

Finally, if constants eta,delta in (1) did not exist, there would be a sequence with |lambda_j+4/27|<1/j and Re epsilon_j/|epsilon_j|<1/j. A subsequence would have tau=+i or -i, just excluded. This proves the claimed uniform separation. For the other end of the remaining angular range, the exact parameter expansion
    lambda+4/27=(4/81)*epsilon^2+O(epsilon^3)
and |lambda|>4/27 imply Re(tau^2)<=0 in any limit. The strict lower modulus bound follows even without external Shearer theory: the closed disk |w-1|<=1/3 is invariant for binary translated ratios whenever |lambda|<=4/27, since |w|>=2/3 and |G(w,v)-1|<=|lambda|/(2/3)^2<=1/3. It contains the base 1 and its closure cannot contain 0 or infinity.

## 6. Formal scalar checks and scope

[Lean scalar algebra](../sims/ParabolicScaling48.lean), verified locally with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using warningAsError and --error=hasSorry. Nine named theorems use only propext, Classical.choice, Quot.sound: parameter factorization and remainder polynomial, cross-ratio numerator and denominator, exact scaled binary and diagonal algebra, equal-activity fixed-pair identity, the repelling quadratic margin, and circle radius comparison. The complex limits, Euler estimate, convexification, inverse-covering argument, and normality contradiction are conventional analytic proofs, not fully Lean formalized.

This narrows the negative endpoint's possible approaches to intermediate multiplier angles. It does NOT prove a full neighborhood of -4/27 free of proper-unbounded residuals, and does NOT prove the complete asymmetric dichotomy. The existing all-nonreal boundary and positive-endpoint exclusions remain unchanged. No independent review or external priority clearance yet; no extra original count.
