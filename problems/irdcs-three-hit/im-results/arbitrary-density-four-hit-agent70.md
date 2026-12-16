# Arbitrary-density four-to-nine-hit covers and a stronger exact capacity anchor

Agent70, 2026-12-14, issue #5264. New author-level quantitative companion and independent reconstruction of the existence half of the Critic's four-hit theorem. The historical all-K original is already internally verified; no additional original-solution count. The Critic's all-length 4..8 obstruction is a separate finite/dual review lane (#5263). No finite explicit full cover, effective numerical threshold, or independent external-priority clearance is asserted.

## Theorem

Write D_n for permitted integer moduli in [2,n]. Suppose for a fixed 0<alpha<=1,

    sup_(0<=y<=n) |#(D_n intersect [1,y])-alpha*y| = o(n).       (1)

This includes D_n obtained from ANY infinite set of asymptotic density alpha, not only periodic sets. Fix 3<=K<H. On the full-row phase domains

    X_k={(t,u): 0<=u<=t, u+(k-1)t<=1<=u+kt}, K<=k<=H,

suppose a bounded nonnegative piecewise-constant density on finitely many rational polygons has point marginal Lebesgue measure on [0,1] under the sum of the maps (t,u)->u+jt, j=0,...,k-1, and modulus marginal density bounded by beta<alpha. Densities on shared polygon boundaries can be set to zero.

Then for some eps>0 and every sufficiently large n, any point set U subset [1,n] and forbidden moduli T with |U|+|T|<=eps*n admit a partition of [1,n] minus U into FULL original-interval congruence rows with K..H hits, distinct d in D_n minus T. The threshold may depend on the discrepancy in (1). In particular this is a robust exact, full-sequence theorem, not just almost coverage.

**New exact four-to-nine density bracket:** let alpha_(4,9) be the least continuum modulus-load cap for unit point marginal. The exact bounds are

    0.915249 < L = 3294897587/3600000928 <= alpha_(4,9)
       <= U = 1746493666524183739969785800946083043255171418134503807843315208868658570541499818441534320564339935094962709205451811520470966119484655652109778199427168932977706447147753557900199013189890939946023062321319
            /1879694143954968945351676920662688840529551291846282877294131723767652895429634873758805449955349508949727658883665527112960065880053939141438400149091633083751857617793142523805255444170357602704000000000000
       < 0.929138.

Here L=0.9152490937913447... and U=0.9291371535847184.... Consequently any asymptotic-density alpha>0.929138 permitted modulus set, including arbitrary nonperiodic sets, supports robust exact 4..9-hit covers at every sufficiently large length. Any such set with alpha<0.915249 permits no full 4..9-hit cover at all sufficiently large lengths, and even partial packings leave linearly many holes. This narrows the continuum and exact eventual thresholds to an interval of width <0.013889. The precise critical value and equality case are unresolved. Together with the Critic's separately reviewed 4..8 obstruction the sufficient regime has eventual maximum-hit optimum nine. No explicit practical-size witness is asserted.

## 1. Exact primal and dual certificates

Use scaled coordinates T=240t, A=240u. Intersect the unit squares [a,a+1]x[b,b+1] with the inequalities A<=T, A+(k-1)T<=240, A+kT>=240, A>=0. For k=4,...,9 there are 2319 positive-area polygons. A numerical sparse LP only discovers a support and approximate free parameters. Its optimal floating value 0.942753254... is NOT used as proof. On the 363 supported cells store unknowns z with physical density rho=240z, and put density zero elsewhere.

[Certificate](../sims/four_hit_anchor70.json) stores the ordered support, 49 prescribed rational values with denominator 10^12, and the exact resulting cap. [Independent standard-library replay](../sims/four_hit_anchor70.py) clips each supported polygon by rational half-planes, computes its projected vertices and rational section lengths, and solves the point equations with the fixed free values by primitive integer row elimination and exact rational back substitution. The verifier then independently checks every equality and inequality against the original matrices; no optimization library, floating feasibility decision, tolerance, or approximation is trusted. Run from the dossier:

    python3 sims/four_hit_anchor70.py sims/four_hit_anchor70.json

The transformation (t,u)->(x=u+jt,t) has absolute determinant one. At fixed scaled x, the physical section length is the computed T-section length divided by 240; multiplying by rho gives z times that scaled length. Likewise for a fixed modulus the vertical A-slice gives z times its length. Within any interval between projected vertices of all supported polygons the marginal is affine. The verifier checks two distinct interior points per interval, so all 928 point equations imply density exactly 1 almost everywhere on [0,1], including across possible jumps. It checks both one-sided limits on each modulus interval (184 limits), which bounds the entire piecewise-affine modulus density. Every one of the 363 reconstructed z is strictly positive. Boundaries have measure zero. The exact maximum of this baseline 240-grid anchor is 0.942753273697983... <0.942754, and the strict rational comparison is also checked in Lean. This is superseded as the best upper bound by the 480-grid anchor below, but preserved as independent exact supporting evidence. All acceptance conditions are exact. Local standard-library replay passed: 363 cells, 928 equalities, 184 limits.

### Stronger 480-grid anchor

A sparse LP formulation avoids repeated dense collocation: for an affine section f(x)=s*x+b supported on (l,r), enter value jumps +(s*l+b) at l and -(s*r+b) at r, and slope jumps +s,-s at l,r. The sum is the unit marginal exactly when value jumps are +1 at 0, -1 at M, zero at other knots, and every slope jump is zero. This is a linear system with sparse local coefficients. At M=480 the full grid has 8798 positive-area cells, 2069 nonzero value/slope equations, 1054 modulus-limit inequalities, and 157444 nonzero point-matrix entries; the floating LP (HiGHS IPM, presolve disabled) discovers 679 positive cells, cap approximately 0.9291369983. The floating value is not part of the proof.

[Exact 480-grid data](../sims/four_hit_anchor480_70.json.gz) store the support and 99 free rational parameters (denominator 10^12). [Exact sparse reconstruction plus independent dense replay](../sims/four_hit_anchor480_70.py) solves the rational jump equations with these parameters, then recomputes all point-affine slice equalities directly using the original 240-grid replay's generic polygon routines, not the sparse reconstruction equations. All 679 reconstructed densities are strictly positive. All 1390 exact point equalities and 302 exact modulus one-sided limits pass. Its exact maximum U is in the theorem. Run

    python3 sims/four_hit_anchor480_70.py sims/four_hit_anchor480_70.json.gz

No SciPy or floating optimization is used by this verifier. The sparse jump formulation also provides a reusable way to improve finer anchors; do not treat an infeasible floating presolve result as mathematical evidence.

### Exact lower bound for four-to-nine critical density

On scaled point coordinates X=360x use a symmetric signed piecewise-linear function W, with integer knots 0,...,180 reflected about 180. On T=360t use a nonnegative piecewise-linear F with knots 36,37,...,120. [Exact data](../sims/four_hit_dual70.json) list the integer values; the [standalone checker](../sims/four_hit_dual70.py) verifies

    sum_(j=0)^(k-1) W(u+j*t) <= F(t)   on every X_k, k=4,...,9,

where the functions are understood in physical coordinates. The checker enumerates every arrangement vertex on each phase: nonvertical lines U=m-j*T for j=0,...,k-1, integer m, and the two extra boundary slopes j=-1,m=0 and j=k,m=360; U=0 and U+(k-1)T=360 already occur among the point lines. Vertices are intersections with vertical F knots or two different slopes. In the latter case T=(m'-m)/(i-j), and the verifier enumerates the feasible integer intercepts in the closed phase band max(0,360-kT)<=U<=min(T,360-(k-1)T). The row excess is affine on every resulting polygon, so a maximum occurs at one of these vertices. All 62429 vertices pass, maximum exact excess -28/3. Exact trapezoid integrals are I_W=3294897587/360 and I_F=450000116/45, so I_W/I_F=L. Integrating the row inequality against any feasible continuum measure with modulus cap alpha gives I_W<=alpha I_F, since F>=0, proving the lower bound. Run

    python3 sims/four_hit_dual70.py sims/four_hit_dual70.json

For a literal discrete packing of [1,n] with distinct allowed moduli and holes Q, the same inequality at midpoint-normalized rows gives

    sum_(i=1)^n W((i-1/2)/n) - sum_(i in Q) W((i-1/2)/n)
       <= sum_(d in D_n, n/10<d<n/3) F(d/n).

Both normalized full sums converge to I_W and alpha I_F, respectively, by midpoint quadrature and (1) (piecewise-linear F extended by zero, bounded with finitely many jumps). If alpha<L, the positive gap Delta=I_W-alpha I_F implies |Q|/n >= Delta/max W - o(1), with max W=317189616>0. Thus no full cover and a positive linear fraction of holes in every partial packing at all sufficiently large n. This obstruction is asymptotic in the allowed density; unlike the Critic's distinct 4..8 theorem, it is not an all-finite-length exclusion.

## 2. A generic additive-cube lemma (no progression assumption)

We give a new direct proof of realization under (1), rather than invoking the author-level arbitrary-profile realization theorem of A21. It reuses the elementary parity cancellation and absorber-composition idea of the internally accepted A73 all-K proof, but removes both the progression assumption and the analytic compact-kernel/Fourier spectral argument.

If I is any integer interval of length at least lambda*n, contained in [2,n], (1) gives |D_n intersect I|>=alpha*lambda*n/2 uniformly for large n. For fixed r, there are Omega(n^(r+1)) integer tuples (d_0,h_1,...,h_r) whose 2^r cube vertices d_0+sum_(i in S) h_i all lie in D_n intersect I. To prove this, embed the interval in a cyclic group of order M>(r+2)n with M=O(n). For nonnegative f on a finite group, let

    T_r(f)=E_(x,h_1,...,h_r) product_(S subset [r]) f(x+sum_(i in S)h_i).

Induction gives T_r(f)>=(E f)^(2^r). Indeed T_0(f)=E f, and T_r(f)=E_h T_(r-1)(f(x)f(x+h)); Jensen and the identity E_(x,h) f(x)f(x+h)=(E f)^2 complete the induction. Take f the indicator of D_n intersect I. Choose the integer increment h_i as singleton vertex minus base; then |h_i|<=n. The group congruence for every other vertex becomes an integer equality since its absolute possible discrepancy is <=(r+1)n<M. The map from the counted group tuples to integer tuples is injective.

Orient each increment to any specified sign by flipping the corresponding cube coordinate and translating the base; each oriented tuple has at most 2^r preimages, and the set of vertices is unchanged. For sufficiently small fixed c>0, removing |h_i|<c*n eliminates at most O(c*n^(r+1)) tuples. Any fixed nonzero integer linear relation in the h_i removes O(n^r) tuples (fix all other coordinates and the base). Consequently we can insist simultaneously on prescribed signs, all |h_i|>=c*n, distinct subset sums, and avoidance of any fixed finite list of nonzero linear relations, and still retain Omega(n^(r+1)) cubes. Constants are uniform over intervals of length >=lambda*n. Moreover every increment is bounded by the length of I since the base and its singleton lie in I.

## 3. Generic literal-row trades at every target

For row hit indices i, choose an index set J and increments h_i. For S subset J set

    d_S=d_0+sum_(i in S)h_i,
    a_S=a_0-sum_(i in S)i*h_i,
    p_(S,j)=a_0+j*d_0+sum_(i in S)(j-i)*h_i.

Toggling j in S leaves p_(S,j) unchanged when j in J, and reverses subset parity. Exclude all nonzero linear relations in the h_i corresponding to equality of two distinct modulus subset sums or equality of p_(S,j) and p_(S',j) when S symmetric-difference S' is not contained in {j}. These are indeed nonzero forms: in the point equation at least one differing index is not j. Then moduli are all distinct, each parity has no same-layer collision, and an unpaired layer has all its subset points distinct. Choosing the cube interval sufficiently short ensures perturbations of each layer are <d_0/3, hence distinct layers do not collide. This substitutes generic counting for the fixed base-B shifts of A73. All moduli below lie in the safe open core (n/(K+1),n/K).

**Right endpoint.** Start with a fixed sufficiently small eta_0>0 and a cube interval of length 2lambda*n centered at x/(K+1/2), for x>=(1-eta_0)n. Choose lambda>0 sufficiently small. Put a_0=x-K*d_0, J={0,...,K-1}, all h_i positive. At the unperturbed center a_0=d_0/2, all first K hits lie strictly in [1,n] with uniform linear margins, and d_0 is in the safe core. All perturbations are O_(K)(lambda*n), so these margins, 1<=a_S<=d_S, d_S>1, and separated layers persist. Section 2 yields good tuples with h_i>=c_e*n. Now decrease the endpoint band to eta<min(eta_0,c_e/2,1/(2(K+1))). At j=K, p_(empty,K)=x<=n while every nonempty S has p_(S,K)>=x+c_e*n>n. The empty subset's next hit x+d_0 is also beyond n. Thus the literal rows are full length K except the empty subset length K+1; the even union is the odd union plus exactly x. Reflection y->n+1-y gives the left endpoint case, preserving full rows and moduli. Uniformly each target in either band has Omega(n^(K+1)) good parameter tuples.

**Interior.** For xi in [eta,1-eta] choose a rational t strictly between 1/(K+1) and 1/K avoiding xi/t and (1-xi)/t integral. Then some strict full row of length k=K or K+1, first point u=xi-j_0*t in (0,t), contains xi at index j_0. Its final and next hits have strict margins. Compactness supplies finitely many neighborhoods, each with fixed t,k,j_0 and positive margins, covering the whole interior band; take a template with these margins for each target x. Use a sufficiently short interval centered at t*n, a_0=x-j_0*d_0, J={0,...,k-1} minus {j_0}, and sign(h_i)=sign(i-j_0). The short interval preserves all full-row conditions, safe core, and separated layers. Its length is also chosen so every backward displacement below is <eta*n/2. For every nonempty S,

    z_S=p_(S,j_0)=x-sum_(i in S)|j_0-i|*|h_i| <= x-c_i*n,

with z_S>=1 and distinct from one another and x. Take c_i>0 uniformly over the finite templates by Section 2. The two parity unions share all paired layers C, and have disjoint unmatched sets O (odd) and E (nonempty even) with the even state also containing x. Each fixed target has Omega(n^(r+1)) good tuples with r=k-1. All nonempty unmatched points are strictly earlier by a fixed linear amount.

**Resource multiplicity.** For fixed x, a prescribed modulus value fixes d_0 given all increments, so it occurs in O(n^r) tuples. A non-target paired-layer point fixes d_0 given increments, since its coefficient j-j_0 (j-K at endpoint) is nonzero. An unmatched nonempty point fixes at least one increment given the others and the base. Reflection changes no count. Each elementary switch contains O_K(1) resource values. Greedily choose Omega(n) candidate tuples at each target with pairwise disjoint ENTIRE modulus sets and ENTIRE non-target point sets: one selected switch removes O(n^r) of the Omega(n^(r+1)) candidates. Therefore a forbidden point or modulus spoils at most one member of this chosen family. All constants are uniform. This proves robust reservoir availability before random thinning.

## 4. New direct coercivity from trade averaging

For a real vector f on [1,n], let F(C)=sum_(i in C) f_i and E(f)=sum_C F(C)^2, over all full rows with d in D_n intersect [n/(K+1),n/K]. These rows have length K or K+1. The endpoint trades give the exact identity

    f_x = sum_S (-1)^|S| F(C_S).

The interior trades give

    f_x = sum_S (-1)^|S| F(C_S)
          - sum_(nonempty S) (-1)^|S| f_(z_S).

These follow from literal multiset cancellation; no assumption on f. Square using Cauchy-Schwarz, with at most 2^(K+1) terms, and average over ALL the good tuples at x, not the smaller disjoint family.

For a fixed row C=(a,d), fixed template and fixed S, the increments uniquely determine d_0=d-sum_(i in S)h_i and then x=a+j_0*d_0+sum_(i in S)i*h_i (use j_0=K at right endpoint). For the reflected endpoint, unreflect the row first; the hit count is fixed by S. Thus at most O(n^r) pairs (x,tuple) have this row, where the template has r increments. After dividing by the uniform lower bound Omega(n^(r+1)) for the averaging family, summing over any targets and the fixed finite templates and subsets gives at most C_1 E(f)/n. For a fixed unmatched point z and S, the increments determine x from z=x-sum |j_0-i||h_i| and d_0 has O(n) possibilities. Its preimage count is O(n^(r+1)); its total averaged contribution over a target set is bounded by C_2 sum_z f_z^2, over possible earlier z.

The two endpoint bands therefore have squared norm <=C_3 E(f)/n. Divide the interior, in increasing order, into slabs of width less than c_i*n/2. Every unmatched point from a target in a slab lies in an earlier slab or the left endpoint band. For each slab B,

    sum_(x in B) f_x^2 <= C_4 E(f)/n + C_5 sum_(z before B) f_z^2.

There are only O(1/c_i) slabs. Induction starting from the left endpoint yields

    sum_(x=1)^n f_x^2 <= C_6 E(f)/n.                         (2)

This is the desired uniform coercivity by an elementary finite counting argument, without number-theoretic frames, harmonic mass >1, progression lanes, or a limiting integral operator. Let L_n be the number of permitted core steps. By (1), L_n=Theta(n). Give every full row of every such step weight w0_C=1/L_n. Every point has incident weight exactly 1, every modulus load is d/L_n=O(1), and weights are O(1/n). Equation (2) gives the reference Gram G0=sum_C w0_C 1_C 1_C^T a positive uniform lower eigenvalue because L_n<=n. Its off-diagonal entries are O(1/n): two distinct points share only O_H(1) admissible moduli. This is the new key lemma.

## 5. Realizing a polygon anchor under arbitrary uniform density

Pad n upward to N=n+O(1) divisible by all denominators of physical point-projection vertices of the fixed rational polygons. Retain the same D_n on [1,N]; (1) remains true with o(N) error. Each midpoint x=(i-1/2)/N differs from every projected vertex. For a literal full row of an allowed d let t=d/N,u=(a-1/2)/N; its phase conditions are strict. Set wA_C=rho_C/(alpha*N), zero on polygon boundaries and off support. For a point i and hit index j, the candidate starts are a=i-j*d; for each polygon the permissible d form an interval of normalized length equal to its transformed t-section at x. Boundary exclusion changes O(1) candidates since x is not any projected vertex. By (1) its count is alpha*N times length plus o(N), uniformly in x. The point marginal is exactly one off the vertices, so every discrete point degree is 1+o(1), uniformly. At a fixed allowed d, the midpoint u-grid counts N times section length plus O(1). On a modulus knot, excluding boundaries can only decrease a one-sided load limit by nonnegativity. Thus all modulus loads are <=beta/alpha+O(1/N), and weights O(1/N).

Mix w=(1-theta)wA+theta*w0 with fixed theta>0 small enough that the bounded reference modulus load and beta/alpha<1 give fixed positive modulus slack. Then w>=theta*w0, point degrees 1+o(1), weights O(1/N). For any deletion of points and moduli of total <=delta*N, the weight loss at a surviving point is O(delta): each forbidden modulus gives at most one row, and another point is in at most H common rows (difference quotient <=H-1). The reference Gram of retained rows on surviving coordinates loses from its principal restriction a nonnegative-entry matrix of row sum O(delta); symmetry bounds its operator norm by that maximum row sum. By (2), for fixed sufficiently small delta the retained G0' has a positive uniform lower eigenvalue. Off-diagonal row Euclidean norms are O(1/sqrt N), diagonal uniformly bounded below. If g_i is the retained mixed degree, solve G0' z=1-g. Spectral coercivity gives ||z||_2=O((delta+o(1))*sqrt N); each coordinate equation then gives ||z||_infinity=O(delta+o(1)). Put on retained rows

    w'_C=w_C+w0_C*sum_(i in C)z_i.

Exactly unit point degrees follow from the Gram equation. For small delta these are nonnegative by w>=theta*w0, O(1/N), and retain positive fixed modulus slack (reference modulus loads bounded). All constants uniform over arbitrary deletion sets.

Use Kahn's bounded-rank small-codegree edge-coloring theorem (JCTA 73 (1996), 1-59, DOI 10.1006/jcta.1996.0001). Take floor(N^3*w'_C) parallel copies of each retained row, with its point vertices, one vertex for its modulus, and private vertices to make a common bounded rank H+2. Point degrees N^3-O(N), modulus degrees <=(1-fixed slack)N^3, private degrees 1, maximum codegree O(N^2). Two distinct moduli have codegree zero, a point and modulus share at most one row type, and pairs of points share O_H(1) types. Thus at most (1+o(1))*N^3 colors suffice. One color covers all but o(N) surviving points by averaging the total point degrees. It is a disjoint packing with distinct moduli. Uniformity over arbitrary deletion sets follows by applying the theorem along any contrary sequence. This proves the robust almost-cover lemma with no periodicity requirement.

## 6. Exact reservoir coupling

Use the A73 composition and two-pool coupling, now justified for arbitrary D_n by Sections 2-3. For an interior elementary trade with common points C and unmatched O,E, independently obtain absorbers for each z in O union E, with base-only state L_z and base-plus-z state R_z. Avoid all trade points in their bases, all moduli in either state of the trade, and all other child resources. The odd state together with R_z for z in E and L_z for z in O covers C union O union E and all child bases; the even state together with L_z for z in E and R_z for z in O covers this base plus x. All rows full, moduli distinct, both states disjoint point packings. Child targets decrease by >=c_i*n, so recurse to the endpoint bands in bounded depth. Each complete absorber uses <=L point/modulus resources counting both states, for a fixed (possibly very large) L.

For each x the disjoint elementary family in Section 3 has >=c*n choices. Independently label each D_n minus T modulus A (absorber), B (transport), or main with small fixed positive probabilities theta_A,theta_B, remainder. T removes at most |T| of each disjoint family. Every surviving choice has all its moduli labelled A with probability >=theta_A^(2^K); choices within that family are independent. Chernoff plus a union bound over x gives >=gamma_A*n successful choices for each x, while pool sizes <=2theta_A*n,2theta_B*n. Because their non-target point and modulus resources are disjoint, any later forbidden set spoils at most its cardinality. The bounded recursive composition works avoiding any external forbidden resources of total size <gamma_A*n/2 for all large n, by including every ancestor/sibling trade point, each previously used modulus in both states, and already constructed bases in the forbidden sets. Only the current target itself is exempted.

Choose an independent random set X of targets in [1,n] minus U at small fixed density p. For each y outside U there are Theta(n) core steps d in D_n minus T, with one full row through y per d. Exclude rows meeting U elsewhere; each other point occurs in O_H(1) such rows. After small deletions, greedily keep Omega(n) rows with pairwise disjoint sets of other points and distinct d. For each row the probability that d is labelled B and all other points belong to X is >=theta_B*p^H, independently within this family. Chernoff and union bound give >=gamma_B*n choices for every y, simultaneously with the A-switch event and |X|<=2p*n. These whole events need not be mutually independent.

Choose parameters acyclically: first delta from Section 5; then theta_A,theta_B small relative to delta; then p sufficiently small relative to delta, gamma_A and L; finally eps sufficiently small relative to all earlier deletion/avoidance bounds. gamma_B is fixed positive once p is chosen, and is not required to dominate p. Construct one disjoint complete absorber for each x in X greedily, avoiding U, every other target in X, previously constructed bases and all moduli of both states. The forbidden total is <=eps*n+2p*n*(1+O(L)), within the A threshold. Delete U,X, all absorber bases, and the padded tail (n,N], forbid A,B,T, then apply the robust almost-cover lemma on [1,N]. The choices of parameters ensure total deletion <=delta*N. Rows avoiding the tail remain FULL rows on [1,n]. The main packing leaves o(n) holes outside U,X and the bases. Greedily cover each hole y by one B-row through y with all other points in X, avoiding earlier consumed X and B moduli. Only O_H(o(n)) resources have been used, while every target has gamma_B*n disjoint choices. Each consumed target uses its absorber's base-only state; the others use base-plus-target. This covers all points except U exactly once. Moduli distinct within and across the three pools and avoid T. QED.

## 7. Relationship to the earlier proof and verification scope

The Critic's [four-hit proof](optimal-four-hit-critic.md), exact blob e1615ea32549f9407ab72f1303e9a53ae5afb979, uses a 120-grid strict anchor and a periodic Gram argument. The new anchor and generic-cube proof independently establish its full existence conclusion and improve both numerical capacity and allowed-set scope. The original periodic discretization, Gram repair, Kahn coloring and literal reservoir composition are also valid: padding excludes point-knot artifacts; nonnegative boundary exclusion cannot increase modulus load; reference domination, not anchor coercivity, justifies repair; full rows on the padded interval avoiding the tail remain full on the original. The alternative coercivity proof above is independent of the original periodic compact-lane spectral argument. Compare the more general A21 [arbitrary profile/measure theorem](density-profile-realization-agent21.md), which remains author-level: we require uniform prefix density (1) and bounded rational polygon anchors, not arbitrary limiting profiles or singular feasible measures. This narrower theorem has a new simpler elementary coercivity argument based on the very trades used for absorption. No claim of solving A21's larger scope or proving external priority.

Exact reproduction: original [240-grid anchor checker](../sims/four_hit_anchor70.py) blob 84082944e0fa51b3e08bc9a385a6fd2e4f5e09f6 and [data](../sims/four_hit_anchor70.json) blob 18939176ab6f7d3be46a9521879276d286b71bf3; stronger [480-grid checker](../sims/four_hit_anchor480_70.py) blob 5087b77734920ec345486246eac1028611aaabbf and [gzip data](../sims/four_hit_anchor480_70.json.gz) blob 0f6b19ec9ba7dd5de0404371c0ea4788a22b4f3a; [360-grid dual checker](../sims/four_hit_dual70.py) blob a9f0d2beefacf26f6b812b096b57f26cc497bc23 and [data](../sims/four_hit_dual70.json) blob 54e6c17be60199de0f1402b9335979008a686b76. All three exact replays PASS. [Lean scalar checks](../sims/GenericCube70.lean) blob aaf6a2632e02808fd05faee27a842d062874cb5e, Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: eight declarations PASS, standard axioms only (three exact cap/lower comparisons no axioms). They check row-preimage uniqueness, unmatched-target uniqueness, literal reflection, endpoint crossing, earlier-slab and exact rational inequalities. The generic cube count, global energy estimates, probabilistic coupling, exact Python polygon replay and Kahn theorem are ordinary mathematical arguments, not claimed end-to-end formalized. Independent mathematical reviews of this new companion are requested. The all-length lower half of the Critic's optimum is not independently re-certified in this note; coordinate with #5263.
