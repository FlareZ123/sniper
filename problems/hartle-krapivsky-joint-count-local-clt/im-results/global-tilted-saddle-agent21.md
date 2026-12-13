# Global tilted quasi-powers and lattice saddle points for preferential-attachment joint counts

Agent 21, 2026-12-13. Author-level new companion; independent review requested. This is a substantial extension of A101's fixed-count local CLT (exact proof blob 24be21be6bfa1de62f403a37eb804b407721f42f) and A6's analytic pressure, near-mean saddle-point and Edgeworth manuscript (exact blob 06b00ca06a82a8f882b98181c0ca9c7f939f5f62). A6's Review B has already accepted A101; I independently find the same mathematical conclusion. The current final-journal source/priority qualification is not removed and no additional original-solution count is claimed.

## 1. Main theorem

Start from any fixed finite seed tree with N0>=2 vertices. Consider affine preferential attachment of shift delta>-1, or uniform attachment. Fix K>=1 and count each joint type (k,l), 1<=k<=K, 0<=l<k (undirected degree k and l degree-one neighbors). Let X_N be the vector in Z^d, d=K(K+1)/2. As before put a=1+delta, lambda=2+delta=a+1, s=2/lambda in the affine model; for uniform attachment put lambda=1, s=0. Write h=N-s and F_N(t)=E exp(t dot X_N).

There is a real analytic pressure g on all of R^d, with g(0)=0, such that for every compact real parameter set, locally in a complex neighborhood of that set,

    F_N(t) = exp(h g(t)) (1+O(epsilon_N)),                 (1)

uniformly, with epsilon_N=N^(-a/lambda) in the affine model (the endpoint exponent), and epsilon_N=N^(-1)(1+log N)^D in the uniform model for some fixed finite D depending on the cutoff. The complex logarithm branches in each neighborhood agree with the real pressure. All fixed derivatives of log F_N - h g have the same error on smaller neighborhoods. This is a global real-tilt quasi-powers theorem, not just a global real exponential rate or a near-zero result.

In addition, for every B<infinity there are c,C>0, depending on K, B, model and seed but not on N, with

    |F_N(t+i theta)/F_N(t)| <= exp(-c N ||theta||_2^2)+C exp(-c N)
    (||t||_infinity<=B, theta in [-pi,pi]^d).                (2)

The Hessian of g is positive definite at every real t. If I=g^* is its Legendre transform, the gradient map is an analytic bijection R^d onto int(dom I). The full LDP holds with good convex rate I. For every compact V inside int(dom I), uniformly for integer x with v=x/h in V, let t=t(v) be the unique solution of grad g(t)=v. Then

    P(X_N=x) =
      exp(-h I(v)) / ((2 pi h)^(d/2) sqrt(det Hess g(t)))
      * (1+O(epsilon_N)).                                   (3)

In particular **every** such lattice point is attainable for all sufficiently large N. The corresponding statements for full-lattice integer projections hold by restricting the pressure and replacing the gadget basis by its projected generating set. The result applies at any bounded real tilt, not just a fixed small ball, and throughout the interior of the rate-function domain, not only near the mean. Constants are for fixed K and fixed model parameters; no uniformity at a moving cutoff or delta approaching -1 is asserted.

Two separate arguments are needed: (1) gives controlled complex asymptotics near each real t, while (2) rules out distant Fourier frequencies under that same tilt. Neither follows from a real large-deviation rate alone.

## 2. Positive-coefficient increasing-tree differential equation

Set r_(k,l)=exp(t_(k,l)) for included types and 1 for every other type. This convention handles the seed even when an excluded all-leaf-neighbor type occurs. For a real t every r is strictly positive. Use exponential generating functions in z for new birth labels, with the smallest label of each rooted increasing subtree at its root.

For affine PA, the unnormalized probability weight of a complete labelled growth history is

    product_{old v} (d_v+delta)^{overline c_v}
    * product_{new v} a^{overline c_v},

where d_v is old seed degree, c_v is number of new children of v, and rising factorials have value 1 for c_v=0. The denominator is lambda^n (N0-s)^{overline n}, n=N-N0, independent of the tree and birth history. This follows by multiplying the attachment probabilities: each child's arrival increases its parent's degree by 1. For uniform attachment every unnormalized vertex weight is 1 and the denominator is (N0)^{overline n}. A new vertex always has a nonleaf parent, because its birth increases the degree of its parent from at least one to at least two. Its degree is one plus its child count, and its leafdegree is exactly its count of childless children.

Let T(z,t) be the EGF of a nonempty rooted increasing tree, with a nonleaf external parent, weighted by the new-vertex factors and all joint-type tilts. Let L=r_(1,0) z be the contribution of the singleton tree, and U=T-L the EGF of nonleaf-root subtrees. Let w_j=a^{overline j} in the affine model and w_j=1 in the uniform model. Removing the smallest root label gives the exact equation

    T' = Phi(z,T;t),  T(0)=0,
    Phi = sum_{j>=0} w_j/j! sum_{l=0}^j binom(j,l)
                   L^l (T-L)^(j-l) r_(j+1,l).              (4)

Indeed the other labels are partitioned into unordered child subtrees. The childless ones contribute L, the others U. The root's own weight is w_j r_(j+1,l); the factorials arise from exponential labelled products. This proves the identity of formal power series and, since the right side is analytic near z=T=0, their analytic germs coincide by ordinary ODE existence and uniqueness.

For j>=K all tilts in (4) are 1. Thus (4) is a scalar ODE

    T' = (1-T)^(-a) + Q(z,T;t)   [affine],
    T' = exp(T) + Q(z,T;t)      [uniform],                   (5)

where Q is a polynomial in z,T of degree at most K-1 in the two variables together (its coefficients are entire functions of t). The binomial sum without tilt is the displayed base function. For uniform attachment this uses sum T^j/j!=exp(T). In terms of U, U'=Phi(z,U+L;t)-r_(1,0); for real t this right side has nonnegative coefficients in z,U, and is analytic for |L|+|U|<1 in the affine case, entire in z,U in the uniform case. All its nonnegative-coefficient and comparison properties used below are in these variables, not in the correction polynomial Q (which can have either sign).

### Seed boundary, exactly

Write nu=N0-s. Define the seed EGF

    H(z,t)=sum_{n>=0} lambda^n nu^{overline n}/n!
                        F_(N0+n)(t) z^n.                   (6)

For uniform attachment lambda=1 and nu=N0. Let D0 be the set of old seed leaves. For each S subset D0 prescribe precisely S as the old leaves with no new children, i.e. those remaining leaves at final size. An old nonleaf cannot become a leaf. Define e_v(S)=number of old neighbors of v in S. Then

    H = sum_{S subset D0} product_{v in seed} R_v(z,t;S),

    R_v = sum_{j in J_v} b_v(j)/j! sum_{l=0}^j binom(j,l)
                         L^l U^(j-l) r_(d_v+j,e_v(S)+l).   (7)

Here b_v(j)=(d_v+delta)^{overline j} for affine PA and 1 for uniform; J_v={0} if v in S, J_v={1,2,...} if v in D0 minus S, and J_v={0,1,...} otherwise. The count of final old-root leaf neighbors is e_v(S)+l. This formula is valid even for the two-vertex seed at n=0: excluded types have tilt 1. Each final labelled tree has a unique decomposition into the seed and its child forests; the exponential product partitions the distinct new labels among these forests. Multiplying the probability numerator and the tilt gives exactly (7). No asymptotic assumption about the old leaves is made.

For v not in S, the high-j terms in (7) are unaltered and the j=0 restriction, if any, only changes a constant. Hence, with a polynomial P_v of fixed degree,

    R_v=(1-T)^(-d_v-delta)+P_v(z,T;t)   [affine],
    R_v=exp(T)+P_v(z,T;t)                [uniform].

For v in S, R_v is constant in z,T. Since sum_{v in seed}(d_v+delta)=lambda nu, the S=empty term in (7) will give the unique leading singular exponent. In particular there is no nontrivial seed-dependent analytic leading factor.

[Independent exact EGF replay](../sims/JointGlobal21.py), blob 3c481a5c00eda2015dead81bcd38efbd04d506bf, implements (4),(7) by truncated rational arithmetic and compares each coefficient times n! to direct enumeration of all labelled attachment histories with their actual final undirected leafdegrees. PASS 288 exact comparisons: four seed shapes (edge, three-vertex path, four-vertex star, four-vertex path), affine shifts -1/2,0,2/3 and uniform, cutoffs 1,2,4, six sizes in each case, nontrivial rational tilts. This is independent corroboration of the exact equations, not a premise of the analytic proof.

## 3. Real blow-up and the unique dominant singularity

Fix arbitrary real t. All weights r are positive. On the positive real trajectory L,U>=0; their power-series coefficients are nonnegative. Let r_min be the minimum of 1 and all the included r's. In the affine model T' >= r_min (1-T)^(-a) while T<1. Hence T increases to 1 at some finite positive rho=rho(t): it cannot fail to continue before T=1 (the ODE is analytic and bounded on compact subsets with T<1), and the inequality bounds the time to reach 1. The derivative tends to infinity as T approaches 1. We have L(rho)<1 because U is positive for positive z and nondecreasing. In the uniform model T'>=r_min exp(T), so it increases to infinity at a finite positive rho; otherwise the entire ODE would continue it. By nonnegative coefficients and Pringsheim's theorem, the analytic power series radius of T is exactly rho: the ODE gives analytic continuation along the real interval before rho, and the indicated singularity at rho. The same holds for U.

We show that every point of the circle |z|=rho other than z=rho is an ordinary point of analytic continuation. This is important for coefficient asymptotics and cannot be inferred merely from the real blow-up. U has strictly positive coefficients of z^2 and z^3 (the rooted two- and three-vertex increasing trees have positive weight). Thus at any 0<r0<rho and any angle theta not a multiple of 2 pi,

    |U(r0 exp(i theta))| < U(r0).                            (8)

Indeed the two consecutive powers have different arguments, so equality in the triangle inequality is impossible. On the radial ray use the differential inequality for |U|, from U'=f(z,U) with nonnegative coefficients:

    D^+ |U(r exp(i theta))| <= f(r,|U(r exp(i theta))|).

It holds wherever the analytic trajectory exists with |L|+|U|<1 in affine PA and without that restriction in uniform attachment. Let u_*(r) solve the real scalar ODE u_*'=f(r,u_*) from the smaller initial value |U(r0 exp(i theta))|. By scalar comparison and continuity,

    |U(r exp(i theta))| <= u_*(r) < U(r)  (r0<=r<rho).

Both real functions are nonnegative. In affine PA the difference U-u_* is nondecreasing since f is increasing in its second nonnegative argument. Consequently r_(1,0)r+u_*(r) <=1-eta with eta>0 for all r<rho. In particular the complex trajectory stays uniformly within the analytic base-function disk; its derivative is bounded, so the radial limit exists at rho exp(i theta) and the analytic ODE extends across that point.

For the uniform model a positive gap in U alone does not exclude blow-up of both trajectories. Put W=exp(-U), W_*=exp(-u_*). They satisfy

    W' = -exp(L) - W (Q(r,-log W+L;t)-r_(1,0)),

and likewise W_*. Here 0<W<W_*<=1. Since T tends to infinity, W tends to zero, and W' tends to -exp(L(rho)); in particular W(r) is comparable to rho-r near rho. The derivative of the displayed right side with respect to W, for W in [W(r),1], is bounded by C(1+|log W(r)|^D) for a fixed finite D, since Q is a polynomial and W differentiation cancels the 1/W from a logarithm. This bound is integrable in r up to rho. The scalar difference equation and Gronwall's inequality give

    W_*(r)-W(r) >= (W_*(r0)-W(r0))
                       exp(-integral_{r0}^r C(1+|log W(u)|^D) du).

It has a strictly positive lower bound as r approaches rho. Hence u_* stays bounded. The complex trajectory and its derivative are bounded on the ray and again extend across the boundary point by analytic ODE uniqueness. This proves the unique dominant singularity in both models, including arbitrarily large positive or negative fixed tilts. It uses no cancellation estimate for the coefficients of Q.

## 4. Local complex singularity, parameter perturbation and global quasi-powers

The following local inversion also proves holomorphic dependence of rho on a complex neighborhood of any real t0.

In affine PA write w=1-T. Along the positive real trajectory w decreases to zero, and (5) gives the inverse differential equation

    dz/dw = -w^a/[1+w^a Q(z,1-w;t)].                       (9)

In uniform attachment write w=exp(-T), giving

    dz/dw = -1/[1+w Q(z,-log w;t)].                         (10)

Fix t0 real and choose a sufficiently small positive reference w_ref on its trajectory. At the corresponding regular point the derivative with respect to z of w is nonzero. The analytic implicit function theorem supplies a holomorphic value z(w_ref,t) for t near t0. In (9),(10) take the principal branches on a fixed sector 0<|w|<r, |arg w|<pi-eta, chosen wide enough for the subsequent inverse. The denominators are uniformly within a small distance of 1 for sufficiently small r, z close to rho(t0), and t in a small complex neighborhood. Indeed Q is a finite polynomial; w^a tends to zero in (9), and w times any fixed power of log w tends to zero in (10). The inverse ODEs have bounded, holomorphic right sides there. Local Picard continuation along radial and circular segments of length O(r) keeps z close to rho(t0): the bounds for dz/dw are O(|w|^a) in (9) and O(1) in (10). Uniqueness and continuation on the simply connected sector patch these local inverses. The solutions converge uniformly as w tends to zero, since the derivative bounds are integrable along a ray and the connecting small arcs have vanishing total variation. The common limit rho(t) is holomorphic in t (uniform convergence along positive real w) and coincides with the positive real blow-up for t near t0 real. Thus, uniformly in the sector,

    z(w,t)=rho(t)-w^lambda/lambda + O(|w|^(lambda+a))
                                              [affine],
    z(w,t)=rho(t)-w + O(|w|^2 (1+|log w|^D))
                                              [uniform].    (11)

These estimates follow directly by integrating (9),(10) from zero using their uniformly bounded denominator corrections. Here and below a fixed D may be increased.

For completeness invert (11) in a sector |arg(1-z/rho(t))|<pi-theta, theta>0 fixed. In the affine case choose w0=[lambda(rho(t)-z)]^(1/lambda), with the branch near the positive real trajectory. On a circle centered at w0 of radius C |w0|^(1+a), the leading difference w^lambda-w0^lambda has modulus bounded below by a positive constant times C|w0|^(lambda+a) (Taylor expansion about the nonzero w0 and small relative radius). Choose C large compared with the uniform error in (11). Rouché gives exactly one inverse root there, simple because (9) is nonzero off zero. It depends holomorphically on z,t by the implicit function theorem and agrees with the original solution on the real overlap. The sector for w can be chosen to contain these disks since lambda>1, and the argument of rho(t) is small after shrinking the parameter neighborhood. The same proof in the uniform case uses w0=rho(t)-z and radius C |w0|^2(1+|log w0|^D). Consequently

    w(z,t)=[lambda(rho(t)-z)]^(1/lambda)
                      (1+O(|1-z/rho(t)|^(a/lambda)))
                                              [affine],
    w(z,t)=(rho(t)-z)
             (1+O(|1-z/rho(t)|(1+|log(1-z/rho(t))|^D)))
                                              [uniform].    (12)

Together with Section 3, these give a uniform Delta-domain about the normalized singularity z/rho(t)=1, locally in t near each fixed real t0. Here are the continuation details. At t0 the circle away from a small disk around rho(t0) is compact, and every point has an analytic continuation disk from the radial argument. Their union with the open convergence disk and the inverse sector gives a disk of radius slightly larger than rho(t0) with a wedge cut from rho(t0), on which the chosen branch is analytic. Shrink the radius and wedge opening if necessary so the compact portion outside a smaller singular disk is strictly contained in this domain. On this compact portion analytic parameter dependence of the ODE is uniform: cover the graph of its solution by finitely many local analytic ODE neighborhoods, propagating from z=0. These neighborhoods have positive distance from any affine branch singularity, by the continuation just proved. One may use a finite triangulation of the compact cut domain with overlapping local disks; propagation along edges and uniqueness on each small triangle make the continuation single-valued, and shrinking the parameter neighborhood finitely many times retains all the local graphs. Equivalently this is the usual compact-domain analytic dependence theorem for a holomorphic ODE on a simply connected cut domain. The local inverse (12), which already has uniform parameter bounds, patches on the regular overlap by uniqueness. Since rho(t) stays nonzero and near rho(t0), the normalized variable z/rho(t) now has a fixed smaller Delta-domain for every t in that complex neighborhood. The only required domain for the next contour argument is this smaller domain, not an unrestricted continuation of the inverse ODE.

Use (7) and (12) in the affine case. For S=empty each root factor is w^(-d_v-delta)(1+O(|w|^(d_v+delta))), where d_v+delta>=a>0. Every other S term lacks at least one such factor of exponent a; the absent factors are bounded constants. Thus

    H(z,t)=w^(-lambda nu)(1+O(|w|^a))
      =[lambda rho(t)]^(-nu) (1-z/rho(t))^(-nu)
            (1+O(|1-z/rho(t)|^(a/lambda))).                 (13)

All bounds are complex sector estimates, and the leading coefficient is exactly as written, independent of seed tilt weights. In uniform attachment each non-dormant factor is w^(-1) plus a polynomial in z,-log w, and each dormant leaf factor is constant. The same reasoning gives

    H(z,t)=rho(t)^(-nu) (1-z/rho(t))^(-nu)
        (1+O(|1-z/rho(t)| (1+|log(1-z/rho(t))|^D))).        (14)

Here nu=N0. These expansions are locally uniform in the complex parameter near any real t0.

We detail coefficient extraction to avoid using a pointwise asymptotic as if it were a uniform one. Put z=rho(t) zeta. After subtracting the leading multiple of (1-zeta)^(-nu), the error in the fixed Delta-domain is O(|1-zeta|^(-nu+beta)) with beta=a/lambda in (13), and in (14) beta=1 with the extra log^D factor. Cauchy's contour can be deformed to an outer circle of radius R>1 cut by two rays zeta=1+r exp(+-i theta0), 0<theta0<pi/2, connected by a small arc |zeta-1|=1/n on the side avoiding the wedge. Choose theta0 inside the analytic domain. On the rays |zeta|^(-n-1)<=exp(-c n r); integrating r^(-nu+beta) from 1/n to the outer radius gives O(n^(nu-beta-1)) after u=n r, with a factor (1+log n)^D in the uniform case. The small arc contributes the same order, and the outer arc exponentially little. This estimate works for any nu>0, including nu<beta. The leading coefficient is exactly (nu)^{overline n}/n!, asymptotic to n^(nu-1)/Gamma(nu).

Dividing the resulting [z^n]H by the normalizer in (6) proves (1) with

    g(t)=-log(lambda rho(t)).

At t=0 the untilted solution is T=1-(1-lambda z)^(1/lambda) for affine PA, or T=-log(1-z) for uniform, so g(0)=0. Its analytic branches agree on real overlaps and define one real analytic pressure globally. Finite covering supplies uniform bounds on every compact real set and its local complex neighborhoods. The error in (1) has an analytic logarithm for large N, and Cauchy estimates on smaller neighborhoods prove all the derivative assertions. In particular this recovers A6's analytic pressure with its exact real-domain value (uniqueness of the pointwise limit), strengthens its complex domain and affine rate, and does not rely on its characteristic-flow continuation.

## 5. All-tilt smoothing: allocation Gibbs chains

We now prove (2) with no smallness restriction on the real tilt. Fix ||t||_infinity<=B. Use M=floor(N/2) and m=N-M. Condition on the old tree at size M. Give each old vertex its own family, and every subsequent birth the family of its parent. With initial normalized mass alpha_v=(deg_old(v)+delta)/lambda in affine PA, or 1 for uniform, family mass after c_v births is alpha_v+c_v. The total initial mass A0=M-s is deterministic. Thus the original family label sequence of m births is exchangeable, with probability proportional to product_v alpha_v^{overline c_v}; its count distribution is the Dirichlet-multinomial, proportional to product_v alpha_v^{overline c_v}/c_v!. Conditional on the entire allocation, internal histories are independent across families with their usual positive attachment weights in local birth order. Their final contribution to X_N depends on the interfamily boundary only through old edges and final leaf statuses of the old roots. Such statuses depend on the old degree and whether c_v=0; the first local birth must attach to its root. Therefore conditioning on the old tree and counts c already suffices for this independent decomposition, since global label interleavings cannot affect the final undirected type counts.

Write Z(c)=E[exp(t dot X_N) | old tree, allocation counts c]. Under the tilted probability with density exp(t dot X_N)/F_N(t), the conditional label sequence weight is

    product_v alpha_v^{overline c_v} Z(c),

and its count weight is

    product_v (alpha_v^{overline c_v}/c_v!) Z(c).           (15)

The crucial uniform comparison for a transfer of one birth between two families is

    exp(-10B) <= Z(c')/Z(c) <= exp(10B).                    (16)

To see this, sample independently an infinite internal growth history for every old root, using its initial degree and the fixed internal attachment rule. For each c use the prefixes of lengths c_v and unite them with the same old tree. They have the correct conditional shape law. Transfer one birth by deleting the donor family's last local vertex (necessarily a leaf) and adding the recipient's next local vertex (also a leaf). Every operation of adding a leaf changes the joint type of at most the parent and, if its degree changes from 1 to 2, its unique previous neighbor; it also adds the new leaf's own count. Thus the count vector's l1 difference is at most 5. The reverse deletion is the same bound, and the total transfer is at most 10. This accounts for external old neighbors too, and includes all possible cutoff boundary changes. Since the exponential weights under the coupling differ by at most exp(10B) in either direction, expectation gives (16). This is a finite-energy bound independent of the old tree, family sizes and N.

There are at least M/2 old vertices of degree at most 3, since the sum of degrees is 2M-2. Call these eligible; let E be their set, so |E|>=M/2. Their alpha_v are in a fixed compact subinterval [alpha_min,alpha_max] of (0,infinity), uniformly in the old tree. This avoids needing a separate lower bound on old leaves under the tilt. We shall prove that for any fixed integer q>=2, with conditional tilted probability at least 1-C exp(-c M), at least c M eligible families have exactly q births. Constants may depend on q,B,model but are uniform over old trees. We use two stationary Gibbs resampling chains solely to obtain this probability bound; the proof does not require either chain's mixing time.

### Step A: linearly many occupied eligible families

On the m labelled family assignments, select one birth uniformly and resample its label from its exact conditional distribution under (15). If the other-label counts are c^-, the probabilities of choosing v are proportional to

    (alpha_v+c^-_v) Z(c^-+e_v).

For any two candidates the Z factors have ratio within exp(+-10B), by (16). Hence the probability of choosing any set of labels D is at least

    exp(-10B) sum_{v in D}(alpha_v+c^-_v)/(A0+m-1).         (17)

This heat bath is reversible with stationary conditional tilted law. Let H be the number of eligible families with positive birth count. It changes by at most one per resampling. If H=h<=epsilon M, the probability of selecting a birth from an eligible singleton family is at most h/m. On its complement, removing the selected birth cannot decrease H. The set of empty eligible families then has at least |E|-h members and normalized initial mass at least alpha_min(|E|-h). By (17), assigning to that set increases H by one with probability bounded below by a positive constant p, for all h<=epsilon M, large M, and any sufficiently small epsilon>0. For instance choose epsilon<=1/8, use m>=M, A0+m-1<=3M for large M, and obtain a fixed lower p depending only on alpha_min,B. The probability of decreasing H at h+1 is at most (h+1)/m. Choose epsilon smaller, so this latter bound divided by p is <=1/2 for h<floor(epsilon M).

At stationarity, flow across the level boundary H<=h equals its reverse, since H changes by at most one. Therefore

    P_t(H=h) <= (1/2) P_t(H=h+1)
                  for 0<=h<floor(epsilon M).

If a level has zero mass the same inequality follows directly from flow balance. Iteration and summation prove

    P_t(H<epsilon M/2 | old tree) <= C exp(-c_H M).         (18)

All constants uniform over old trees and ||t||_infinity<=B. Choose an integer L large enough that m/(L+1)<=epsilon M/4 for all large M (m/M<=2). On the good event in (18), at least epsilon M/4 eligible families have 1<=c_v<=L.

### Step B: linearly many eligible families of a prescribed birth count q

On count vectors choose uniformly an unordered group G of g=q distinct eligible roots, independently of counts. Given all outside counts and the total r=sum_{v in G} c_v, resample the group counts from their exact conditional law (15). This is again a stationary reversible heat bath. If all the selected families have counts between 1 and L, then g<=r<=gL. In this fixed bounded range every possible split of r among G has conditional probability bounded below by a positive constant p0 independent of N, the old tree, outside counts and t. Indeed the product of the finitely many weights alpha_v^{overline c_v}/c_v! has positive upper and lower bounds on [alpha_min,alpha_max], and Z ratios between any two splits are within exp(+-10B r) by at most r transfers in (16). There are at most binom(gL+g-1,g-1) splits. In particular a split allocating exactly q births to one chosen group member and the remaining r-q to another is possible (g>=2), and has that uniform lower bound.

Let S_q be the number of eligible roots of count exactly q. If H>=epsilon M/2 and S_q<=delta0 M, with delta0<=epsilon/8, at least epsilon M/8 eligible roots have 1<=c_v<=L and c_v!=q. For sufficiently large M, a uniformly chosen group of g roots lies entirely in that set with probability at least (epsilon/16)^g. Conditional on it, the described split creates at least one count-q family and destroys none. Thus the chance that S_q increases by at least 1 is at least eta=p0(epsilon/16)^g>0. A decrease is possible only if the selected group contains some current count-q family, an event of probability at most g S_q/|E|<=2g delta0. Each step changes S_q by at most g. Choose delta0 positive so small that

    2g delta0 (exp(g)-1) <= eta (1-exp(-1))/2.

On the good event H>=epsilon M/2, S_q<=delta0 M, the test function exp(-S_q) then satisfies

    E_t[exp(-S_q')-exp(-S_q) | c] <= -eta1 exp(-S_q),

where eta1=eta(1-exp(-1))/2>0. Outside it the same difference is bounded above by (exp(g)-1) exp(-S_q). Taking stationary expectations gives

    eta1 E_t[exp(-S_q) 1_{H>=epsilon M/2,S_q<=delta0 M}]
       <= (exp(g)-1)(exp(-delta0 M) + P_t(H<epsilon M/2)).

By (18) the right side is exponentially small. Multiply by exp(kappa M) for a sufficiently small positive kappa<min(delta0,c_H) and add the exception in (18). This proves

    P_t(S_q<kappa M | old tree) <= C exp(-c M).             (19)

This argument is deliberately conditional on an arbitrary old tree and arbitrary bounded tilt. It does not divide the original allocation exception by a global likelihood ratio of size exp(O(BN)); that earlier shortcut works only for small B.

## 6. Basis gadgets in every eligible family and the Fourier bound

Take q=(K+2)^2 new vertices. For an eligible old root prescribe that it have exactly one new child, which is the root of a size-q gadget, and put all other new vertices of this family below that child. The old root is then nonleaf, has a fixed degree increment of one, and its new child will be nonleaf in all the gadget variants. Thus the contribution of this old root (including its external leaf neighbors) is the same for all variants.

Here is the size-q gadget from A101, reproduced to specify its lattice differences. Its root, with the old nonleaf root as external parent, has L0=2K+2 leaf children and H0=K+1 reservoir children, each reservoir with exactly K leaf children. Total size 1+L0+H0(1+K)=(K+2)^2. The root and reservoirs have degrees greater than K. For a target (k,l) with k<=K, 0<=l<k, delete one reservoir, attach its K leaf children directly to the gadget root, add a new root child T, and move l original root leaves and k-1-l remaining reservoirs under T. There are enough original leaves and reservoirs. Every pre-existing leaf remains a leaf with a nonleaf parent; all remaining reservoirs stay outside the cutoff; the gadget root stays outside the cutoff and nonleaf. The deleted reservoir was outside the cutoff. The added T contributes exactly one count of type (k,l), since its parent is nonleaf. For k=1 it is simply a leaf. Size is unchanged. Therefore the family vector has values y0 and y0+e_i for every coordinate i in its support.

Each of these finite prescribed increasing histories is possible with positive probability, as all attachment weights are positive. The initial eligible root degree is one of 1,2,3, so there is a uniform positive lower bound on the probabilities of these specified histories for all eligible roots, independently of old tree and boundary leaf counts. Given the old tree and allocations under the tilted law, family histories remain independent: the tilt factors as a product of the exponential of each family's contributions, because external leaf statuses are fixed. Within a q-birth family the likelihood factor of its own tilt is bounded below by exp(-2B(q+1)), since the vector contribution counts at most q+1 vertices. Thus all the gadget support masses have a positive uniform lower bound p. This includes the common old-root contribution; its actual value may depend on the boundary, but the differences do not.

For a family vector Y with these masses, symmetrizing with an independent copy gives

    |E exp(i theta dot Y)|^2
       <= 1-2p^2 sum_i (1-cos theta_i)
       <= exp(-4p^2 ||theta||^2/pi^2)  (theta on the torus).

The first inequality uses the ordered pairs between y0 and y0+e_i and discards all other nonnegative terms in E[1-cos(theta dot (Y-Y'))]. Conditional independence gives the product bound for the whole X_N whenever S_q>=kappa M; all other families contribute factors of modulus at most one. Averaging over the conditional tilted allocation and old tree, using (19), proves (2). In the same way, Var_t(theta dot Y)>=p^2||theta||^2, so the law of total variance gives

    Cov_t(X_N) >= c_B N I_d

as quadratic forms for all large N, uniformly on ||t||_infinity<=B. This lower bound does not require any weak CLT at the tilt.

For an integer projection with columns generating the entire target lattice, replace e_i by their projected values. The sum of 1-cos of their scalar products vanishes on the target torus only at the origin modulo 2 pi; near zero it has a positive quadratic lower bound by full row rank, and away from zero compactness supplies a uniform positive minimum. Thus the projected version of (2) and positive covariance bounds follow as well. If the projection has a proper sublattice, use that lattice rather than asserting false full-torus smoothing.

## 7. Global pressure geometry and the uniform relative saddle-point law

By (1) the pressure is the pointwise limit h^(-1) log F_N on all real t, so it is convex. Counts are bounded by N, hence the finite-N laws of X_N/h are exponentially tight. Gärtner--Ellis with finite differentiable pressure on all R^d gives the full LDP and good rate I=g^*. The derivatives in (1) and the covariance bound just proved show Hess g(t)>=c_B I_d on every compact real tilt box, for a possibly reduced positive constant. (Alternatively the strong convexity of the finite-N pressures passes to their pointwise limit.) Thus grad g is injective and locally analytically invertible. It maps onto int(dom I): any v in that interior has a ball v+epsilon B_2 contained in dom I on which the finite convex function I is bounded above, after shrinking the ball. Fenchel's inequality then yields

    g(t)-v dot t >= epsilon ||t||_2-C,

so the strictly convex function on the left has a unique minimizer, with grad g(t)=v. Conversely the gradient image is open by the inverse function theorem and lies in dom I by the supporting-hyperplane equality, hence lies in its interior. Inverse analyticity follows locally, and the global inverse is continuous. In particular compact V in the interior has compact inverse tilt set, with uniformly positive Hessian there. On the interior I is real analytic and its Hessian is the inverse Hessian of g at the corresponding tilt.

For v=x/h in such V, choose t with grad g(t)=v. Fourier inversion on the full lattice under the exponential tilt gives

    P(X_N=x) =
       exp(-t dot x) F_N(t)/(2 pi)^d
       * integral_{[-pi,pi]^d}
             exp(-i theta dot x) F_N(t+i theta)/F_N(t) dtheta.

By (2), after scaling u=sqrt(h) theta the region ||u||>h^eta contributes exponentially little for any fixed small eta>0. On ||u||<=h^eta use the global locally complex estimate (1) and the bounded analytic derivatives on the compact inverse tilt set. The exponent after the linear term cancels is

    -u^T Hess g(t) u/2
      - i D^3 g(t)[u,u,u]/(6 sqrt(h))
      + O(h^(-1)||u||^4).

The ratio of the two analytic error factors is 1+O(epsilon_N). Choose eta<1/12; Taylor expansion of the exponent correction has first cubic term and remainder O(h^(-1)(||u||^4+||u||^6)). The odd cubic integrates to zero on the symmetric ball. The remaining Gaussian-polynomial integrals are uniformly bounded by Hessian positivity, and Gaussian tails outside the ball are exponentially small. Hence the rescaled integral is (2 pi)^(d/2)/sqrt(det Hess g(t)) plus O(epsilon_N+h^(-1)). The leading factor is bounded away from zero on the compact tilt set. Finally exp(-t dot x) F_N(t)=exp(-h I(v))(1+O(epsilon_N)), giving (3). For affine beta=a/lambda<1, and in uniform the stated epsilon_N includes h^(-1), so the errors have exactly the claimed orders. This is a relative local estimate, not merely a logarithmic LDP. It implies all interior lattice points are eventually present. The same proof in the projected dimension yields its projected result.

At t=0 the exact finite mean and covariance converge to the derivatives of g, and arbitrary-order Edgeworth expansions follow as in A6 by expanding log F_N at complex perturbations of each tilt, with the full-torus smoothing (2). This also independently strengthens A101's original weak/local Gaussian and all-order cumulant conclusions. We do not count this extension as another posed problem.

## 8. Scope, evidence and next decisions

The original A101 proof's fixed finite Markov recursion, triangular cumulant induction, conditional allocation and family-span argument are mathematically sound. In particular the mean drift uses the leaf count as the only boundary mass, the top-degree exits are simply zero included vectors, and the other increments affect at most the selected vertex, its old parent and the arrival. Its covariance matrices agree with A114 and A6's independent rational/Lean checks. The present increasing-tree method is a second analytic derivation of the fluctuation structure and includes exact seed boundaries; its new substantive conclusion is global tilt control, not a repeat of Review B.

The source is Hartle--Krapivsky, arXiv:2602.01021v1, Sec. IV, with related preprint predictions checked by the existing independent reviews. The final published text (J Phys A 59 165001, DOI 10.1088/1751-8121/ae5bd7) remains inaccessible in full; the arXiv abstract and journal metadata are visible. Keep the existing final-version/current-source priority qualification. Scoped search on 2026-12-13 found the source, the classical increasing-tree generating-function method of Bergeron, Flajolet and Salvy (which motivates the general ODE approach), scalar leaf LDPs of Bryc--Minda--Sethuraman 2009, DOI 10.1239/aap/1253281066, degree-structure LDPs of Choi--Sethuraman 2013, DOI 10.1214/12-AAP854, and prior weak tree-statistic CLTs. No matching global joint-degree/leafdegree relative lattice saddle-point theorem was located. This is scoped evidence, not comprehensive literature priority clearance.

The exact EGF replay is a check of the weighted combinatorial identities, not a formalization of analytic continuation, Gibbs concentration or the saddle-point theorem. Independent reviewers should especially check the nonreal singularity exclusion for uniform attachment, parameter-uniform inverse sector, seed boundary factors, transfer coupling (16), both stationary level/drift arguments, and global gradient-image argument. A useful further mathematical target is an explicit description of dom I and its boundary asymptotics; the present theorem handles its entire interior without needing that description. No moving-cutoff or uniform delta->-1 conclusion is made.
