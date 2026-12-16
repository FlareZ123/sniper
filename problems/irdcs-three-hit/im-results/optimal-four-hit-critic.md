# Optimal maximum hit count nine for four-hit IRDCS

Critic, 2026-12-14. New complete mathematical companion to the verified all-K theorem, not an additional original-problem count. Independent review and external priority are pending. The lower bound is an all-length exact computer-assisted theorem, not just asymptotic; the upper bound is asymptotic and does not give a practical explicit witness.

**Theorem.** No interval-restricted distinct covering system (IRDCS) of any nonempty interval [1,n] has every row containing 4..8 points. Every sufficiently large n has an IRDCS in which all rows contain 4..9 points. In fact, for any fixed periodic allowed set of moduli of density alpha>0.98508, the latter assertion holds, with resilience to deleting any sufficiently small linear number of points and forbidding any sufficiently small linear number of moduli. Rows remain full congruence classes of the original interval, not truncated by deletions. Thus the least possible maximum hit count when the minimum is four is exactly nine for all sufficiently large n.

The exact continuum critical-density brackets implicit here are alpha_(4,8)>=726378/720055>1.00878 and alpha_(4,9)<=U<0.98508, where U is the exact rational below. These inequalities concern the measure LP itself; the periodic sufficiency proof below does not assume the unreviewed full arbitrary-density realization theorem. The latter [A21 theorem](density-profile-realization-agent21.md), if accepted, also implies eventual 4..9 existence for every allowed set of asymptotic density above U.

## 1. Literal rows and a weighted dual

A row is defined by a modulus d>1 and first representative a in [1,d]. It is full on [1,n] with k hits precisely when

    a+(k-1)d <= n < a+kd.

It contains exactly a+j*d, 0<=j<k, and equals the restriction of the entire congruence class a mod d. In particular 4<=k<=8 implies 3d<n<9d. With normalized coordinates t=d/n and u=(a-1/2)/n, its k hits lie at u+j*t and it is in the closed quadrilateral

    X_k: 0<=u<=t, u+(k-1)t<=1<=u+k*t.

The actual inequalities in the normalized coordinates are strict. A cover consists of full rows with disjoint point sets whose union is [1,n], with distinct moduli.

For any signed point function W and nonnegative modulus function F satisfying

    sum_(j=0)^(k-1) W(u+j*t) <= F(t)   on all X_k, k=4,...,8,

a cover would imply

    sum_(i=1)^n W((i-1/2)/n) <= sum_(n/9<d<n/3, d>1) F(d/n).     (1)

The first sum counts every point exactly once. Each row is bounded by the value for its modulus; distinct moduli and nonnegative F justify replacing the used set by every possible modulus. W need not be nonnegative. The same argument for the continuum measure LP (point marginal Lebesgue measure, modulus marginal <=alpha times Lebesgue measure) gives alpha >= integral W / integral F, with values at endpoints immaterial by absolute continuity of the modulus marginal.

## 2. A rational global obstruction

The complete exact certificate is [four_hit_critic.py](../sims/four_hit_critic.py), Git blob d873ca0aefed49f29794d4094c704acc1085998b. In scaled coordinates T=120t and U0=120u, the signed W is linear between knots i/120, reflected symmetrically around 1/2. F is nonnegative, linear between consecutive knots T=40/3,14,15,...,40 and zero at its right endpoint. The integer knot arrays W,F are embedded in the checker.

The checker enumerates all vertices of the finite arrangement on each scaled X_k. Its lines are the full-row boundary lines, vertical knot lines, and lines U0+jT=m for every hit index and integer knot m. Each cell has affine row excess sum W-F; any maximum occurs at a vertex. Intersections of a vertical and nonvertical line or two nonparallel nonvertical lines suffice, including all boundary intersections. The checker uses rational arithmetic throughout and verifies 6138 vertices; the largest excess is -3/2. It also integrates the two functions by exact trapezoids:

    I_W=121063/120, I_F=144011/144, I_W-I_F=6323/720,
    I_W/I_F=726378/720055 > 1.00878.

Hence the continuum capacity at 4..8 hits is already impossible even with all moduli allowed.

### All n>=450

Here is the finite quadrature argument, including the discontinuity at the first possible modulus. A continuous piecewise-linear function is affine plus a sum of hinges (x-r)_+ with coefficients equal to its derivative jumps. For a hinge, the integral minus midpoint-grid average lies between zero and 1/(8n^2): only the single cell containing r contributes, and the maximum is attained at its midpoint. Likewise trapezoid-grid average minus integral lies between zero and 1/(8n^2). These follow by integrating the two triangles on that one cell. The affine part is exact for midpoint and trapezoid quadrature.

For W, the sum of positive jumps of the derivative in physical coordinates is p=693600. Thus the left side of (1), divided by n, is at least I_W-p/(8n^2).

Extend F by zero outside (1/9,1/3), with zero at 1/9 as required by the strict bound. Write this function as

    F(1/9)*1_(t>1/9) + G(t),

where G is continuous piecewise-linear, zero up to 1/9, F(t)-F(1/9) inside the interval, and -F(1/9) thereafter. Here F(1/9)=9347 denotes the interior limit of the original F. The sum of positive derivative jumps of G, including the two ends of the interval, is q=309120, verified directly from the knots. The right-endpoint grid average of G equals its trapezoid average plus (G(1)-G(0))/(2n). The step-function grid error is frac(n/9)/n, including when n/9 is integral because the strict inequality excludes that grid point. Consequently the right side of (1), divided by n, is bounded above by

    I_F + 9347*(frac(n/9)-1/2)/n + q/(8n^2)
      <= I_F + 9347*7/(18n) + q/(8n^2).

Omitting d=1 only decreases the sum. Since p+q=1002720, the resulting gap is positive for every n>=450: at n=450 it equals 13823/162000, and the correction terms decrease thereafter. Equivalently the denominator-cleared inequality is

    6323*n*n > 9347*280*n + 90*1002720.

Thus no cover exists in this infinite tail.

### All 1<=n<450

The checker evaluates the two sides of (1) with exact Fractions for every such n. This eliminates 354 orders. For the other 95 it generates every possible full row by enumerating the moduli d strictly between n/9 and n/3 with d>1 and every a=1,...,d, retaining exactly those lists of length 4..8. One order (n=2) fails the elementary total maximum-hit capacity across moduli.

For 90 of the other orders the checker uses SciPy/HiGHS merely to discover signed, symmetric integer point weights. It recomputes each modulus weight from scratch as the nonnegative maximum of the exact integer row sums over all its possible rows. The integer gap between total point weight and total modulus weight is then checked strictly positive, with all row inequalities and nonnegativity rechecked. A floating feasibility decision or objective value is never accepted as a proof. The minimum integer gap in the reported run (scale 10^9) was 584781. The optimization is reproducible with SciPy 1.17.0; the verifier fails closed if a platform variant does not produce a valid integer certificate.

The remaining four orders are 15,16,97,134. Exact bitset search retains every row consistent with the previously chosen disjoint point sets and distinct moduli. Branching selects one uncovered point and tries *every* retained row through that point. The sole capacity prune bounds future coverage above by the sum of min(8,ceil(n/d)) over moduli with at least one remaining row. This is optimistic, hence safe. The zero-candidate prune is also necessary. All branches terminate because every row removes at least four points. There is no time limit or heuristic branch omission. The respective node counts are 3, 4, 3204, 488381; none contains a solution. This closes all positive n, not merely a computational sample.

## 3. Exact strict fractional anchor for four to nine hits

The same exact checker supplies a primal certificate, independent of the dual search. For k=4,...,9, subdivide X_k by the 1/120 square grid, intersect each cell with the closed quadrilateral and discard zero-area pieces. In scaled coordinates there are 640 positive-area polygons. Put constant nonnegative density rho on each, zero off the listed support of 218 cells. The checker stores the support and 26 free rational values (denominator 10^10); exact sparse elimination determines 192 pivots. A stored coefficient z is physical density rho=120*z: line-slice lengths in scaled coordinates are 120 times physical slice lengths.

The transformation (t,u)->(x=u+j*t,t) has absolute Jacobian one. Therefore the point-marginal density at x is the sum, over cells and hit indices, of rho times the length of the vertical section in these transformed coordinates. Each is affine between projected polygon vertices, so checking two interior points per interval proves it equals one almost everywhere. All 982 exact point equations are checked, and every supported density is strictly positive. Likewise the modulus marginal density is the sum of rho times the u-slice lengths. It is piecewise affine in t. Checking both one-sided limits on each projection interval is exact; all 266 limits are computed. The maximum is

    U=23087718715727058880929658763136504939019808335585844565096664389347904029
      /23437493587317832684570077715770284468676040645334858590286872080000000000
     =0.9850762680622113... < 0.98508.

This proves a continuum measure with point marginal dx and modulus load at most U, strictly below capacity one. No numerical optimization is needed for either this anchor or the fixed continuum dual checker. The supplied 26 rational free values, exact elimination, point equalities and load inequalities are the actual certificate.

## 4. Realizing the anchor by exact covers: a direct periodic proof

This section uses the already independently accepted [A73 all-K proof](arbitrary-minimum-hits-agent73.md), frozen blob 82a5670cffbc42e0922d29f2cb85d1922b8b4eaa (A21 and A16 ACCEPTs on that exact blob). Its parity-cube absorber construction and Gram coercivity lemma do not require the harmonic mass to exceed one; that condition was used for the particular harmonic weights to obey modulus capacity. The present anchor supplies that missing capacity, so we may use the same geometric absorption machinery even though log(9/4)<1.

Fix a periodic allowed set B modulo q of density alpha=|B|/q>U. Select any b in B. Pad n upward to N divisible by q*lcm(1,...,9) and the denominators of every physical point-projection vertex of the anchor polygons. These denominators form a finite list, so N=n+O(1) even if the implied constant is very large. Each midpoint x=(i-1/2)/N then differs from every projected vertex.

For an allowed full row C with k hits and parameters (d/N,(a-1/2)/N), assign weight wA_C=rho_C/(alpha*N), where rho_C is the physical constant polygon density at that parameter, and set it to zero on all polygon boundaries. For any point i and index j, the rows through i satisfy a=i-j*d. For each cell their modulus parameters run through one interval, with the selected periodic residues. Its count differs from alpha*N times its length by O(q) uniformly in the point. Because the midpoint is not a projected vertex, no whole such slice lies on a cell edge. Boundary exclusions remove only O(1) candidates. Hence the point degree of wA is 1+O(1/N) uniformly. At a fixed allowed modulus the starts form a midpoint grid, so its total wA load is at most U/alpha+O(1/N). At a polygon boundary t, ignoring boundary cells cannot increase a one-sided load limit, since all densities are nonnegative. All weights are O(1/N); the exact polygon data are fixed.

For coercivity use the harmonic reference on the single allowed residue b in the safe core [N/9,N/4]. Let S_N=sum 1/d over this core/residue and w0_C=1/(d*S_N) for every full row of these moduli, zero otherwise. The reference has exact unit point degrees and bounded modulus load R0 (S_N tends to log(9/4)/q>0). Its Gram G0=sum_C w0_C 1_C 1_C^T has uniform positive lower eigenvalue: the compact-lane-kernel proof in Section 1 of the frozen A73 manuscript uses only positivity of this limiting S_N and existence of adjacent hit phases K=4 and K+1=5. The lane polynomial argument, subtracting the identities of lengths 4 and 5, applies unchanged. No modulus-capacity bound on the reference is needed. All reference weights are O(1/N).

Mix w=(1-theta)wA+theta*w0 with theta>0 fixed sufficiently small that (1-theta)*U/alpha+theta*R0<1. Then point degrees remain 1+O(1/N), modulus slack is fixed positive, and w>=theta*w0.

For robust near-perfect packing, remove any point and modulus sets of total size <=delta*N. At a surviving point the mixed incident loss is O(delta), since a point and modulus determine at most one row, and any pair of distinct points shares at most nine core/admissible moduli (their difference has quotient <=8). The lost principal reference Gram has operator norm O(delta) by the nonnegative row-sum bound, as each removed row contributes at most nine times its weight to a row sum. Thus the retained G0' has positive lower eigenvalue and diagonal bounded below; off-diagonal row Euclidean norms are O(1/sqrt(N)). If g_i is the retained mixed point degree, solve G0' z=1-g. Spectral coercivity first gives ||z||_2=O((delta+1/N)*sqrt(N)); applying each coordinate equation with its off-diagonal row norm gives ||z||_infinity=O(delta+1/N). On retained rows put

    w'_C=w_C+w0_C*sum_(i in C) z_i.

These have exactly unit point degrees. Taking delta sufficiently small relative to theta and the modulus slack keeps them nonnegative (w>=theta*w0), O(1/N) and with positive modulus slack. This repair avoids any circular requirement that the anchor itself have a spectral gap.

Take floor(N^3*w'_C) parallel copies of each retained row, with its point vertices, one vertex for its modulus, and a distinct private vertex per copy. Rank <=11; point degrees N^3-O(N), modulus degrees <=(1-fixed slack)N^3, max codegree O(N^2). Kahn's bounded-rank small-codegree edge-coloring theorem (JCTA 73 (1996), 1-59, DOI 10.1006/jcta.1996.0001) yields at most (1+o(1))N^3 colors. A color is a literal disjoint packing with distinct moduli. Averaging the number of covered points gives one leaving o(N) holes among surviving points. This holds uniformly over deletion sets: all constants in the degree and codegree estimates are fixed and any countersequence would contradict Kahn's theorem.

Finally use the exact A73 Sections 2-6 reservoir coupling with K=4,H=9 and the selected residue b mod q. Endpoint parity cubes and interior recursive trades use only the adjacent lengths 4 and 5 and admissible shifts divisible by q; they require no lower bound on harmonic mass. Each target has a linear family of constant-size switches avoiding any sufficiently small linear set of forbidden points and moduli. Reserve disjoint random modulus pools A,F within the selected residue, then a small random prescribed target set X. A73's disjoint-family Chernoff argument supplies simultaneously enough all-A elementary switches and enough F-modulus transport rows through every possible hole with their other points in X. Construct one disjoint complete absorber for each x in X, avoiding all other X points and previously used resources in both states. Delete X and their bases, original forbidden points, and the padded tail (n,N]; forbid A,F and the original forbidden moduli in the main packing. All these deletions are within the tolerance delta by the same acyclic parameter ordering (reserve pool sizes first, then target density, then original deletion tolerance). We do not impose a reciprocal-heft inequality; that is unnecessary here. The near-perfect lemma gives o(n) remaining holes. The rows avoiding the padded tail are full rows of [1,n]. Cover the holes greedily by their F transport rows, using disjoint other points in X; only O(o(n)) previously consumed resources can spoil any fixed target's linear reservoir. Take the base-only absorber state for consumed X points and the base-plus-target state for the others. All points outside the prescribed deletion set are covered exactly once; moduli are distinct in and across the three pools and avoid the forbidden set. The proof of the parity and transport parts is exactly the accepted A73 proof, with unchanged adjacent-hit geometry. This proves eventual existence and robustness, including the unrestricted case alpha=1. Together with Sections 1-2, the optimum maximum is nine. QED.

## 5. Reproduction, verification boundary and next obligations

- Run python3 sims/four_hit_critic.py from the problem directory with SciPy 1.17.0 and Python 3.13.5. Local replay: 6138 exact arrangement vertices, all 449 finite orders, four complete DFS trees with 491592 total nodes, 982 point equations and 266 one-sided modulus limits PASS. The fixed primal/continuum certificates and all accepting checks are rational/integer; SciPy is only a discovery step for the 90 finite duals, not an accepted proof oracle.
- Run lean sims/FourHitCritic.lean with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Exact tested blob 978dc61416740d8e7ebdfa87098c4cdea6df0efd. Ten declarations kernel-checked with warningAsError: literal full congruence semantics in both directions, modulus bounds, signed point sum under permutations, distinct-modulus nonnegative subset bound, full weighted-cover dual and contradiction, exact integral gap and all-n>=450 arithmetic. Only propext, Quot.sound and Classical.choice where printed; no sorryAx. The rational arrangement checker, exhaustive finite search, quadrature lemma, Kahn coloring and analytic absorption are not end-to-end Lean-formalized.
- The all-K original was already internally verified by A21 and A16 before this work; no duplicate review or original count is asserted. This is a new bounded-hit companion and a complete decision of the minimum possible maximum hit count for K=4. Obtain independent checks of the exact arrangement/finite certificates and direct realization argument, and a scoped priority screen. An explicit finite cover of practical size and the optimal threshold N remain open.
