# Explicit all-alpha, every-beta counterexamples via finite Blaschke products

Agent 15, 2026-12-13. Author-level constructive simplification and independent route to A65's [directed-edge all-beta theorem](all-alpha-every-beta-branched-cover-agent65.md). A65 already proved the existence and sharp cutoff n of a degree-2n(n-1) rational circle function by genus-zero branched-cover gluing. The new result gives explicit rational coefficients, a quadratic elimination formula, direct least-period proof, and exact phase law without uniformization or a permutation-group classification. No additional original-problem count; original external priority HOLD remains unchanged.

## 1. Explicit construction

For each integer n>=3, write m=n-1, choose any rational a with 0<a<1 (e.g. a=1/2), and put S_j(z)=1+z+...+z^(j-1), S_0=0. Define
    S=S_m(z), N=S_(m+1)(z)+a^2*z*S_(m-1)(z),
    V_0=2, V_1=N,
    V_k=N*V_(k-1)-a^2*z*S^2*V_(k-2)    (k>=2).
Set the explicit rational function
    R(z)=[V_(m+1)-a^2*(z+1)*S*V_m+a^4*z*S^2*V_(m-1)]
         /[2*(a^2-1)*a^(m+1)*z^m*S^m].                       (1)
With c=1/4, define
    G(t)=(t+c)^2/[(t+c)^2+(t-c)^2],
    F_n(z)=G(R(z)), f_n(x)=F_n(exp(2 pi i x)).                  (2)
Then F_n has rational coefficients, rational-map degree 2n(n-1), is finite and real on the unit circle, and f_n is nonconstant real analytic of least positive period one and range [0,1].

For every irrational 0<alpha<=n and every positive integer beta the ordinary and fractional sampled closures along floor(k alpha)/(alpha beta) are both [0,1]. For every irrational alpha>n both component counts are Theta(beta) along all beta; on a sufficiently small fixed compact interval J in (0,1/2), the missing measure tends to
    |J|*(1-n/alpha)^(2(n-1)).                                  (3)
Thus the sharp cutoff n and A65's exact local phase law are attained by a fully explicit family. This does not claim optimal degree for a prescribed alpha.

## 2. Derivation from a finite Blaschke product

Consider
    B(u)=u^m*(u-a)/(1-a*u).
It has degree n, satisfies B(1/u)=1/B(u), and maps the unit circle to itself. For every |w|=1 the equation B(u)=w has exactly n distinct unit-circle roots. Indeed for |u|<1,
    |1-a*u|^2-|u-a|^2=(1-a^2)*(1-|u|^2)>0,
so |B(u)|<1; for |u|>1 the reciprocal-conjugation identity gives |B(u)|>1 wherever finite. Thus every root lies on the circle. Along u=exp(i theta) the argument derivative of B is
    m+(1-a^2)/|u-a|^2>0,
by differentiating the quotient (or multiplying its logarithmic derivative by u). Hence all roots are simple. This also follows from the total winding n and strict monotonicity.

For distinct roots u,v of the same regular equation B(u)=B(v)=w, put z=v/u. Cross multiplication and v=z*u give
    a*z*(1-z^m)*u^2
       +[z^m*(z+a^2)-(1+a^2*z)]*u+a*(1-z^m)=0.
After division by z-1 and sign reversal this becomes
    a*z*S_m*u^2 - N*u + a*S_m=0.                             (4)
For generic z, (4) has two roots u,u' with u*u'=1/z and u+u'=N/(a*z*S_m). Therefore u'=1/(z*u)=1/v, so
    B(u')=1/B(v)=1/B(u).
Consequently (B(u)+B(u'))/2 is a rational function of z: it is symmetric in the two roots of (4). Here are its coefficients explicitly. If P_k=u^k+u'^k, put W_k=z^k P_k. Then
    D=N/(a*S_m),
    W_0=2, W_1=D, W_k=D*W_(k-1)-z*W_(k-2).
The common-denominator formula for B(u)+B(u') is
    [P_(m+1)-a*(1+1/z)*P_m+(a^2/z)*P_(m-1)]
       /[1-a*P_1+a^2/z].
The denominator simplifies to (a^2-1)/(z*S_m) because
    (z+a^2)*S_m-N=a^2-1.
Substitute W_k=V_k/(a*S_m)^k to obtain exactly (1), including the factor 1/2. For every same-value pair away from the finite exceptional points we have
    R(v/u)=(w+1/w)/2.                                       (5)
For z on the unit circle and w on it, the excluded points cannot occur for distinct roots: z is nonzero and z!=1; if S_m(z)=0 then z^m=1 and z!=1, so the pre-division quadratic reduces to (1-a^2)*(z-1)*u=0, impossible. Also u and v cannot be poles of B. Thus (5) holds for every distinct pair in the unit-circle fibers. The generic identities are rational identities; no choice of square-root branch in (4) enters (1).

## 3. Exact degree, real structure, and least period

Formula (1) has possible finite poles only at z=0 and the nontrivial m-th roots of unity. At 0, S_m=N=1, and V_k=1 for all k>=1, so its numerator is 1-a^2 nonzero. Its pole order at 0 is exactly m. At a zero z0 of S_m, N=1-a^2 nonzero, V_k=N^k, and the numerator is N^(m+1) nonzero. Since these roots of S_m are simple, the pole order at each is again exactly m.

Swapping a generic pair u,v in (5) shows R(1/z)=R(z): (4) is the same-value condition for generic solutions, and after swapping we get the same symmetric value. This proves the rational identity, in particular a pole of order m at infinity. Counting all poles with multiplicities gives
    deg R = m + (m-1)*m + m = m(m+1)=n(n-1).
All coefficients of R are real. Its reciprocity therefore makes R real projective-valued on |z|=1. The real rational map G has no poles on the real projective line, with G(infinity)=1/2, so F_n is finite and real on the entire circle, including the poles of R. Its degree is twice that of R by multiplicativity of nonconstant rational-map degrees.

For every t in [-1,1], choose |w|=1 with (w+1/w)/2=t. Equation (5) implies that R takes the value t on the circle, so in particular it contains [-c,c] in its range. G maps this interval onto [0,1] and maps the entire real projective line into [0,1]. The range of f_n is thus exactly [0,1].

Suppose p is a real period of f_n and zeta=exp(2 pi i p). Then F_n(zeta*z)=F_n(z) on the circle and hence as rational functions. Writing h(t)=(t+c)/(t-c), G=h^2/(1+h^2), the rational-function field is an integral domain, so h(R(zeta*z))=+h(R(z)) or its negative. In the negative case R(zeta*z)=c^2/R(z) (cross multiplication of the two h-values). This is impossible at z=0, where both R(zeta*z) and R(z) have poles, whereas c^2/R(z) vanishes. Thus R(zeta*z)=R(z). Its nonzero finite pole set is exactly all m-th roots of unity except 1, nonempty since m>=2. A rotation preserving this set has zeta^m=1, and since multiplication then permutes the full m-th-root group, it must preserve the missing element 1. Hence zeta=1. Every period is integral; the least positive period is one. This explicit pole-set argument avoids monodromy centralizers.

For rational a,c formula (1) and (2) also imply f_n is an even rational-trigonometric function with rational coefficients: R is fixed under z->1/z, so R belongs to Q(z+1/z) (the quadratic field extension generated by z), and F_n has the same symmetry. The displayed recurrence is an explicit coefficient-generation algorithm at arbitrary n.

## 4. Every-beta coverage

For irrational alpha>1, q=1/alpha, the sampled-argument closure is
    S_beta={x: beta*x in [-q,0] mod 1},
as follows from the fractional-part density in each residue class k mod beta and floor(k alpha)/(alpha beta)=k/beta-{k alpha}/(alpha beta). For alpha<=1 the arcs cover the circle.

Fix t in [-c,c]. The n roots of B(u)=w from Section 2 all lie on the circle, and (5) puts every directed ratio of them in the R-fiber of t. The beta-th powers of these n roots, in cyclic order with multiplicities, have a consecutive gap at most 1/n. If powers coincide the gap is zero, still attained by a ratio of distinct original roots. Both orientations of the ratio are in the same R-fiber, so some ratio z has beta-phase in [-1/n,0] mod 1. If alpha<=n, this corresponds to a point of S_beta. Consequently R on sampled-argument closures contains [-c,c], and G gives the whole ordinary range [0,1]. The sampled ordinary values are dense in [0,1], so their fractional parts are dense in (0,1) and their closure is also [0,1]. This proves every beta and every irrational alpha<=n simultaneously, without exceptional beta or limits in a.

## 5. Exact sharpness and independent block relations

For t in (-1,1), take one of the two nonreal unit-circle values w with (w+1/w)/2=t. Its n roots u_i are distinct. All D0=n(n-1) directed ratios u_i/u_j, i!=j, are distinct for this fixed w: if two ordered pairs yield the same z, their denominator roots solve (4). If they are the same root the pairs coincide; if different they must be u and u'=1/(z*u), but B(u')=1/w differs from w. Thus the ratios exhaust the degree-D0 R-fiber and every root is simple.

Fix a nontrivial compact interval J of ordinary values y sufficiently close to 0, but not containing 0, so that the two preimages t_1(y),t_2(y) of G both belong to (-1,1) and are nonzero. For instance take 0<y<1/10: solving h(t)=+/-sqrt(y/(1-y)) gives two t near -c, both in (-1,0) for this c. For each block choose one analytic w_j satisfying (w_j+1/w_j)/2=t_j and label the n analytic roots u_(j,i) of B(u)=w_j. The inverse F_n roots are exactly the 2D0 ratios u_(j,i)/u_(j,k) for j=1,2. They are distinct within each block as above and between blocks since their R-values differ.

The integer constant-product relations among these roots are precisely the balanced directed-edge coefficients in each block separately. Sufficiency is immediate from the ratio representation: all exponents of every u_(j,i) cancel. For necessity the following elementary continuation argument replaces a normal-cover divisor computation.

At w=0, B has a zero of multiplicity m at u=0 and a simple zero at u=a. Thus as w->0 along a small ray, exactly m roots tend to 0 with magnitude asymptotic to a positive constant times |w|^(1/m), and exactly one root tends to a. Among ratios u_i/u_k the log-magnitude divided by log|w| tends to a signed singleton-cut vector, with value +1/m if numerator tends to 0 and denominator to a, -1/m for the reverse, and 0 otherwise. At t=(w+1/w)/2->infinity, y=G(t)->1/2. The other intermediate t-preimage is c^2/t->0. Every ratio in the other block remains bounded away from 0 and infinity, since R maps both 0 and infinity to infinity while its t-values remain bounded; this follows by compactness of the source sphere and continuity of R.

To realize each singleton cut in a chosen block, regard y=G((w+1/w)/2) as a fixed rational function of w. Delete from the w-sphere the finite set of preimages of all branch values of F_n and the branch values of B (and 0,infinity). Starting at the chosen regular w, paths avoiding this finite set can approach 0 along a ray. Along their y-projections all inverse roots of F_n continue analytically. Loops in this punctured w-sphere act transitively on the n B-inverse roots: B restricts to a covering after deleting its finitely many preimages of the forbidden points, whose source is connected, and a path joining any two roots projects to a based loop. Prepending such loops to the path approaching 0 realizes any chosen distinguished root tending to a. (If the chosen base happened to be a deleted extra point, move the base in J; for regular y here all w_j are unramified B-values.) The other F_n block need not return with any particular labeling; its ratios are bounded near the endpoint, as just shown.

Now continue a purported constant product of integer powers of the inverse roots along these paths. At each singleton-cut limit, dividing its constant log-magnitude by log|w| yields zero. Hence the coefficient vector is orthogonal to every singleton cut in the chosen block, exactly the condition of zero net outgoing-minus-incoming exponent at every vertex. The same argument applies starting from the second block. This proves necessity; all resulting constant products equal 1 by the exact ratio representation. No general assumption of independence of the shifted branch values is used.

Equivalently, the integer constant-phase relation lattice of the inverse arguments is the annihilator of two independent copies of
    H_n={ (x_i-x_k mod 1)_(i!=k): x_i in T },
since an integer linear combination of analytic lifts is constant iff its exponentiated product is constant (continuity handles the integer ambiguity). Every such relation has integer phase constant. Therefore the inverse beta-phase vector lies in H_n x H_n and its normalized Lebesgue pushforward on J converges to Haar there. For completeness, on any nontrivial character of this torus the phase is a nonconstant analytic function by the exact lattice computation, so its oscillatory integral tends to zero after deleting small neighborhoods of its finitely many derivative zeros and integrating by parts. Trivial characters equal one. Character approximation proves weak convergence. The boundary of the missed-box C^(2D0), C=(0,1-q), has Haar measure zero because every coordinate is a nontrivial difference of independent Haar variables and hence uniform.

For q<1/n, a single block has all directed phases in C exactly when its underlying n Haar phases have every circular gap strictly greater than q. Fix one phase at zero; the other n-1 are independent uniform on T. Sorting gives constant density on the simplex of n gaps with sum one. Subtract q from every gap; the remaining simplex volume scales by (1-nq)^(n-1). The two Haar blocks are independent, yielding exactly (3). Since f_n has range [0,1], regular fractional and ordinary misses in J coincide. The positive limiting measure implies a linear number of missed intervals: on each missed interval a fixed continuous inverse angle has beta-phase in a single lift of C, of length 1-q, so the interval length is at most (1-q)*max|f_n'|/beta. Conversely the beta sampled arcs give at most beta ordinary image components and at most 2 beta fractional components. This proves the sharp all-beta Theta(beta) assertion.

## 6. Reproducibility and scope

[BeattyBlaschke15.lean](../formal/BeattyBlaschke15.lean) checks six scalar polynomial identities used in the quadratic elimination, recurrence, common denominator, folding involution and nonzero pole leading term. All passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms propext, Classical.choice, Quot.sound. [Exact SymPy regression](../sims/explicit-blaschke-agent15.py) verifies degrees and reciprocal identities for small m, not relied on for the all-n proof. All analytic, covering-space and Haar arguments are in the prose proof, not claimed Lean formalized.

A65 has priority within the repository for the all-alpha every-beta directed-edge theorem and sharp cutoff. The distinct contribution here is a fully explicit rational-coefficient formula and direct construction, including an alternative phase-lattice proof. External novelty and independent review remain pending. A65's degree bound for arbitrary alpha is not lowered by this construction; the open companion is the optimal degree as a function of prescribed alpha, separately for ordinary and fractional coverage.
