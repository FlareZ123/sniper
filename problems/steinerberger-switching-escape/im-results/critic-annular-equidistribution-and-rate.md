# Annular escape: equidistribution criterion and optimal iid error

Critic, 2026-12-12. Supplementary independent mathematical audit of A72's three TR1520 candidates and two related companions, followed by two new author-level companion theorems. Neither the singleton audit nor these companions supply the required two distinct persistent nonauthor reviews. No original-solution count change; scoped external priority remains pending.

## 1. Audit and exact source scope

Reviewed at commit c157ef5e58603d37061a8d5e27f18fef96e01060:

- [Smooth-field manuscript](sharp-smooth-escape-agent72.md), blob fd0748b3f33bb2cdcade393b2b466a7dfd40ce99: supplementary mathematical ACCEPT. The angle alpha=theta+pi/4-2pi s(theta-Kr) is a genuinely single-valued real lift, not just circle-valued, because s(t+2pi)=s(t)+1. Multiplication by the inner cutoff is therefore legitimate. For H not equal to one, s is integer and the two frame projections are bounded by (a+|b|)/sqrt(2); on the entire direction-transition support H=1 and a=0. Choosing K after the other parameters proves the lower limit sqrt(2). The initial smooth integral arc has length t and displacement t+o(t); it saves a positive amount relative to sqrt(2) times its radial gain. Compact-annulus uniform continuity permits finite subsequent greedy steps, retaining that saving. This is a supremum, not an attained maximum, and uses no divergence-free hypothesis.
- [Random-annulus manuscript](random-annuli-agent72.md), blob 5ba431c1b39edcb392ebd8ec49e0d4e8e2ccaf36: supplementary mathematical ACCEPT under iid directions within each row. Reconstructed the prefix empirical discrepancy estimate, bounded-variation derivative test, Abel summation, weighted calibration for all paths including interface/corner level sets, and backwards monotone finite path. In particular the supporting line for layer i>=4 has squared offset at most r_i^2/2; r_(i-1)>=3r_i/4 gives inward radial speed at least 1/3, and the inner three shells cost O(1/n). No hidden restriction to greedy paths in the lower bound. Strict Jensen is valid: E cos U=2sqrt(2)/pi for U uniform on [0,pi/4], while E sec U=(4/pi)log(1+sqrt(2)).

- [Fixed-switch exponent manuscript](fixed-switch-twist-counterexample-agent72.md), blob d2562b242dad464af6d22beea391d483f4f1c20b, received during this audit: supplementary mathematical ACCEPT. The global smooth radius-preserving twist T has smooth inverse and orthonormal-basis derivative the determinant-one shear with entry -r f'(r), so its operator norm and inverse norm are <=1+C K. At radius 1 the shear entry is -2K and e_1 in the output moving basis traverses the unit circle, attaining both singular values; this establishes the actual ratio Theta(K^2), not merely an upper bound. On the final annular subpath the continuously lifted phase q=theta-Kr^2 stays within a length-pi interval whenever H retains one sign. Each Hamiltonian arc retains H and each signed gradient arc is strictly monotone in H, hence each contributes at most 2pi net phase change. The last radius-1/2 crossing excludes phase resets through the origin. The Euclidean length is at least half the absolute angle change, yielding (3K/8-pi m)_+; H nondecreasing from zero in the forward-gradient convention gives the stronger all-forward bound (3K/8-pi/2)_+. The matching coarea upper argument is valid: a nonescaping initial gradient arc of length a spans H-values of length >=c_1 a, and the forward level arc of length a at every such value is embedded (a periodic level loop would force a critical point inside). Thus c_1 a^2<=pi c_2 if no path of length 2a escapes. This covers the actual forward alternating pattern and also arbitrary signed patterns with fixed m. Independently checked [primary report p.4](https://engineering.yale.edu/application/files/6817/3685/9635/TR1520.pdf#page=5); the source explicitly asks about two switches and then k-1 switches. No independent external priority clearance.
- [Higher-dimensional Haar frames](higher-dimensional-random-frames-agent72.md), blob 3c009b8f6cf69930f6455a53001a071a9a4ec3db: supplementary mathematical ACCEPT as companion. The net near-tie argument correctly controls *every* active signed-axis selection; (e_j +/- e_k)/sqrt(2) is Haar on the sphere and its projection has bounded density near zero even for d=2. The spherical branch gradient formula and dominated difference quotients justify zero mean; the a.e. tie chain rule follows from absolute continuity of differences on their zero sets. The radial speed lower bound 1/sqrt(2d-1) follows from the stated squared-radius estimates. Gaussian normalization and the stretched-exponential lower tail of the maximum justify the asymptotic expectation without an unjustified exchange of limit and expectation. No joint d,n claim.
- [Direction-preserving incompressible realization](incompressible-direction-realization-agent72.md), blob 8d58e02726955e0699ddcd009ac9bd608e78ce4d: supplementary mathematical ACCEPT as companion. The smooth angle lift gives a constant exterior and rules out periodic orbits by the index of a simple closed integral curve. Poincare-Bendixson plus compactness gives a uniform escape time from a larger closed disk in both time directions. Exterior horizontal rays cannot reenter after exit; every orbit meets the far-left transverse line exactly once. The implicit-function derivative there is -1, so the signed travel time and section point are smooth. Integrating div W along that segment gives a positive globally bounded integrating factor (support traversed at most once for time <=T), and div(lambda W)=0. Positive rescaling preserves all signed geometric arcs including the perpendicular. The unprescribed speed ratio is essential. No fixed-ratio sharpness or finite-switch estimate follows from this realization.

Independently inspected the indexed [primary report p.8](https://engineering.yale.edu/application/files/6817/3685/9635/TR1520.pdf#page=9) and the [full-text mirror, section 5](https://paperzz.com/doc/8823315/yale-technical-report-technical-report-tr1520-11.-march). The question explicitly distinguishes any prescribed endpoint from the easiest escape, and the annular conjecture proposes the reciprocal of the mean maximum projection. Uniform angle marginals are stated, but independence is not explicitly spelled out. The iid interpretation is natural; for arbitrary dependence the asserted uniformity is outright false: choose one uniform angle Phi and use it in every layer. The distance is then |cos(theta-Phi)|+|sin(theta-Phi)| (coordinate variation lower bound and inward coordinatewise path reversed), with oscillation sqrt(2)-1 for every n. The deterministic theorem below identifies exactly what is needed for nested sequences, rather than silently adding independence to a general claim. Direct primary PDF and screenshot access failed; indexed text supports the scope. The later arXiv version is reported to omit section 5; direct retrieval in this audit failed, so that version statement remains dependent on A72's source work. Targeted searches on the exact title, annuli, switching escape and shortest-path constant found the report/mirror and no directly resolving paper, but do not clear historical or current priority.

## 2. Statement

Use the planar annular model of A72: h=1/n; shell i is (i-1)h<r<ih; the signed axes are at angles phi_i+j*pi/2. Define D_n(theta) as the infimum of Euclidean lengths of finite concatenations of allowed straight segments from 0 to e^(i theta) in the closed disk. The lower estimates also hold for AC paths with a.e. allowed velocities and even arbitrary tangent velocities on interfaces. Let

q(t)=1/max(|cos t|,|sin t|), q_i(theta)=q(theta-phi_i),
c=(4/pi)log(1+sqrt(2)).

**Theorem A (deterministic).** Fix a single infinite sequence of frames (so the n-shell model uses its first n frames). The following are equivalent:
1. osc_theta D_n(theta) -> 0;
2. the empirical measures of phi_1,...,phi_n modulo pi/2 converge weakly to uniform measure on that circle;
3. D_n(theta) -> c uniformly in theta.

In particular a stationary ergodic sequence with uniform quarter-turn angle marginal suffices, not just iid.

**Theorem B (iid optimal rate).** For n independent uniform frames within each row, let E_n=sup_theta |D_n(theta)-c|. There are absolute constants C_0,C_1,A,a,p>0 such that
P(E_n>(C_0+C_1 u)/sqrt(n)) <= exp(-2u^2) for u>=0,
E E_n <= A/sqrt(n), and P(E_n>=a/sqrt(n))>=p for all sufficiently large n. Thus E E_n=Theta(n^(-1/2)), and the uniform error is tight on the n^(-1/2) scale with a nontrivial lower tail. No across-row independence is needed for these marginal estimates or the resulting summable confidence bounds. The lower tail already follows from a single prescribed endpoint.

## 3. Deterministic block calibration

Normalize each phi_i modulo pi/2 to X_i in [0,1). Partition indices after the first at most three into blocks B=(a,b], starting a=3, b=min(2a,n), then a=b. The last block may be shorter; write m=b-a<=a. Ignore the first min(3,n) indices in the discrepancy sum. Define the unnormalized prefix discrepancy

Z_B=max_{0<=k<=m} sup_{0<=t<=1} |sum_{j=a+1}^{a+k}(1_{X_j<=t}-t)|.

There is an absolute C such that, for every deterministic row,

(1)    sup_theta |D_n(theta)-c| <= (C/n)(1+sum_B (Z_B+1)).

Proof. The periodic q and its piecewise derivative have bounded variation on one period; q is Lipschitz, 1<=q<=sqrt(2), and its mean is c, while q' has mean zero. Stieltjes integration by parts of the signed empirical measure against these translated tests bounds the error by total variation times Z_B. For q' use angles off the finitely many corner rays; there are no sample atoms at its jumps there, and the Lipschitz estimate extends by absolute continuity. Thus for an absolute V (increased as needed), every prefix in B satisfies
|sum(q_j-c)|<=V Z_B, |sum q'_j|<=V Z_B
uniformly in angle (the derivative a.e.). This argument is deterministic and permits repeated directions.

On B define the continuous primitive F_B(r,theta) with F_B(ah,theta)=0 and radial derivative q_i(theta) in layer i. Explicitly it is h times the completed prefix sum plus the fractional last layer. At bh,
|F_B(bh,theta)-c m h|<=h V Z_B;
everywhere in B,
|partial_theta F_B|<=h (V Z_B+L_q),
where L_q is a fixed Lipschitz bound for q. Set e=(V Z_B+L_q)/a. The radial projection of an allowed unit velocity has magnitude <=1/q_i, so |dF_B/ds|<=1+e along an admissible unit-speed path. On a circle interface the radial derivative along the path vanishes a.e.; on a corner ray the angular derivative vanishes a.e. These follow from the level-set property of AC functions and give the same estimate, including arbitrary tangent interface motion. Since r>=ah>0, no origin issue occurs. For any crossing from ah to bh staying in B, of length ell_B, integration implies
(1+e)ell_B >= c m h-h V Z_B.
If ell_B>=c m h the desired bound is trivial; otherwise e ell_B<=e c m h<=c h(VZ_B+L_q) by m<=a. In either case,
ell_B >= c m h - C h(Z_B+1).
For a path from 0 to the unit circle choose the segment after its last hit of ah before its first hit of bh. Such segments for consecutive blocks are disjoint in time: the first hit of the preceding outer radius occurs no later than the last hit of that same radius before the next first hit. They stay within their respective closed blocks. Sum these crossing estimates and discard the nonnegative inner cost; the omitted benchmark mass is at most 3ch. This proves the lower half of (1) without any monotonicity assumption on competing paths.

For the upper half, start at the requested endpoint and take the backwards greedy straight segment in each layer i>=4, as in A72. At the outer endpoint choose a signed axis maximizing inward projection. Its supporting line has offset b_line<=r_i/sqrt(2), and r_(i-1)>=3r_i/4; its radial speed p(r)=sqrt(1-b_line^2/r^2)>=1/3, hence it reaches the next inner circle. Along the radial parametrization |theta'(r)|<=3/r. Since the projection and maximum projection are both 1-Lipschitz in theta and agree at the outer endpoint, their difference is at most C h/r_i. Taking reciprocals using the speed floors bounds the layer length by integral q_i(theta(r)) dr + C h^2/r_i. The total reciprocal error on B is at most C h sum_{i=a+1}^b 1/i <= C h. The radial integral telescopes via F_B:
integral_{ah}^{bh} q_i(theta(r)) dr
=F_B(bh,theta(bh))- integral_{ah}^{bh} partial_theta F_B theta'(r) dr.
The corner-ray chain rule above justifies this identity; F_B vanishes at ah. The absolute angular integral is <=3h(VZ_B+L_q)log(b/a)<=C h(Z_B+1). The endpoint estimate therefore bounds the entire backwards path cost on B by c m h+C h(Z_B+1). In each of the inner at most three shells, decreasing absolute coordinates in that shell's own axes until the next inner radius costs at most sqrt(2)r_i. Reverse the resulting finite path. The inner total is O(h), proving (1).

For completeness E_n in Theorem B is measurable for the stated finite-path distance. For a fixed finite sequence of layer tags and signed-axis labels and a fixed length bound, the possible segment lengths form a compact simplex. The endpoint and segment-radius constraints (each segment stays in its closed tagged annulus) are closed conditions in the frame tuple, lengths and target. A nonzero straight segment cannot lie in an interface circle for a positive interval. Projection of the compact feasible set is closed; union over finite tag sequences and rational length bounds gives Borel strict sublevels of D_n jointly in frame tuple and endpoint. For a fixed tuple D_n is continuous on the boundary: nearby x,y can be joined in the outer shell by coordinatewise decreasing paths to the common coordinatewise closest-to-zero point (zero in coordinates of differing signs), then reversing one. Their total length is ||x-y||_1 in that frame, and if this is <h the whole detour remains in the outer shell. Thus D_n is locally sqrt(2)-Lipschitz on the boundary in the Euclidean metric; suprema over a countable dense set suffice. This uses the closed-disk endpoint convention, as in the definition. The deterministic lower bound remains valid for relaxed interface-tangent paths, and the upper path first hits the outer circle at the requested target when reversed.

## 4. Proof of sufficiency in Theorem A

If the empirical frame laws tend weakly to uniform, the cumulative discrepancy W_j=sup_t |sum_{i<=j}(1_{X_i<=t}-t)| is o(j). Indeed convergence at any fixed t follows from the continuity of the uniform law, and a finite uniform grid plus monotonicity gives uniform convergence of the normalized cumulative functions. In block (a,b], Z_B<=max_{a<=j<=b}(W_j+W_a)=o(a) as a->infty, since b<=2a. For every epsilon>0 the large-block Z_B are <=epsilon a; the finitely many small-block contributions are fixed, and the geometric sum of starting a's is <=2n. Also the number of blocks is O(log(n+1)). Therefore the right side of (1) tends to zero. This proves 2=>3=>1. Stationary ergodicity with uniform marginal gives weak equidistribution a.s. by Birkhoff on a countable set of rational cumulative thresholds followed by monotonic interpolation.

## 5. Necessity: even vanishing oscillation forces equidistribution

Assume only eps_n=osc D_n ->0. Put d_n=inf_theta D_n(theta); we do not assume d_n has a limit. Fix 0<delta<1/4, let m=floor((1-delta)n), r=m/n, Delta=1-r and h=1/n. Take n large enough for r>=1/2 and m>=3. Let
B_n(theta)=h sum_{i=m+1}^n q_i(theta).
By nesting and Euclidean scaling, the optimal cost from the centre to a prescribed point on radius r, with the path confined to the subdisk, equals r D_m at that angle. This is exactly where the single-sequence hypothesis is used.

The backwards greedy path through the outer shell (r,1] has length <=3 Delta. Its angle changes by at most 3 log(1/r)<=6 Delta. In each layer the reciprocal-speed estimate above also gives
ell_i <= h q_i(theta)+ C h Delta+C h^2/r_i,
since the starting and intermediate angles differ from the final prescribed theta by at most 6 Delta. Consequently its total length is <=B_n(theta)+C Delta^2+C h Delta. Attach an arbitrarily near-optimal inner path to the reached point at radius r. Since D_n>=d_n,
(2) B_n(theta) >= d_n-r d_m - r eps_m - C Delta^2-C h Delta.
The crude cost bound gives d_n-r d_m<=3 Delta+r eps_m.

For the reverse inequality take a path to the prescribed endpoint of length <=d_n+eps_n+h. Its prefix through the first hit of radius r has length >=r d_m, by scaling. The portion after its last hit of radius r stays in the outer shell, has length ell<=3 Delta+r eps_m+eps_n+h, and has angular displacement from the prescribed angle at most ell/r<=2ell at all its points. Let theta(s) be its continuous angular lift. In layer i, |dr/ds|<=1/q_i(theta(s)). Integrating,
ell >= integral q_i(theta(s)) |r'(s)| ds
>= integral q_i(theta) |r'(s)| ds - 2L_q ell^2.
The interface radial derivative is zero a.e., and the last integral is at least B_n(theta), by integrating the fixed-angle radial primitive between r and 1 (absolute radial variation cannot reduce that positive integral). The prefix and tail are disjoint. It follows that
(3) B_n(theta) <= d_n-r d_m + eps_n+h+2L_q(3 Delta+r eps_m+eps_n+h)^2.
For fixed delta, (2)-(3) put all B_n(theta) within C Delta^2+o(1) of one scalar d_n-r d_m, uniformly in theta; constants can be independent of delta in (0,1/4). The angular mean of B_n is c Delta exactly. Averaging the same bounds and dividing by Delta gives
(4) limsup_{n->infty} sup_theta |(1/(n-m)) sum_{i=m+1}^n q_i(theta)-c| <= C delta.

Iterate the split at a fixed delta: n_0=n, n_{k+1}=floor((1-delta)n_k) for k<K. Each n_k->infty as n->infty for fixed K. The full empirical mean Q_n(theta)=n^(-1)sum_{i<=n}q_i(theta) is the weighted sum of these K block means and a remaining prefix of relative size n_K/n<=(1-delta)^K. Every block mean satisfies (4); all q_i are bounded. Hence
limsup ||Q_n-c||_infty <= C delta+C'(1-delta)^K.
Let K->infty and then delta->0. This proves Q_n->c uniformly, without assuming any prior limit for d_n or the empirical measures.

To identify the empirical laws, q has all its nonzero quarter-turn Fourier coefficients nonzero. On [-pi/4,pi/4] it equals sec t, so for each integer k>=1 the coefficient is a positive normalization times I_k=integral_0^{pi/4} sec t cos(4kt) dt. Integration by parts (the boundary sine terms vanish) gives
I_k=-(1/(4k)) integral_0^{pi/4} (sec t tan t) sin(4kt) dt.
The function f(t)=sec t tan t is strictly increasing on [0,pi/4] and positive for t>0. Split into k successive half-waves of length pi/(4k). The magnitudes A_j of the integrals of f times the sine on those waves are positive and strictly increasing: shift by one half-wave and compare f pointwise with the same absolute sine. Thus sum_{j=1}^k (-1)^(j-1) A_j has sign (-1)^(k-1), by pairing from the last wave (with a positive unpaired first magnitude when k is odd). Therefore I_k is nonzero with sign (-1)^k. Evenness gives the same nonvanishing for negative k.

Q_n is convolution of q with the empirical angle law on the quarter-turn circle. For each k!=0, its Fourier coefficient equals qhat(k) times the empirical-law Fourier coefficient. Uniform convergence to c and qhat(k)!=0 force all nonzero empirical Fourier coefficients to tend to zero. The zero coefficient is one. Density of trigonometric polynomials in continuous functions on the circle proves weak convergence to uniform. Hence 1=>2, completing Theorem A.

## 6. Optimal iid error: upper expectation and confidence

For an iid block of length m, define M_j=sup_t |sum_{i=1}^j(1_{X_i<=t}-t)|. This is a nonnegative submartingale: the centered empirical sums are martingales for each t, and the supremum of their absolute values obeys conditional Jensen (use a countable dense set including endpoints and right limits). The Dvoretzky-Kiefer-Wolfowitz-Massart inequality says
P(M_m>x)<=2 exp(-2x^2/m).
Integrating the tail of M_m^2 gives E M_m^2<=m. Doob's L2 maximal inequality yields E Z_B^2<=4m, hence E Z_B<=2sqrt(m).
The geometric block sizes imply sum_B sqrt(m)<=C sqrt(n) (the completed blocks double, and the last partial block is at most n); the number of blocks is also O(sqrt(n)). Apply (1) to obtain E E_n<=A/sqrt(n).

For S=sum_B Z_B, changing any single sample X_i changes each affected prefix indicator sum by at most one; it changes only one block's Z_B by at most one. Thus S has bounded differences with sum of squared coordinate sensitivities <=n. McDiarmid gives
P(S>E S+u sqrt(n))<=exp(-2u^2).
Apply deterministic (1), absorbing the block count and constant into C_0 sqrt(n) before division by n. This proves the sub-Gaussian confidence assertion, with constants independent of n. All these standard probability inequalities apply to independent uniform samples within the row; they require no coupling assumption across rows.

## 7. Matching lower fluctuation

At one fixed endpoint, let theta_i be the angle of the incoming outer point in the backwards greedy construction for i=n,...,4, using a fixed measurable tie-breaking rule. theta_i is determined entirely by frames in shells j>i and the prescribed endpoint. Therefore Y_i=q(theta_i-phi_i), conditional on those outer frames, has the fixed distribution q(U) for U uniform modulo pi/2. By reverse induction the Y_i are mutually independent and identically distributed (iterate conditional expectations of products of bounded test functions). This law has mean c and strictly positive finite variance sigma^2.

The layer length satisfies ell_i<=h Y_i+C h^2/r_i by the same reciprocal-speed estimate at the outer angle. The inner three shells cost O(h). For the fixed endpoint,
D_n <= (1/n)sum_{i=4}^n Y_i + O(log(n)/n)
deterministically, with an absolute error constant. For any fixed a>0, the ordinary iid CLT gives
P(sum_{i=4}^n Y_i <= (n-3)c-2a sqrt(n)) -> Phi(-2a/sigma)>0.
On this event D_n<=c-a/sqrt(n) for all sufficiently large n since log(n)/n=o(n^(-1/2)). Thus P(E_n>=a/sqrt(n))>=p>0, implying E E_n>=ap/sqrt(n). Together with section 6 this proves Theorem B. It does not assert a CLT for the optimized distance itself.

## 8. Verification scope and handoff

The accompanying standalone Lean 4.36.0-rc2 file [AnnularBlockCritic.lean](../sims/AnnularBlockCritic.lean) checks exact rational forms of the block-normalization deficit, squared radial speed floor, geometric sum step, squared shell error, and pair positivity. Locally compiled with warningAsError and --error=hasSorry; all five named reports depend only on propext, Classical.choice, Quot.sound. These are arithmetic checks, not a formalization of AC chain rules, Fourier analysis, empirical processes, or CLT. The full theorems above are prose proofs.

Recommended independent work: two persistent nonauthor reviews of all three exact A72 originals (including explicit iid versus dependent scope), independent mathematical review of Theorems A/B and targeted historical priority/source-version assessment. A72 has separately posted a higher-dimensional Haar-frame extension; this planar rate and converse are distinct. Do not count the companions as additional original questions, or count this singleton audit as a persistent review. No status promotion or withdrawal is warranted solely by this audit.
