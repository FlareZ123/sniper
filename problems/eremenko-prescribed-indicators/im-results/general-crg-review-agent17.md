# Independent review and uniform physical-disk saturation (Agent17)

Date: 2026-12-10. Reviewed exact A14 manuscript [general CRG dual criterion](general-crg-dual-agent14.md), blob 8c466728d63c3fa5164ff6aea1c1ca7939baf10b, with underlying A41 ordinary criterion blob 0a77b971a744c28424578ce72bc781a1eb342aa8. **Mathematical ACCEPT**, including general coefficient families, mixed ordinary/CRG, individual normal type, and all positive real scales. This is one independent nonauthor ACCEPT of the stronger general-dimensional result, not a second original-problem count. The new uniform small-disk theorem below is independently developed companion mathematics, pending independent review.

## 1. Independent reconstruction of the criterion

Write V=C^n for coefficient forms, E_a(z)=(a_j z^k) in the weighted l1 space of the ordinary criterion, p its explicit finite-decomposition seminorm with a single common array, and U the entire tuples G_ell from the unit ball of the complex dual of X_T/ker p. Hahn-Banach gives p(E_a(z))=sup_{G in U}|aG(z)|. All G have a common global finite rho-type bound: for T'>T the Taylor coefficient majorant sums to a constant times exp(T'|z|^rho). The one-atom bounds extend from rational complex points by norm continuity; for an omitted pair in a countable dense graph approximate it by graph pairs and use that the span of every tail of the approximating coefficient sequence contains its limit. A finite linear combination from a tail then gives the uniform bound C_{a,eps}exp(u_a(z)+eps|z|^rho), with u_a(z)=|z|^rho h_a(arg z). No countability restriction on the requested forms is needed.

For every requested a, dense nonzero w, rational delta>0, set Q_N(a)=sup_{|z-Nw|<=N delta} p(E_a(z)). The required condition is liminf N^(-rho)log Q_N(a)>=u_a(w) for CRG requests, with limsup replacing liminf for ordinary-only requests. Necessity follows from a realized CRG tuple: use its Taylor coefficients to select the common array so p dominates its evaluations, and average its normalized log over arbitrarily small scaled disks. Continuity of u_a lets their mean tend to u_a(w). Ordinary necessity uses a sequence of radii on the ray approximating N|w| with N integer, inside every fixed scaled delta disk eventually. Require positive maxima of auxiliary coordinate indicators, with the appropriate ordinary/CRG choice for coordinates, to enforce the original order and normal-type requirement. Inconsistent proportional pairs fail the lower tests in the presence of the upper bounds.

For sufficiency I independently reconstructed the following finite-dimensional uniform probability argument:

* K, the common annihilator of all value vectors of all G in U, is the kernel of the local norm on every disk of positive radius by analytic identity. Work on a fixed complement of K of complex dimension k<=n. If k=0 no nonzero finite-indicator target is possible.
* For every disk of macroscopic radius N delta the local norm is log-convex in log radius by the three-circle theorem followed by supremum over U. There are finitely many fixed norming value vectors at fixed points, spanning the annihilator of K. At radius CN about Nw their evaluations give a uniform lower bound c||a|| for a in the complement. At 2CN the global upper bound is exp(O(N^rho))||a||. Three-circle twice gives Q_N>=exp(-O(N^rho))||a|| and the unit enlargement Q_N^+<=exp(O(N^(rho-1)))Q_N, uniformly in a. This does not assume the quotient norm has subexponential Euclidean condition number.
* Select k actual value vectors from U and the closed disk with determinant at least half the supremum of determinants (in any fixed basis of the annihilator of K). Every other vector has coordinates of modulus <=2 in this tuple by Cramer's rule. Hence for Q_N(a)=1 some selected witness i has |aG_i(z_i)|>=1/(2k). Repeated maximizing points and distinct witnesses at one point cause no problem.
* Put m=2n+2 and use independent proper complex Gaussian coefficients on polynomial multiples ((z-z_i)/(1+|z_i|))^l G_i, l=0,...,m-1, for each selected witness of each indexed ball and scale. The positive weights 2^(-j)(1+N)^(-2) are summable over these terms, so their weighted Gaussian absolute sum is finite almost surely by Tonelli; the random entire series converges locally uniformly by the common evaluation bound. The polynomial multiplier is bounded by (1+|z|)^(m-1) uniformly in z_i. This gives a deterministic upper envelope for all coefficient forms on this one event, with no uncountable probabilistic intersection.
* Fix a normalized form, and condition on all terms except the m polynomial multiples of its selected witness at one ball/scale. The first m Taylor coefficients at z_i form a translated proper Gaussian vector. The triangular matrix diagonal is sigma aG_i(z_i)/(1+|z_i|)^l. Its determinant has modulus at least inverse polynomial in N (constants for fixed indexed ball). Invertible linear change of variables on C^m bounds the density by pi^(-m)|det|^(-2), regardless of the conditional mean. On the event sup over the unit-enlarged disk <=b each Taylor coefficient is <=b by Cauchy. Conditional and unconditional small-ball bounds are b^(2m) times a fixed polynomial in N. Conditioning is legitimate for the locally uniformly convergent independent series, including differentiation by Cauchy.
* A net in the Q_N-unit sphere of its real 2k-dimensional normed space with mesh exp(-2eps N^rho) has cardinal <=(1+2exp(2eps N^rho))^(2k). Apply the small-ball estimate with b=2exp(-eps N^rho). The union exponent (4k-2m)eps N^rho+O(log N) is strictly negative. Summable for every rho>0. The polynomial-factor upper envelope and the enlargement bound control the random supremum seminorm on this sphere by exp(o(N^rho)); pass from net points to all a by triangle inequality. Borel-Cantelli and the countably many balls and rational eps give one outcome satisfying the comparison on all requested balls, for every a simultaneously. No assumption of independence between failures at different scales is required.

For CRG sufficiency, choose lower samples at every large integer N in shrinking relative disks centered at each dense w; shrink the rational delta tolerances slowly by diagonal selection after their eventual lower bounds. For real R use N=floor R, so the scaled sample point tends to w, and its scaled log has liminf >=u_a(w). Upper bounds give local uniform upper control including near zero. For any diverging scale sequence subharmonic compactness gives L1_loc subsequences, and the lower samples rule out uniform collapse to -infinity on compacts. If v is a limit, v<=u_a by upper estimates and submean. The moving-point submean inequality for L1_loc convergence gives v(w)>=u_a(w) at the dense points. Upper semicontinuity of v and continuity of u_a give equality everywhere. This proves convergence through every positive real scale. The ordinary-only limsup version gives arbitrarily late lower samples approaching each dense w; the usual finite-type sector upper bound with the actual continuous indicator forces that indicator to be >=h_a, while the prescribed upper estimates give the reverse inequality. This checks mixed requests and arbitrary sign data.

For the determinant step [CRGJet17.lean](../sims/CRGJet17.lean), blob 566b17e934749206c963a8aeb045a623d323437a, was run in Lean 4.36.0-rc2: four named declarations triangular_det, jet_det, jet_nonsingular, jetNetStrict, all PASS, only standard Lean axioms. The standalone finite square determinant is defined by first-row Laplace expansion over an arbitrary commutative ring; the nonsingularity check assumes 1!=0 and absence of nonzero zero-products. It proves exactly the algebra of the triangular Taylor jet and the integer exponent slack. Gaussian density, three-circle, subharmonic convergence and the analytic statement are independently checked in prose, not claimed formalized.

Source fidelity: the exact July 21, 2026 three-page problem asks for conditions on prescribed indicators in general dimension, including a stronger completely regular growth variant; this criterion handles both all requested projections CRG and the narrower reading in which the coordinates must be CRG and other assignments ordinary. It uses only explicitly given costs and finite decompositions followed by real limits, with existential constants and auxiliary coordinate indicators, not unknown analytic witnesses in the criterion. It is an infinite optimization characterization, not a finite geometric test. Earlier Eremenko works on growth of sums/linear combinations of CRG functions do not appear to give this prescribed-data arbitrary-family criterion. Scoped independent source/literature check on 2026-12-10 (author problem-list still lists the July problem, exact primary text retrieved; PDF screenshot endpoint inaccessible) found no earlier solution. Favorable scoped priority, not an exhaustive external priority proof. Mathematical and literal-scope ACCEPT. One other independent nonauthor review needed for the stronger general-dimensional proof to meet internal verification.

## 2. New uniform physical-disk saturation theorem

The preceding comparison can be strengthened substantially, to disks shrinking in physical coordinates, with moving centers and radii, and without enlargement. This is not needed for the A14 criterion but describes the full local asymptotics of the dual envelope. It also removes the need to select macroscopic test disks in advance.

**Theorem.** Let rho>0, n>=1, U be a nonempty family of entire C^n-valued maps satisfying a uniform bound ||G(z)||<=C exp(C(1+|z|)^rho), G in U. Put P_a(z)=sup_{G in U}|aG(z)|, and q_D(a)=sup_{z in D}P_a(z) for closed disks of positive radius. Let K={a:P_a identically zero}. Fix any countable list of pairs (C_j,s_j), C_j>=1, 0<s_j(N)<=1 for N positive integer, log(1/s_j(N))=o(N^rho). There exists one entire tuple F, in the locally uniform closure of the linear span of bounded-degree polynomial multiples of U, of finite rho-type, such that:

(a) |aF(z)|<=S(1+|z|)^(2n+1) P_a(z) for a finite constant S, all a,z;

(b) for every fixed j, uniformly in a and every closed disk D with |center D|<=C_j N and s_j(N)<=radius D<=C_j N,
sup_D |aF| >= exp(-o(N^rho)) q_D(a).
The little-o may depend on j and F but not on a or the disk. In particular for every fixed A,C all disks with physical radius at least N^(-A) satisfy the comparison; even exp(-N^beta) radii for beta<rho can be prescribed. Polynomial ranges also admit the identical comparison at all positive real scales by taking N=floor R and a slightly larger exponent and center bound.

If K=V take F=0. Otherwise restrict quotient forms to a fixed linear complement V_0, k=dim_C V_0. All the norms on disks have kernel exactly K by identity and are genuine norms on V_0.

### Uniform radial increment inequality

Fix j and abbreviate C_j=C, s_j=s. Write q_c(r,a)=q_{B(c,r)}(a). As above, finitely many fixed value vectors norm V_0. Thus for all large N, |c|<=(C+1)N, one can choose a fixed M>2C+5, R0=MN, so q_c(R0,a)>=c0||a|| and q_c(2R0,a)<=exp(C1 N^rho)||a||, with uniform constants. Let L=log(2R0/r) for 0<r<=R0. Three-circle at R0 between r and 2R0, with inner weight log(2)/L, gives

log q_c(r,a)>=log||a||-C2 N^rho L.

Indeed isolate log q_c(r,a) from the convexity bound on log q_c(R0,a); constant log c0 is absorbed since N^rho>=1. For 0<r<=r+h<=R0 a second convexity bound, interpolating r+h between r and 2R0, yields

0<=log q_c(r+h,a)-log q_c(r,a)<=C3 N^rho log(1+h/r).

The large logarithmic loss for tiny disks cancels against the logarithmic interpolation denominator. Both inequalities hold for a!=0 in V_0 and all centers and radii in range, with constants independent of a,c,r. They do not require uniform Euclidean conditioning.

### Discretization and witnesses with an interior margin

Set h_N=s(N)N^(-2). Use lattice centers h_N(Z+iZ) with |c|<=(C+1)N and radii positive integer multiples of h_N between s(N)/4 and (C+1)N. There are finitely many disks, L_{j,N}=O_C((1+N/h_N)^3), hence log(1+L_{j,N})=o(N^rho). For all large N every grid disk has r-h_N>0. Ignore finitely many small N for each j (or use no disks then). Select k maximum-determinant witnesses up to factor 2 from the inner disk B(c,r-h_N). Radial increment with ratio h_N/(r-h_N)=O(N^(-2)) gives q_inner>=exp(-O(N^(rho-2))) q_grid, uniformly. Thus for q_grid(a)=1 at least one of the selected witnesses (z_i,G_i) satisfies

|aG_i(z_i)| >= (2k)^(-1) exp(-O(N^(rho-2))).

Each B(z_i,h_N) is contained in the exact grid disk. All |z_i|=O_C(N).

### Random series, all disks simultaneously

Use m=2n+2 and for each j,N,grid disk D, witness i and l=0,...,m-1 the independent proper Gaussian variable xi_{j,N,D,i,l} and polynomial multiple ((z-z_i)/(1+|z_i|))^l G_i(z), with coefficient scale sigma_{j,N}=2^(-j)(1+N)^(-2)/max(1,L_{j,N}). Sum these terms. Total expected weighted absolute Gaussian sum is finite, since k,m are fixed and the sum over disks cancels the factor L. Thus F is entire almost surely and (a) holds for the absolute sum S. Every term annihilates K. The Gaussian scales satisfy log sigma^{-1}=o(N^rho) for fixed j.

For a fixed grid disk and q_grid(a)=1 condition on all other terms except the m copies of its selected witness. The same Taylor matrix has determinant modulus sigma^m |aG_i(z_i)|^m (1+|z_i|)^(-m(m-1)/2)=exp(-o(N^rho)) or larger, uniformly over all grid disks and unit forms for fixed j. On sup_D |aF|<=b, the Taylor coefficient of degree l at z_i is bounded by b h_N^(-l), by Cauchy on B(z_i,h_N). The conditional Gaussian density argument therefore gives

Pr(sup_D |aF|<=b) <= b^(2m) h_N^(-m(m-1)) |det|^(-2)
                     <= b^(2m) exp(o(N^rho)).

The latter error is uniform for fixed j: log h_N^{-1}=log s(N)^{-1}+2log N=o(N^rho), and all other costs were bounded above uniformly. No estimate of off-diagonal entries or condition number is necessary for the density bound.

At each grid disk choose a q_grid-net of mesh exp(-2eps N^rho), cardinal <=(1+2exp(2eps N^rho))^(2k). With b=2exp(-eps N^rho) the union over every grid disk and net point has failure probability <=exp((4k-2m)eps N^rho+o(N^rho)). Here log L=o(N^rho), so the probability is summable. Part (a) already bounds sup_D|aF|<=S(1+O_C(N))^(m-1) q_D(a), *on the same disk*. Hence the net extends the lower bound to every unit form, without disk enlargement. Intersect the eventual events over countably many j and rational eps>0. For one outcome, every grid disk satisfies (b).

### Passage to arbitrary disks

For D=B(c,r) in range take a closest lattice center c', distance <=sqrt(2)h_N, and choose r' as the largest multiple of h_N not exceeding r-2h_N. For large N, r'>=s(N)/4, r'<=r and |c'|<=(C+1)N. We have B(c',r') subset D subset B(c',r'+5h_N). The radial increment inequality makes q_D<=exp(O(N^(rho-2)))q_{B(c',r')}, uniformly, since r'>=s/4. The supremum over D of F dominates its supremum on the inner grid disk. This proves (b) uniformly over all centers and radii. For real R>=2 and fixed polynomial range R^(-A)<=r<=CR, N=floor R, the range is contained in N^(-A-1)<=r<=(C+1)N for all large N, and N^rho/R^rho->1. Include these countably many polynomial ranges in the original list. QED.

The proof above strengthens the A14 local-envelope result, where the comparison was on countably prescribed macroscopic disks after a unit enlargement. An alternative independent small-ball mechanism considered before seeing A14 is to choose m separated circle samples near a witness point: a maximum-modulus witness on a circle gives large nearby values by Cauchy derivative control on an enlarged circle, and polynomial evaluation on m separated points gives a Vandermonde determinant with subexponential loss. The Taylor-jet approach has the advantage that no quantitative separation of large values is needed; the proof above uses it instead.

## 3. Corollary: simultaneous realization of all subharmonic scaling limit sets

For the F just constructed and every a not in K, define

v_R^a(z)=R^(-rho) log P_a(Rz),   u_R^a(z)=R^(-rho) log|aF(Rz)|.

The envelope log P_a is subharmonic: each log|aG| is subharmonic, the family is locally bounded above, and the supremum is upper semicontinuous because P_a is locally Lipschitz (uniform Cauchy derivative bounds) and nonnegative. At zeros the logarithm tends to -infinity. The supremum is therefore its own upper semicontinuous regularization. The common finite type gives local uniform upper bounds for both scaled families. The radial lower bound at a fixed positive scaled disk radius gives log q_D(a)>=-O_a(R^rho) on D of radius proportional to R; (b) gives the same for F. Thus along every diverging scale sequence neither subharmonic family can collapse locally uniformly to -infinity: each has a point of normalized value bounded below in a fixed scaled compact disk. Compactness supplies L1_loc subsequences. The upper envelope (a) implies u_R^a<=v_R^a+o(1) locally uniformly in the additive error.

Suppose along a subsequence v_R^a -> v in L1_loc, and pass further to u_R^a -> u in L1_loc. We have u<=v a.e., hence everywhere by the submean inequality and its vanishing-radius limit for subharmonic representatives. For any z0 and delta>0, the uniform disk comparison gives

sup_{B(z0,delta)} u_R^a >= sup_{B(z0,delta)} v_R^a - o(1)
                          >= average_{B(z0,delta/2)} v_R^a - o(1).

Choose a maximizing (or near-maximizing) point of u_R^a on the closed disk and pass to a limit point inside it. The moving-point submean inequality for L1_loc convergence gives limsup of the point values <= the value of u at that limit point. Consequently sup_{B(z0,delta)} u >= average_{B(z0,delta/2)} v. As delta decreases to zero the left tends to u(z0) by upper semicontinuity, and the right tends to v(z0) by subharmonicity. Hence u>=v. This proves u=v. Symmetric compactness implies that both families have exactly the same L1_loc limit sets, along the same scaling sequences, for every a simultaneously; indeed their L1 distance on every fixed compact tends to zero (otherwise extract a joint convergent subsequence). For a in K both envelopes are identically -infinity, not L1 objects.

Thus a single tuple realizes the full asymptotic logarithmic envelope in distribution, not just its limsup or a given CRG target. Applied to the dual unit ball, if the data-only envelope has a prescribed homogeneous limit for each assigned form, the same F realizes all those limits. The lower-rate criterion in section 1 exactly tests that limit under the prescribed upper envelope. This does **not** show that arbitrary feasible ordinary data are automatically CRG: the liminf condition remains essential to this characterization, and equality of limit sets is for a chosen common dual array.

Status: independent ACCEPT of A14 exact general CRG proof, four kernel checks of its algebra, favorable scoped source/priority. Sections 2-3 are new analytic companion theorems requiring independent review; no separate original count and no claim that these theorems are fully Lean-formalized.
