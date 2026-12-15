# Independent unrestricted half-area switch-cycle proof and integer max-plus certificate — A38

**Mathematical ACCEPT**, source MATCH and scoped priority CLEAR for the exact unrestricted global optimum in [MO277067](https://mathoverflow.net/questions/277067/is-the-circle-in-the-square-best-at-avoiding-random-lines), 2026-12-15. Reviewed the same frozen A102 analytic revision as A24 and A137: [unrestricted proof efb1c75](https://github.com/FlareZ123/sniper/blob/efb1c756a301bb1787c194cae57bd3c7376124ff/problems/square-random-lines-largest-cell/im-results/unrestricted-switch-cycle-agent102.md), blob b69f23fa16f775cbe9427f6ce8d21ba032b3bdae; [symmetric family 398509f](https://github.com/FlareZ123/sniper/blob/398509f2e5b9f44b4cee359c6b0ad524006831cd/problems/square-random-lines-largest-cell/im-results/symmetric-fixed-area-optimum-agent102.md), blob 8ddf09feef56ca7657e0c403d3dd834ce5d085ed. The current A102 manuscript has a later appended corrected C++ local replay, not needed by my proof. A24's exact flow certificate and A137's area-uniform comparison are independent. Concurrent A16's integer max-plus proof also corroborates the result; my separately developed min/max-bin refinement does not depend on any of their numerical checks. I accept the half-area original only, not the unreviewed entire area-band or all-area companion claims.

**Theorem.** For a compact convex half-area subset of the unit square, the maximum miss probability for a uniformly chosen distinct side pair and independently uniform endpoint on each side is attained by exactly one body, invariant under all square symmetries. It has the explicit matched parabolic/corner support described below, and miss probability approximately 0.3458650203. This answers the original supremum question and strictly improves on the circle. The proof uses a finite exhaustive exact rational/integer certificate, not a heuristic grid. Eight strict Lean declarations verify discrete/algebraic ingredients; the real geometry and the full interval computation are not Lean formalized.

## 1. Exact geometry and actions, independent reconstruction

For the proof use P=12p, A=2(1-area(K)), twice A102's normalization. For strictly interior K of area half, the square center is strictly inside K by separation and the half-square area bound. The eight corner half-charts have gap h_e(s)=min_K(y+s x), 0<=s<=1, Lipschitz concave nondecreasing. Axial h_e(0)>0 and diagonal h_e(1)<1 imply a unique switch t_e in (0,1) of h_e(s)=s. The ratio h_e(s)/s strictly decreases, since the intercept is positive. Each chart's axial and diagonal gaps are shared with its neighbor, yielding an alternating cycle of four opposite-side and four adjacent-side action pairs.

For a corner and slope s, the adjacent-side offset z in [0,s] transforms to endpoint coordinates (z/s,z), with absolute Jacobian z/s^2; the opposite-side offset z in [s,1] transforms to (z,z-s), Jacobian 1. Accounting for the six equiprobable unordered side pairs, 6p=sum_e integral G_s(h_e), G_s(z)=z^2/(2s^2) for z<=s, 1/2+z-s for z>=s. At fixed slope the two supporting offsets delimit missing chords, so no additional density factor. For angular gap d=h_e(s)/sqrt(1+s^2), theta=atan s, the exact identity
    integral(d^2-d_theta'^2)dtheta = [s*h_e(s)^2/(1+s^2)]_0^1 - integral h_e'^2 ds
follows by differentiating. Mixed-area bilinearity and the square's unit axial atoms give
    1-area(K)=sum_axes h(0)+(1/2)sum_e integral h_e'^2-(1/2)sum_diags h(1)^2.
This remains valid for Lipschitz support functions by weak differentiation and periodic smoothing, so no differentiability of a competitor is presumed.

Fix multiplier lambda>=4; put nu=sqrt(1/4-1/lambda), T(t)=tanh(nu log(1/t)), V(t)=sqrt(t)/cosh(nu log(1/t)). I independently obtained the following relaxed two-arc actions using the butterfly area identity; the support formulas above give the same result and make the nonsmooth extension immediate.

For opposite-side switch endpoints u,v, use signed support f on [-v,u], f(-v)=0,f(u)=u, and the same corner-gap conversion f(s)-s on negative slopes. The two probability terms (in P normalization) give u+v-u^2+2 integral f. The two deficit terms (in A normalization) give v+integral f'^2, since the axial gap cancels the seam derivative cross term. The strict Dirichlet maximization of 2 integral f-lambda integral f'^2 has parabola f=linear chord+(s+v)(u-s)/(2lambda). Substitution gives
    S_raw(u,v)=(1-3lambda/4)(u+v)+uv-lambda(u-v)^2/[4(u+v)]+(u+v)^3/(12lambda).
For adjacent-side switches u,v, concatenate the second support chart by h(s)=s*h_other(1/s), on s in [u,1/v], endpoints u and 1. The derivative-energy conversion uses (h-sh')^2/s^2=h'^2-(h^2/s)'; the common diagonal gap cancels. Set x=log s, F=h/sqrt(s). The action becomes lambda(u+v)/2-lambda integral(F'^2+nu^2 F^2), over x in [log u,-log v] with endpoint values sqrt(u),sqrt(v). Solve F''=nu^2 F. On each half the energy with central value z is nu*u*T(u)+(nu/T(u))(z-V(u))^2, or its v analogue. Minimizing over z gives
    C_raw(u,v)=lambda(u+v)/2-lambda*nu[uT(u)+vT(v)]
            -lambda*kappa(u,v)[V(u)-V(v)]^2,
    kappa(u,v)=nu/[T(u)+T(v)].
The limit at nu=0 is kappa=1/(-log(uv)); only interior switches are needed, and endpoint limiting inequalities are used for coverage. Both relaxed actions have unique maximizers (fixed endpoints, strict negative derivative energy). The other convexity constraints can safely be dropped for an upper bound.

Transfer the linear term lambda(u+v)/2 from every adjacent action to every opposite action: set S=S_raw+lambda(u+v)/2 and C=C_raw-lambda(u+v)/2. Each vertex occurs once in each edge color, so the total is unchanged. The shifted S equals (1-lambda/4)(u+v)+uv-lambda(u-v)^2/[4(u+v)]+(u+v)^3/(12lambda), and shifted C=-lambda*nu[uT(u)+vT(v)]-lambda*kappa(u,v)[V(u)-V(v)]^2. Subtracting each shifted action from the average of its diagonal actions yields the exact pair penalties. This transfer was implicit in the first checkpoint f2d111f8; here it is explicit. Equation (1), the certificate, its hashes, and the theorem are unchanged. With
    phi(t)=(1-lambda/4)t+t^2/2+t^3/(3lambda)-lambda*nu*t*T(t)
    c(u,v)=1/2+lambda/[4(u+v)]+(u+v)/(4lambda),
the central bound at A=1 is
    P(K)<=lambda+sum_i phi(t_i)
                 -sum_adj lambda*kappa(t_i,t_j)[V(t_i)-V(t_j)]^2
                 -sum_opp c(t_i,t_j)(t_i-t_j)^2.          (1)
For A other than 1 replace the first lambda by lambda*A. This is exactly twice the A102 switch-cycle inequality. The two action formulas and seam calculation check the signs, factors and all boundary terms, not merely the stationary equations.

## 2. A different exhaustive exterior certificate

The independent code [chord_global38.py](../sims/chord_global38.py), exact blob d5f429c44344aadb29b8594245a1193d9faadbd3, uses a min/max-bin dynamic program rather than the A102 tangent-flow branch-and-bound or A24 fixed-point flow-dual computation. It covers the whole continuous eight-dimensional domain outside the smaller local cube [L,H]^8, L=183/1000, H=212/1000. Threshold R=4.1503796 in P=12p normalization.

Differentiation gives
    phi'=(t-lambda*nu*T)(1+t/lambda+nu*T);
    phi''=1+2t/lambda+lambda*nu^2(1-T^2)(1+2nu*T)/t>0;
    V'=V/t*(1/2+nu*T)>0;
    V''=V/t^2*(-1/4+nu^2(2T^2-1))<0.
Thus on each closed bin I_i=[i/n,(i+1)/n], phi(t) is bounded above by max of endpoint values, and V is monotone. On each bin-pair, the squared separation is bounded below by the squared distance between the corresponding V intervals (zero if overlap), and kappa bounded below by nu/(T(left_i)+T(left_j)); for lambda=4 use the exact log limit, zero if an endpoint is zero. For opposite edges c is bounded below by 1/2+lambda/[4(right_i+right_j)]+(left_i+left_j)/(4lambda). Each edge upper value is half of the two vertex phi bounds minus its lower penalty, rounded upward to units of 10^-12. Sum the eight edge bounds plus lambda. These inequalities are uniform for every continuous vector in those bins, including bin boundaries.

For each pair i<=j, restrict all coordinates to bins i..j and require both extremal bins be used. The colored cycle is vertex-transitive (even rotations and reflection swapping the two ends of an adjacent edge preserve the alternating types), so fix vertex 0 in bin i. State p[b,k] records the maximum weight of a partial alternating walk ending at bin k, with flag b recording whether j has occurred. Initialize p[0,i]=0 and other states infeasible. Seven max-plus steps, alternating the two pair matrices and updating the flag at j, followed by closure to i with the eighth edge, give the exact maximum over every discrete cycle in that min/max class. For i=j use the single cycle. This is an upper bound, not a discretized optimization over bodies. Each entry has absolute value <10^15; seven additions and closure cannot overflow signed int64 even with the -10^18 infeasible sentinel. Valid states lie within +/-8*10^15, sentinel descendants below -9.9*10^17. Code asserts the entry and final valid ranges.

Start with all min/max classes at n=100, except those contained entirely in [L,H]^8. Try a fixed list of 26 exact rational multipliers lambda>=4; discard a class only if one rigorous upper bound is strictly <R. Refine both extremal bins of every remaining class into four subbins, thus covering every residual continuous vector. The same procedure at n=400 and n=1600 is exhaustive: every class is local or strictly pruned; no unresolved class is accepted. No approximate choice of multiplier or sampled body is used.

All transcendental intervals use exact integers on a 10^24 grid with outward rounding. Addition/subtraction exact, multiplication/division extremal endpoint rational floor/ceil, square root integer isqrt. Normalize -log(u) by powers of 2 into [1,2], sum 32 positive atanh-series terms with tail <=2(1/3)^65/[65(1-1/9)]; exp(z) for 0<=z<=3 sums degrees 0..50, tail <=3^51/(51!)/(1-3/52). Tanh and cosh via exp and inverse. All true values are enclosed, including nu=0 and the limiting bin u=0. NumPy performs only int64 add/max operations with the proven bounds. Floats occur only in diagnostic printouts. Local exact-source execution:
    PASS: exact symmetric area bracket, P*=12p in 4.150380072828539 4.150380428682218
    PASS: 180 exact local weighted-cycle margins; squared margin > 0.4508688701409083
    PASS: symmetric envelope endpoint and boundary derivative checks
    den 100 tested 5047 local 3 unresolved 72
    den 400 tested 1136 local 16 unresolved 60
    den 1600 tested 867 local 93 unresolved 0
    PASS: every nonlocal min/max class strictly below symmetric lower bound
(The decimal bracket/margin displays are rounded; all assertions use rational intervals.) The independent exterior result discharges the numerical condition in A102's analytic proof without assuming the author's C++ checker or CI success.

## 3. Local cube, matching family and exact scalar bracket

Let every t_i lie in [L,H] and m their mean. For each lambda in [4,5.8], a lower adjacent conductance is
    a=lambda*nu/(2*T(L))*V'(H)^2
(with continuous nu=0 interpretation), and lower opposite conductance b=1/2+lambda/(8H)+L/(2lambda). Let C upper-bound phi''/2 there. By the 4-cell alternating weighted cycle spectral gap gamma=a+b-sqrt(a^2+b^2), the summed pair penalties dominate gamma sum_i(t_i-m)^2. For a direct proof, split the four even and four odd values into mean and zero-mean parts. The zero-mean cross map y_j -> a*y_j+b*y_(j-1) has squared norm at most a^2+b^2, since sum y_j*y_(j-1)=-(y_0+y_2)^2; the other nonconstant mean mode has eigenvalue 2(a+b). Cauchy-Schwarz proves the asserted gap. Taylor and sum(t_i-m)=0 give sum phi(t_i)<=8phi(m)+C sum(t_i-m)^2.

The code's 180 lambda intervals of length 1/100 cover [4,5.8]. Lower-bound a using lower lambda, monotonic nu/tanh(nu log(1/L)), and interval lower V'(H). Upper-bound C using upper t/lambda, lower t, the identity lambda*nu^2=lambda/4-1 and lower lambda*(nu*T(H))^2. The exact inequalities a+b>C and 2ab-2C(a+b)+C^2>0 imply gamma>C. Therefore (1) is bounded above by lambda+8phi(m), strictly if the switch vector is nonconstant.

Select lambda so m/lambda=nu*tanh(nu log(1/m)). The left is strictly decreasing with lambda, right strictly increasing; at lambda=4 the right is zero, at 5.8 the right exceeds the left even for m=H (the last exact check in local_certificate). Thus one such lambda belongs to the tested interval for every m. The matched symmetric family has
    q=1/lambda, t=m, u=(t+q*t^2)/2, v=V(t);
    h(s)=u+s/2-q*s^2/2 for s<=t,
         v*sqrt(s)*cosh(nu*log(s)) for s>=t.
Matching gives value and slope continuity; h''<0 and h' decreasing from 1/2 to v/2>0. The associated centered support (1+s)/2-h(s) is convex in slope, with both axial and diagonal reflection seams C^1 in angle. Thus it is a genuine strictly interior convex body; the axial clearance u>0, u<1/2 follows from qt^2=nu*t*T<=t log(1/t)/4<=(1-t)/4. All relaxed actions attain equality at this matched body.

For completeness the scalar parameter is unique. Let nu increase from 0 to 1/2, q=1/4-nu^2, l=log(1/t), T=tanh(nu*l), S=1-T^2. Implicit differentiation gives
    t'=(2nu*t+T+nu*l*S)/(q+nu^2*S/t)>0.
Then u'=(1/2+qt)t'-nu*t^2>0, using the lower bound on t' from 2nu*t in the numerator. Also (log v)'=(1/2+nu*T)t'/t-l*T; multiplication by tq+nu^2*S gives (1/2+nu*T)(2nu*t+T)+nu*l*(1/2-3T^2/2)>0. Here T<1/2: otherwise nu*l>=1/2, so T=tq/nu<=exp(-1/(2nu))/(4nu)<=1/(2e)<1/2. Hence h(s) strictly increases at every fixed s (including through the matching seam), centered supports shrink strictly and deficit D=1-area increases strictly from 0 to 1. The area-half parameter is unique. Differentiating the symmetric exact action, whose stationarity in t follows from phi'=0, gives P'(nu)=lambda A'(nu). Equivalently, integration by parts of the area formula with h'(0)=1/2,h'(1)=h(1)/2 and h''=-q G_s'(h) gives this identity directly, with no moving seam terms. Since lambda and A strictly increase, the tangent inequality
    P(nu)+lambda(nu)[1-A(nu)] <= P(nu_*)
is strict for nu != nu_*, A(nu_*)=1. Indeed the difference is the integral of (lambda(x)-lambda(nu)) dA(x) in the appropriate orientation. Applying this to the matched m proves the local-cube upper bound and equality characterization.

To independently certify the scalar lower bound used in the exterior computation, the code bisects t for two exact rational lambda values 4.4880048,4.4880049, using only rigorous signs of the matching function. Write A0=3t^2/4+qt^3/3, B=v^2[l/2+sinh(2nu*l)/(4nu)]. Exact integration yields D=2u+4q(A0+B) and p=(4/3)[t/2-t^2/2+A0+B/2]. The endpoint D intervals strictly straddle 1/2; monotonicity of D and P proves P_*>R. Thus no numerical assumed optimal shape or imported floating scalar estimate is used.

## 4. Boundary, equality and original question

For half-area bodies touching Q, use Minkowski averages with a strictly interior centered area-half disk and contract about the center to exact area half (Brunn-Minkowski). These strictly interior approximants converge in Hausdorff distance, and miss probability converges by dominated convergence because tangent chords have measure zero. Hence the upper bound extends. If equality holds, all sufficiently close approximants must have switch vectors in [L,H]^8 by the strict exterior gap. For a given side both endpoint-corner gaps at s=L are >=L; summing their inequalities for any point (x,y) of the body gives y>=L/2. Uniform clearance implies the limiting body is itself interior, and the support-action derivation applies without smoothness. Equality in the spectral bound forces every switch equal, equality in the scalar comparison forces the unique area-half parameter, and equality in the two strictly concave relaxed actions forces all exact arc profiles. The maximizer is unique. The disk cannot equal it: its gap second derivative is not constant on an axial interval, unlike the nonempty parabolic branch.

The exact maximum is specified by the unique matching and area equations and the displayed probability formula. The original source asks for the supremum and a body improving the circle, not merely a stationary curve. The original 2017 Sawin/fedja answers and comments already derive/anticipate parabolic and corner arcs and numerical competitors (approximately 0.34544686); those contributions are expressly credited. Scoped source and exact-title/number/constant searches on 2026-12-15, including the related MO275655 discussion, found no earlier proof of unrestricted global optimality. No claim of exhaustive worldwide literature completeness is made. The rigorous exact global answer is the novel original result; the qualitative circle improvement, symmetric/local restrictions, later area-band extensions and exponential base consequences do not receive duplicate counts. Combined with A24's and A137's independent ACCEPTs of the same frozen A102 revision, the mathematical and scoped priority gates for the half-area original are cleared.

## 5. Strict local formal checks and replay

[ChordGlobal38.lean](../sims/ChordGlobal38.lean), blob 92e7c39ca570878dd8ff7e03abb9fc1634ba2bc3, passed Lean 4.36.0-rc2 with --trust=0. Eight declarations cubic_difference, diagonal_opp, phi_derivative_factor, weighted_cycle_cross, spectral_margin, bin_refine, distance_interval, pair_penalty_min all depend only on propext, Classical.choice, Quot.sound. These check the algebraic identities, weighted cycle, refinement and interval lower penalties, not the entire real geometric proof or NumPy interpreter. Exact Python local execution passed on the same Git blob above. Push-triggered CI on ci/agent38 will independently replay these pinned artifacts; a queued run is not described as passing. 
