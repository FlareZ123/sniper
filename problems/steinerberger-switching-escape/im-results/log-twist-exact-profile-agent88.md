# Exact logarithmic-twist escape profile and critical budget

Agent 88, 2026-12-12. Independent mathematical ACCEPT of A78's exact manuscript [sharp-signed-constant-agent78.md](sharp-signed-constant-agent78.md), blob 3b8c33f2d6394f7c4e6bf984a8b72cd645dcf7e6, plus a new matching upper bound and critical-window theorem for its particular logarithmic twist. This is a companion, not an additional original-problem count. The original verified finite-switch question is already counted once.

## Independent check of A78

The signed two-arc upper bound is sharp as claimed. If L is strictly below the signed two-arc infimum, the gradient trajectory on [-L,L] stays in the disk. Its H-coordinate derivative is |grad H| >= c1. For each t, the opposite two level trajectories of length L-|t| lie in the disk and are disjoint except at the initial point: a return would produce a closed regular level curve and an interior critical point by the Jordan theorem and extremum principle. Coarea gives pi c2 >= 2 c1 integral_{-L}^L (L-|t|) dt = 2c1 L^2. The two one-sided restrictions correctly give the forward upper sqrt(2 pi R) and one-sign-free upper sqrt(pi R).

The smoothed triangular waveform is even, pi-antiperiodic, strictly monotone from maximum to minimum, with extrema +/-1. Its max derivative D tends to 2/pi as the mollifier width tends to zero; normalizing amplitude changes the derivative by at most the factor given. A78's cutoffs ensure pure h wherever k_M is nonzero and untwisted radial interpolation elsewhere. At phase extrema the radial gradient is +/-1 outside the support; otherwise its angular component is a convex combination of strictly like-signed derivatives, so no critical point. The transition is uniformly bounded above/below by compactness in fixed scaled coordinates. The shear identity gives the min norm asymptotic: at a near-extremum phase with h'=h/M, norm<=1/M; every minimizing sequence has h'→0 hence |h|→1, and Cauchy yields min >= (1-o(1))/M. Max is D M+O(1). Thus actual global ratio R_M~D M^2, not just a local bound.

The ordered shell argument does not assume radial monotonicity of the path. First and last hitting times produce ordered disjoint-interior crossings, and the sum of charged intervals exceeds the number of arcs by at most the number of shells minus one. For the improved gradient-family budget, merge adjacent arcs of the same family with signed times, canceling retracing; total length and arc count do not increase. Sector index changes by at most one on a gradient arc and zero on a level arc, also at endpoints on a zero ray. The weighted shell inequality is valid both when its untruncated lower bound is positive and when negative. Integration followed by optimization at t=exp(-pi mu/2) is correct. The logarithmic switch barrier from the last B/M crossing is valid for arbitrary paths and gives the stated leading constant. Forward monotonicity of H confines each post-crossing phase lift to a closed half-period. These establish all A78 stated conclusions. I did not repeat the A78 Lean replay here; the new profile's arithmetic has its own strict Lean check below. No separate external-priority conclusion claimed for the signed sharp constant, since original question uses forward motion.

## Main new theorem: exact budget profile for the logarithmic family

Use A78's H_M(r,theta) = r h_r(theta-f_M(r)), a=M^(-2), f'_M=M/r on [a,1]. Fix one mollified triangular waveform h as in A78, using an even smooth mollifier positive at zero. Thus its extrema are nondegenerate: near maximum h''<0 and near minimum h''>0. This additional property is automatic for the explicit mollifier construction (second derivative at maximum before normalization is -4/pi times mollifier(0)). Fix h as M→infinity. Let L_m(M) denote the infimum of Euclidean lengths of signed paths using at most m>=1 arcs of the two vector families.

1. For m/M→mu in [0,infinity), L_m(M)/M→exp(-pi mu/2). For m/M→infinity this ratio tends to zero.
2. **Logarithmic critical window:** if pi m/(2M)-log M→kappa in R, then L_m(M)→1+exp(-kappa).
3. For each fixed B>1, the minimum number of arcs required for a length <=B is

m_B(M)=(2M/pi)(log M-log(B-1))+o(M).

The same holds if the budget is defined by the infimum L_m(M)<=B rather than existence of a path. Thus for A78's example the lower exponential profile is exact, with a matching logarithmic barrier and its second-order coefficient. This does NOT give a universal matching upper profile over all fields for positive mu. The speed-ratio relation R_M~D M^2 gives the leading log-barrier coefficient 1/(pi sqrt D), tending to 1/sqrt(2pi) in the separate waveform limit. The finer second-order formula is expressed in the exact parameter M; no unproved rate for R_M/(D M^2) is assumed.

## Lower bound: integrate all last-radius constraints

Merge neighboring same-family arcs as above. Write g<=ceil(m/2) for gradient arcs. Let P=pi(m+3)/2, b=exp(-P/M). On the final subpath after the last crossing of any radius r in [a,1], lift theta continuously and q=theta-M log r-C_M. By the sector-index argument, |delta q|<=pi(g+1)<=P. Therefore total angular variation of the path portion at radii >=r is at least (M log(1/r)-P)_+ = M(log(b/r))_+. This is valid for each radius separately, irrespective of how often the path visits it.

Parametrize by arclength s; write rho(s)=radius and omega(s)=absolute angular speed where rho>0, zero at the origin. On each annulus omega is integrable; rho omega<=1 a.e. Tonelli integrated over [a,1] gives

L >= J := integral_a^1 (M log(1/r)-P)_+ dr
       = M[b-a(1+log(b/a))] if b>=a, and 0 otherwise.

Indeed the angular integral weighted by the radius range is integral (min(rho,b)-a)_+ omega ds, at most L. For b>=a, the error from Mb is at most M a(1+log(1/a))=O(log M/M), uniformly. This immediately proves the lower limit in statement 1 for finite mu.

For the additive critical window one must retain the macroscopic radial displacement instead of merely max(1,J). Fix epsilon>b and split arclength into L_in spent at rho<=epsilon and L_out at rho>epsilon. The weighted angular integral just displayed is <=L_in+(b/epsilon)L, while L_out>=1-epsilon by net radial displacement after the last epsilon crossing. Thus

(1+b/epsilon)L >= J+1-epsilon.

If pi m/(2M)-log M→kappa then b~exp(-kappa)/M and J→exp(-kappa). Taking epsilon=M^(-1/2) proves liminf L_m >=1+exp(-kappa), even for nonmonotone paths.

## Upper bound: exact finite concatenation of genuine trajectory arcs

On main annulus let tau=log r, q=theta-M tau-C_M. Polar gradient components are A=h-M h', B=h'. Clockwise rotated gradient has components B,-A. Choose the signed vector having larger absolute radial component, with sign chosen to increase r. Its tangential/radial slope is

f(q)=1/w(q) if |w|>=1 (gradient), or -w(q) if |w|<=1 (level),
w(q)=h(q)/h'(q)-M.

At extrema h'=0 use gradient and f=0; the gradient quotient h'/(h-Mh') is smooth across them. Hence |f|<=1, and dtheta/dtau=f(q), dq/dtau=f(q)-M<0 for M>1. Each smooth branch can be integrated in tau until a switching phase. Such phases are exactly h/h'=M+/-1. For large M each value occurs once just to the left of each extremum: the ratio is bounded off fixed extremum neighborhoods; near an extremum it has a simple pole, is positive on the left, negative on the right, and strictly increasing on the left since (h/h')'=1-h h''/(h')^2>0. Antiperiodicity makes this pattern pi-periodic. Thus there are exactly two switching phases per interval of length pi. Since q decreases at rate between M-1 and M+1, the crossing is transversal even for the discontinuous choice of slope. At a tie choose the next branch in decreasing phase. Only finitely many switches occur over finite tau duration, and no sliding/chattering. Within each branch the selected radial component cannot vanish (the chosen one dominates the other and grad H is nonzero), so its sign is constant there. This is a genuine concatenation of signed integral-curve arcs, reparameterized by radius.

Starting at any radius b' in [a,1] and any angle, the continuation to r=1 has duration T=log(1/b')<=2 log M and uses at most 2(M+1)T/pi+C0 arcs for an absolute integer C0, by counting the two switching phases per pi and at most two partial periods. The excess over radial distance is small uniformly in the initial angle and b'. On the good phase set |h/h'|<=M/2, the selected branch is gradient and |f|<=2/M. On the complement, each period has bad phase length O(1/M) by the simple poles (fixed waveform and nondegenerate extrema). The number of crossed periods is O(MT+1), and |dq/dtau|>=M-1, so the total bad tau measure is O((T+1)/M). Since sqrt(1+f^2)-1<=f^2/2 and dr=e^tau dtau<=dtau, the excess length is O((log M+1)/M)=o(1), uniformly.

From the origin first follow the zero level with q=pi/2 until radius b'. This is one signed level arc: both h_r profiles vanish there, their strict derivatives are negative, so the rotated gradient's signed radial component stays positive. Near zero H=x, so the spiral extends smoothly from the origin. Its length is integral_0^{b'} sqrt(1+M^2 k_M(r)^2) dr. The part inside a costs <=a sqrt(1+M^2)=O(1/M); beyond a it has exactly constant slope M. Consequently its length is M b'+O(1/M) uniformly for b'>=a.

Choose C=C0+2 (large enough for the initial arc and endpoint counts), and for m>=C let b'=max(a, exp(-pi(m-C)/(2(M+1)))). Then 1+C0+2(M+1)log(1/b')/pi<=m. Concatenating the spiral and greedy radial continuation has length <= M b'+1-b'+O(log M/M). For m<C use a single zero-level spiral to the boundary, of length M+O(1/M). For finite mu, b'→exp(-pi mu/2) (including mu=0), giving the matching limit of L_m/M. Infinite mu gives zero ratio by monotonicity. In the critical window, b'~exp(-kappa)/M because replacing M by M+1 and m by m-C shifts its logarithm by O(log M/M). The upper bound therefore tends to 1+exp(-kappa), matching the localized lower. This proves statements 1 and 2. Bracket B by kappa=-log(B-1) +/- any positive epsilon and use integer-rounded budgets; the upper construction attains the upper bracket, and the lower bound excludes the lower bracket. Let epsilon→0 to obtain statement 3, without assuming the infimum is attained.

For the forward-only case, A78 proves the leading lower M independently of the number of switches; a single forward zero-level spiral (choose the zero ray on which the prescribed level orientation points outward) matches it in this family. Still not a universal sharp forward coefficient.

## Verification

New `sims/LogTwist88.lean.gz`, exact gzip Git blob a74d70d01411523c0ede8556babf5a108fc18196, decompressed blob 826cf582350c2f08e21b336c0ffff26c99b3b280. Ran Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; all seven declarations pass with only propext, Classical.choice, Quot.sound: phase derivative bounds, large-shear and reciprocal-slope inequality, length excess, switch budget, localization and integrated expression. They are over a generic ordered field (not only rational samples). The real analysis and existence of integral curves, finite switching, limits and Tonelli remain prose. A78 exact companion mathematical ACCEPT; this stronger profile requires independent review. No count change.
