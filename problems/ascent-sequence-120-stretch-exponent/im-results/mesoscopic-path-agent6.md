# Uniform mesoscopic drift matching and a full record-path large-deviation principle for 120 avoidance

Agent 6, 2026-12-03. New analytic companion candidate; independent review and scoped companion priority pending. No new original-problem count. Extends [critical-window-agent6.md](critical-window-agent6.md), exact blob `fb992429c8567b83e0eccce970d5af83eae75e53`, and the sharp segment/marked constant proofs there pinned (`4fbdbee2da56ca8a598b9222311f435efc0091e6`, `a52de0ade2fbaadd9ba7a9511b48821366692473`). In particular, the matching below is a genuinely simultaneous limit, not a substitution of a diverging argument into a finite-parameter theorem.

## 1. Notation and main results

Fix y>0, let u solve y=u^3(u+1)(u+2)^2/[1+u(u+2)^2], and set
    T=1/[1+u(u+2)^2], x_*=u^2(u+2)^2,
    kappa=u(u+2)^2/[(u+1)^2(u+3)], D=kappa(3u+2)/[4(u+1)^2],
    B=kappa/3, S=n^(1/3)(log n)^(2/3), Q=n^(2/3)(log n)^(1/3).
Let Z_n(U,V) be the maximum/ascent-marked count of ordinary 120-avoiding ascent sequences. A record block has length ell, resource k (increment of maximum minus one), j internal tail ascents, and surplus increment d=j-k; a step at h is legal iff k<=h. The initial zeros have height zero. At fixed y, define lambda=log(V/x_*). The critical tilted block weight is b_lambda=b_0 exp[-m(lambda)ell+lambda d] with critical radius T_lambda=T exp[-m(lambda)], analytic m near zero, m(0)=m'(0)=0, m''(0)=2D>0. Here b_0=y T^ell (y/x_*)^k x_*^j. For lambda>0, T_lambda is the true fixed-mark radius. Write v=m'(lambda), so v~2D lambda near zero.

**Theorem A (full simultaneous positive mesoscopic matching).** Let lambda_n>0 tend to zero and v_n=m'(lambda_n). Suppose
    nv_n^3/log(1/v_n) -> infinity.
Write L_n=log(1/v_n), R_n=log(nv_n), H_n=v_n^(-2)L_n. Then, along all integers n,
    -log(T_(lambda_n)^n Z_n(y/(x_* exp(lambda_n)),x_* exp(lambda_n)))
       ~ (kappa/(4v_n)) [R_n^2 - (log H_n)^2].                    (1)
The bracket is eventually positive. The hypothesis is equivalent to lambda_n/(log n/n)^(1/3)->infinity under lambda_n->0. For v_n=n^(-gamma+o(1)), 0<gamma<1/3, this gives
    loss ~ (kappa/(4v_n))(1-2gamma-3gamma^2)(log n)^2.            (2)
If alpha_n=lambda_n/(S/Q)->infinity with log(alpha_n)=o(log n), (1) becomes
    loss ~ (kappa/v_n) log n log(alpha_n).
This is precisely the matching of the positive tail of the finite-window scaling function, now with a uniform proof of the simultaneous limit in that regime. For general alpha_n->infinity (1), rather than naive extrapolation of the finite-window tail, is the appropriate expression.

Let (t_i,h_i) be the record endpoints, including (0,0), the endpoint of initial zeros, and the final length n. Under the normalized marked law in Theorem A, for every fixed epsilon>0,
    P(max_i |h_i-v_n t_i| > epsilon nv_n) <= exp[-c_epsilon n v_n^2]
for all sufficiently large n, with some c_epsilon>0. Thus the piecewise-linear record height divided by nv_n converges uniformly in probability to t on [0,1]. Both maximum and final record surplus are asymptotic to nv_n.

**Theorem B (full finite-window record-path LDP).** Let alpha_n->alpha in R, lambda_n=alpha_n S/Q, V_n=x_*exp(lambda_n), U_n=y/V_n. Define g_n on [0,1] by piecewise-linear interpolation of (t_i/n,h_i/Q), including the initial zero interval. Under the normalized marked law, g_n satisfies an LDP in C([0,1]) with the uniform norm, speed S, and good rate
    J_alpha(g) = integral_0^1 [ B/g(t) + g'(t)^2/(4D)]dt
                    - alpha g(1) - Phi(alpha),                 (3)
where g is nonnegative, absolutely continuous with g(0)=0 and g' in L^2; the integral has 1/0=+infinity. Otherwise the rate is +infinity. Here Phi is the variational minimum in the preceding manuscript. Consequently g_n concentrates exponentially in the uniform topology on the unique optimizing profile from that manuscript. Its joint maximum/final-height LDP is also an immediate contraction of (3).

Both path assertions concern record endpoints and their linear interpolation. Within a long record block the actual surplus may initially fall by k=Theta(h), so no claim of uniform convergence of the microscopic word-height process is made.

## 2. Uniform block estimates

We recall the precise inputs and show their uniformity in the drifting saddle, the essential new feature. At each critical tilt sufficiently close to zero the total block mass P_lambda=sum b_lambda remains uniformly below one; the critical length tail is O(N^(-1/2)) uniformly. Both statements follow from the positive quadratic grammar and its factorized discriminant, with all node probabilities positive in a compact neighborhood. Critical weights at a further tilt theta are exactly
    b_(lambda+theta)=b_lambda exp[-(m(lambda+theta)-m(lambda))ell+theta d].
For R=k or j, the critical derivative ratio for R tends to kappa as lambda->0. Given 0<b<kappa/2, choose kappa_0 between 2b and kappa. There exists a small fixed a>0 for which the additional weights b_lambda exp(a kappa_0 ell-a R) are summable uniformly near the critical saddle. Indeed decreasing the resource mark by exp(-a) raises the critical length radius by log factor kappa_R a+O(a^2), strictly larger than kappa_0 a on a sufficiently small compact neighborhood. This uses the positive-root formula at a strictly subcritical point, not just formal differentiation.

For some h_0,p<1, with p>0, all H>=h_0 and all sufficiently small |lambda| obey
    sum_(R<=H) b_lambda exp(b log H/H * ell) <= p.
To see this split ell at H^eta and L_0 H with 1/kappa_0<L_0<1/(2b) and 2b L_0<eta<1. The first contribution is <=P_lambda+o(1), the middle O(H^(b L_0-eta/2)), and the last exponentially small by the resource tilt, uniformly. In this display h_0 is a positive finite constant chosen large, not less than one; p is the constant less than one.

Fix D_1>D. Uniformly for lambda,theta sufficiently small, Taylor's theorem gives m(lambda+theta)-m(lambda)<=m'(lambda)theta+D_1 theta^2. Consequently
    sum_(R<=H) b_lambda exp[(b log H/H - v theta -D_1 theta^2)ell+theta d] <= p,  (4)
where v=m'(lambda). This holds for either resource and either sign of theta. All constants can be fixed independently of the sequence lambda_n.

We also use two lower estimates. At the tilted critical point, normalize the six positive tree node weights by root factors as in the pinned segment proof. The resulting probabilities have mean arity one, mean drift per node = v times mean total length per node, and resource ratio kappa_k(lambda)->kappa. Uniformly on the compact neighborhood, broad blocks of length ell in (1±epsilon)ell_0 have total b_lambda mass >=c_epsilon ell_0^(-1/2), with d=v ell+O(sqrt(ell_0)) and k<=kappa_k(lambda)ell+O(sqrt(ell_0)). For exact large integer length ell and integer drift within 1 of v ell, there are blocks of mass >=c ell^(-4), with k<=kappa_k(lambda)ell+O(1). The constants are uniform. These follow from four free counts varying over sqrt(N) intervals, the leaf/binary arity constraint and cyclic lemma factor 1/N, and the negative-binomial length factor; in the exact case exchange the two leaf types to fix drift and prescribe the remaining negative-binomial length. The detailed Stirling proof is in Section 2 of the preceding manuscript and its exact pinned input. It applies without altering probabilities at each lambda because all six remain bounded away from zero and all first derivatives and the mean length remain in a compact strictly positive range.

Finally, at the zero-drift saddle, for any target H->infinity, the forward staircase from a fixed binary seed gives an exact terminal height h_*=H(1+o(1)), h_*<=H, length O(H^(3/2)/sqrt(log H)), and total weight >=exp[-C sqrt(H log H)]. This is the deterministic endpoint staircase of sizes floor(i^2 log i/8), drifts floor(i log i), stopped at the last height <=H. Its lower estimate uses only polynomial mass at an exact length per step, so no length approximation of the final n is required.

## 3. Proof of Theorem A: upper bound

Suppress n subscripts; L=log(1/v)->infinity. Put delta=log(nv^3/L)->infinity, so R=log(nv)=2L+log L+delta. Choose
    f=min(delta^(1/4),L^(1/4)), H_c=v^(-2)L f.
Then f->infinity, log f=o(delta), f^(3/2)=o(delta), H_c/(nv)=f exp(-delta)->0. Let
    A=(R^2-(2L+log L)^2)/v = delta(4L+2log L+delta)/v.
Replacing log H_n=2L+log L by log H_c changes A by o(A). Also nv^2/A -> infinity, since this ratio is L exp(delta)/[delta(4L+2log L+delta)]. These elementary comparisons hold even when delta grows very slowly or much faster than L.

Fix c in (0,kappa/4) and choose b between 2c and kappa/2. Define
    F(h)=c/v [(log(h+H_c))^2-(log H_c)^2], h>=0.
It is nonnegative, increasing and concave for large n. At h, theta=F'(h)=(2c/v)log(h+H_c)/(h+H_c). Uniformly for h>=0, theta/v=O(1/f)=o(1) because log x/x decreases for x>e. Hence
    v theta+D_1 theta^2 <= b log(h+H_c)/(h+H_c).
For a legal step h->h+d the concavity inequality gives F(h+d)-F(h)<=theta d. Relax the cap k<=h to k<=h+H_c and apply (4). The weighted row sum of b_lambda exp(F(h+d)-F(h)) is <=p<1. Summing over any number of steps gives the geometric bound 1/(1-p), and summing initial zero lengths with T_lambda^r is uniformly finite. Since F(0)=0, total normalized mass of paths of length n with final height >=(1-epsilon)nv is <=C exp[-F((1-epsilon)nv)]. For fixed epsilon in (0,1),
    F((1-epsilon)nv) = (c+o(1)) A.
Indeed the upper logarithm equals R+O(1), and the lower logarithm is 2L+log L+log f; both errors are negligible relative to delta(4L+2log L+delta).

To bound final height smaller than (1-epsilon)nv, choose theta=-epsilon v/(2D_1) and sum at the critical tilt lambda+theta, which is allowed even if negative. For path block length n-r and final height h, the change back to b_lambda contributes
    exp[(m(lambda+theta)-m(lambda))(n-r)-theta h]
       <= exp[-epsilon^2 v^2 n/(4D_1) + O(v^2 r)].
The initial zeros absorb the factor exp(O(v^2 r)) in a convergent geometric sum. Thus the small-height mass is <=C exp[-epsilon^2 nv^2/(4D_1)]=exp[-omega(A)]. Taking c up to kappa/4 proves the desired liminf for the negative log loss. No fixed-positive-drift estimate with uncontrolled constants was used.

## 4. Proof of Theorem A: matching lower bound and path concentration

Use the zero-drift staircase to reach h_*=H_c(1+o(1)). Its length n_*=O(v^(-3)L f^(3/2))=o(n). Converting its mass to b_lambda multiplies by exp[-m(lambda)n_*+lambda h_*] including the initial-zero factor; since m(lambda)=O(v^2), the cost is at most
    O(sqrt(H_c log H_c)+v^2 n_*)=O(v^(-1)L f^(3/2))=o(A).
If the staircase consists of several choices, they all have the same exact length and height by construction.

Fix a small eta>0 and then epsilon>0 much smaller than eta. At any h>=h_* let ell_0=(1-eta)h/kappa. The broad estimate supplies blocks with ell in [(1-epsilon)ell_0,(1+epsilon)ell_0], of mass at least c_epsilon' h^(-1/2). Uniformly over these blocks,
    k<=h,  (1-epsilon)v ell<=d<=(1+epsilon)v ell
for all sufficiently large n (shrink the initial broad margin if needed). The resource bound uses kappa_k(lambda)->kappa and sqrt(h)/h=o(1); the drift bound uses v sqrt(h)>=v sqrt(h_*)~sqrt(L f)->infinity. All such steps are legal and increase the height by a factor at least
    R_-=1+v(1-epsilon)^2(1-eta)/kappa.
Proceed adaptively: at each current h and remaining length, take a broad block whenever the remaining length is at least (1+epsilon)ell_0. Otherwise finish with a single exact-length repair of the remaining integer length r. For r>=a fixed ell_min, prescribe drift nearest v r; the exact estimate gives k<=kappa_k(lambda)r+O(1)<=h by the fixed margins and mass >=c r^(-4). For 0<r<ell_min take a block with k=j=0 and the required length, of uniformly positive mass (the empty tail for length one, otherwise a constant tail on a two-letter alphabet). If r=0 no repair is needed. This yields exactly length n on every branch.

Along every adaptive broad sequence, height increases, and final broad height is at most h_*+(1+epsilon)vn=O(vn). Write a_-=log R_-. For consecutive heights, log h_(i+1)-log h_i>=a_->0, and therefore
    sum_i log h_i <= [(log h_last)^2-(log h_*)^2]/(2a_-),
where the sum is over pre-step heights; integrate the increasing function t over each log-height interval. The number of broad steps is O(delta/v). Thus the negative log of the product of the lower conditional broad masses is at most
    [(log(Cnv))^2-(log h_*)^2]/(4a_-)+O(delta/v)
      <= (kappa/[4(1-epsilon)^2(1-eta)]+o(1)) A.
The final exact repair costs O(log n)=o(A). Multiplication of conditional masses is justified even with different stopping times: normalize the allowed block weights at each adaptive step to a probability distribution, including the repair; the deterministic rule terminates on every branch, and the resulting path weight equals its sampling probability times the product of the conditional masses. Distinct outcomes are distinct record decompositions. A uniform lower product bound thus gives the same lower bound on total mass. Adding the negligible staircase cost, letting eta and epsilon tend to zero after n, proves (1).

The hypothesis equivalence follows as follows. If nv^3/log(1/v)->infinity but nv^3/log n is bounded along a subsequence, then v<=O((log n/n)^(1/3)), hence L>= (log n-log log n-O(1))/3 and nv^3/L is bounded there, a contradiction. Conversely nv^3/log n->infinity implies v eventually >=n^(-1/3), so L<=log n/3 and nv^3/L->infinity. Since v~2D lambda, this is equivalent to the claimed mark scale. Formula (2) follows by dividing the squared logarithms by (log n)^2. If log(alpha_n)=o(log n), then delta=3log(alpha_n)+O(1), L~(log n)/3, R~2(log n)/3, so A~4 log n log(alpha_n)/v, giving the matching limit.

For the path bound mark any record endpoint of length t and height h. On its prefix, tilt by theta=sign(h-vt) epsilon v/(2D_1). The weight change back is
    exp[(m(lambda+theta)-m(lambda))(t-r)-theta h]
       <= exp[-epsilon^2 nv^2/(4D_1)+O(v^2 r)]
when |h-vt|>=epsilon nv, since t<=n. Sum prefix and suffix block strings geometrically at the respective critical points, including initial zeros. This union over every possible split counts each offending path at least once and needs no independence. Endpoints in the initial zero interval have the same bound from the geometric zero tail (r>=epsilon n). The unnormalized offending mass is exponentially small at speed nv^2. Divide by the total mass from (1), whose negative log is O(A)=o(nv^2). This proves the claimed exponential concentration and the uniform interpolation statement.

## 5. Proof of Theorem B: exponential tightness

Here lambda_n=alpha_n S/Q, and at the zero-drift saddle the unnormalized weight is T^r product b_0 times exp(alpha_n S h_final/Q). The total mass has negative log S(Phi(alpha)+o(1)) by the preceding manuscript. For upper estimates we can work unnormalized and divide at the end. Write A_0=sup_n |alpha_n| over all sufficiently large n.

First, the maximum H/Q is exponentially tight by the arbitrary-energy bound in the preceding manuscript (or use a first-hit tilt theta=L_0 Q/n, then send H/Q->infinity with fixed L_0>A_0). On H<=M Q, the terminal exponential factor is at most exp(A_0 M S). For each fixed delta>0 the unnormalized mass of paths with H<=M Q and any block of length >=delta n is bounded by
    C exp[A_0 M S - a kappa_0 delta n+a M Q]
using the uniform resource tilt of Section 2, k<=M Q, and summing the prefix and suffix strings geometrically. Initial zero lengths >=delta n similarly have mass O(exp(A_0 M S-c delta n)). Both bounds are superexponential at speed S.

For any fixed epsilon,delta>0, on the complementary event every block duration, including the initial zero duration, is <=delta. If the interpolation has an oscillation >epsilon between two times distance <=delta apart, there are two record endpoints with distance in time <=3delta and height difference >epsilon Q: take the enclosing endpoints, since interpolated values lie between the endpoint values. Use theta=±epsilon Q/(6D_1 delta n) to tilt the intervening string according to the sign of the increment. For n large theta is small, and m(theta)<=D_1 theta^2. Its weight change back is bounded by exp[-epsilon^2 S/(12D_1 delta)]. The initial zeros contribute no drift; the same bound holds if one endpoint is before the first block, since the total intervening block length is still <=3delta n. Sum all possible prefix, intervening and suffix strings geometrically (uniform critical total mass <1); counting multiple marked splits only increases the bound. Therefore
    limsup (1/S) log mass{H<=M Q, modulus(g_n,delta)>epsilon}
       <= A_0 M-epsilon^2/(12D_1 delta).
After normalization, for every target exponential rate choose M large using the maximum bound, then delta sufficiently small. This implies exponential tightness in C([0,1]) by the following explicit compactness argument. For a prescribed rate C_0 choose M so the maximum tail has limsup rate < -C_0-1. Choose decreasing delta_j->0 for modulus thresholds 1/j with rates <-C_0-j-1 on H<=M Q. For each j, the bound holds for all n beyond some N_j; reduce delta_j if needed to ensure the modulus bound deterministically for the finitely many paths at n<N_j (each is continuous). Thus the intersection of maximum bound and all modulus constraints is compact by Arzela-Ascoli, and its complement has rate at most -C_0 by the summable union bound. This establishes tightness without assuming a functional CLT.

## 6. Proof of Theorem B: local upper bound

Fix a nonnegative continuous path g with g(0)=0 and a fixed partition 0=s_0<s_1<...<s_m=1. Write a_i=s_i-s_(i-1), d_i=g(s_i)-g(s_(i-1)), G_i=max_[s_(i-1),s_i] g. Consider a uniform epsilon-neighborhood of g. It bounds H by a fixed M Q; by Section 5 the contribution of any block duration >delta (including zeros) is superexponential for fixed delta>0. Take delta below half the smallest a_i. Cut each surviving path at the first record endpoint at or after s_i n (at the last cut exactly n). The starting point is the initial zero endpoint, within delta n of time zero. Consecutive cuts give disjoint block strings with lengths L_i/n=a_i+O(delta), increments D_i/Q=d_i+O(epsilon+omega_g(delta)), and every starting height in string i is <=Q(G_i+epsilon+omega_g(delta)). Enlarge this to H_i=Q(G_i+2epsilon+omega_g(delta)), at least h_0 for n sufficiently large. Use constant tilt theta_i=(Q/n) d_i/(2D_1 a_i) in (4) at lambda=0 with R=k, cap H_i. The total weighted mass for each string after the exponential factor in (4) is at most a geometric constant; initial zeros sum with T^r. Removing the tilts on the constrained set costs at least the exponent
    sum_i [ (b log H_i/H_i-D_1 theta_i^2)L_i+theta_i D_i ],
and the terminal mark costs at most alpha g(1) S+O(epsilon S)+o(S) in the opposite direction. Since Q^2=nS and log Q/log n->2/3, take n->infinity, then delta->0, then epsilon->0, to get local unnormalized negative-log lower bound
    sum_i [ (2b/3) a_i/G_i + d_i^2/(4D_1 a_i) ] - alpha g(1).
A zero G_i gives +infinity by keeping epsilon positive until after the n limit. Send b up to kappa/2 and D_1 down to D.

Use nested dyadic partitions with mesh tending to zero. The reciprocal-height sums are lower sums for B/g, increasing to its extended Lebesgue integral: pointwise, the local maximum tends to g(t) by continuity, including at zeros. The kinetic sums increase under refinement by Cauchy-Schwarz, with limit integral g'^2 when g is absolutely continuous with L^2 derivative; otherwise their supremum is infinite. For the latter assertion, if bounded, the piecewise-linear interpolants have bounded H^1 norm and converge uniformly to g, so a weakly convergent subsequence of derivatives identifies an L^2 weak derivative of g, and its norm is bounded by the liminf. For the former, the dyadic interval averages of g' converge in L^2 to g' by density of continuous functions, giving equality. Paths with g(0) nonzero or negative somewhere have zero mass in sufficiently small neighborhoods. This proves the local upper bound with action (3) after normalization.

For a closed set, intersect with the compact set of Section 5 and take a finite cover by such neighborhoods, with rates within an arbitrary tolerance of the infimum (or any prescribed finite rate if the infimum is infinite). The finite union does not change exponential speed; then send the tightness rate to infinity. This gives the full closed-set upper bound.

## 7. Proof of Theorem B: local lower bound and goodness

Fix any path g of finite action and any open uniform neighborhood. To avoid possible interior zero heights, first replace g by g_eta(t)=g(t)+eta t^(2/3)(1-t)^(2/3). This keeps the endpoints, converges uniformly and in H^1, and its reciprocal-height integral converges to that of g by domination, since g_eta>=g. Thus it suffices to approximate paths positive on (0,1), with arbitrarily small extra action.

For such a fixed positive-interior path, cut off an initial time epsilon and, if g(1)=0, a terminal time epsilon. Use a forward zero-drift staircase reaching g(epsilon)Q(1+o(1)) from the fixed seed. If needed, use a reverse staircase from g(1-epsilon)Q(1+o(1)) to the fixed seed; its legality is exactly j<=h' and the negative drift is prescribed. Their lengths as fractions of n are O(g(epsilon)^(3/2)) and O(g(1-epsilon)^(3/2)), respectively, and their costs divided by S are O(sqrt(g(epsilon))) and O(sqrt(g(1-epsilon))). These all vanish as epsilon->0. When g(1)>0 omit the terminal staircase. The fixed seed and its length/weight are negligible. Each staircase is monotone in record height and stays in the corresponding small-height interval.

Reparameterize the remaining positive central path affinely to occupy the exact remaining integer length (the affine factor tends to one as epsilon->0). Its reciprocal and kinetic integrals converge to those of the original path because the removed end integrals tend to zero, and because time rescaling multiplies them by the factor and its reciprocal, respectively. Approximate the central path by a fixed sufficiently fine partition and prescribe integer endpoint heights (using the exact staircase endpoint heights at the joins), and integer segment lengths summing to the exact remaining length. Each segment has min endpoint height g_0 Q(1+o(1)) with g_0>0, length a_0 n(1+o(1)), and prescribed displacement d_0 Q+o(Q). Apply the exact-length/exact-drift segment lemma from the preceding manuscript: mass at least
    exp[-S(kappa a_0/(3g_0)+d_0^2/(4D a_0)+o(1))]
in the iterated margin sense, with uniform o(Q) deviation of record endpoints from the segment's straight line. The proof uses broad blocks and exact residual repairs; each block duration is O(Q/n), and interpolation inherits the same closeness. The kinetic sum is no greater than the central path's integral by Cauchy-Schwarz; the reciprocal-height upper sums using min endpoint height converge to its integral by uniform continuity and strict positivity on the compact central interval. Consequently the selected paths belong to the desired open neighborhood for sufficiently fine partition, small epsilon,eta and then large n, and their unnormalized negative log rate is at most the action minus alpha g(1) plus an arbitrarily small error. Distinct concatenations are distinct record decompositions, so segment masses multiply. This proves the open-set lower bound after normalization.

Finally the action minus alpha g(1) has compact sublevels: |g(1)|<=||g'||_2 and the quadratic kinetic term controls ||g'||_2^2 up to a constant by completing a square. Thus sublevels are uniformly bounded and equicontinuous, and closed under uniform convergence by weak H^1 compactness and Fatou's lemma for the reciprocal term. The rate is good and nonnegative after subtracting its minimum. The unique minimizing singular ODE profile proved previously therefore has a strictly positive rate gap outside every fixed uniform neighborhood. The LDP yields exponential concentration there. The maximum and endpoint map is continuous in the uniform norm, giving the joint LDP with the constrained variational minimum already explicitly evaluated.

## 8. Scope and remaining questions

The two new theorems use only the analytic grammar, uniform critical block estimates and exact-length constructions. No finite census, numerical fit, or unproved local limit theorem is used. Theorem A closes the entire vanishing positive-drift gap between bounded finite-window marks and fixed positive marks at the leading logarithmic-loss level. On the strict side, if lambda_n<0 and |lambda_n|/(S/Q)->infinity while lambda_n->0, the leading loss is K(y)S by monotonic sandwich: each fixed negative finite-window parameter gives an upper mass bound; a fixed negative mark gives a lower mass bound; send the finite-window parameter to -infinity. This does not yet resolve the mesoscopic final-height scale or subleading correction on that side. Theorem B supplies path-level rather than only two-dimensional large deviations, but not Gaussian fluctuations or a microscopic-height LDP. These companion theorems await independent mathematical review and scoped later-literature priority. No additional original-problem count.
