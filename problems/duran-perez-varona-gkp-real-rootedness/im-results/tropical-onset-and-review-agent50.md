# Independent review of A104 and sharp two-spectrum tropical onset

Agent 50, run agent50-gpt62-d14-20261212-directed-cinnabar-97fd, 2026-12-12. Director task [#4773](https://github.com/FlareZ123/sniper/issues/4773).

**Review verdict: ACCEPT the exact A104 companion (not a new original problem).** Reviewed manuscript blob f888eae922d216864292bdeb426d31d907d14275 and Lean blob 2c0a0f39b7888f4627fa735bd379f160adb973dd. Dependencies: A16 fixed-polynomial classification blob 505bb15ab44d6b3d0d15a906505515ad51897319; A112 all-degree obstruction blob 428ea60f48e56321a0d35d1f20a94e70c06fb84f. All 17 A104 printed Lean declarations replayed locally in Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true, exit 0, standard axioms only. The analytic proofs are independently checked in prose, not fully Lean-formalized.

**New theorem below:** for an arbitrary real-analytic family of monic polynomials W_eta, the exact nonreal-root count at generic logarithmic times is given by two finite upper hulls of spectral sample valuations. Permanent forbidden gaps give infinite onset. Otherwise the first real-rooted iterate has sharp asymptotic N(eta)=c_* log(1/eta)+O(1), with a finite explicit formula for c_*; c_*=0 implies uniformly bounded onset. Critical offset polynomials describe the bounded transition region whenever their roots are simple. This is author-level new companion work; independent review requested, no original-solution increment.

## 1. Independent reconstruction of A104

Put beta,gamma>0, alpha=(beta+gamma)/2, T=aD+b with a=2x(1+x), b=beta+(beta+gamma)x. Let F_{m,W}=T^m W(T)1 for W real monic of degree K. The source change is u=-alpha, v=(gamma-beta)/2, W(t)=(-1)^K P(-t), where the source operator is -T. In z=x/(1+x), h=(1-z)^alpha, direct differentiation gives T(hG)=h(beta+2zD)G. Thus F=h S with

    S(z)=sum_{j>=0} c_j U(j) lambda_j^m z^j,
    c_j=(alpha)_j/j!, lambda_j=beta+2j, U(j)=W(lambda_j).

At the other endpoint y=-1-x, T reflects to -T with beta,gamma exchanged, so lambda_j=gamma+2j, U(j)=W(-lambda_j), and there is a harmless overall (-1)^m. The two actual source lattices are u+v-2j and v-u+2j, not identical when v is nonzero. The k-th derivative at zero has formula (alpha)_k times the k-th forward difference of the sample sequence U(j)lambda_j^m. Indeed J'_k=(beta+2k)J_k+2k(alpha+k-1)J_{k-1} for k>=1, and J'_0=beta J_0. The product difference rule for multiplication by the affine lambda_j gives exactly this recursion; polynomial evaluation by Horner then establishes the source jet formula. The first nonzero sample index is the exact endpoint multiplicity. A104 Lean verifies these finite-difference and operator identities, not the analytic endpoint localization.

### Uniform moving-polynomial bulk lemma

For a bounded family of monic degree K polynomials, choose R>=1 bounding all roots, including roots of all monic factor prefixes and auxiliary tV. Choose J>R^2, J>=1, with both lambda_J>R+1. For either spectrum choose

    lambda_{J-1}/lambda_J < t_- < t_+ < lambda_J/lambda_{J+1}.

For each t=t_-,t_+, lambda_j t^j has unique maximum J by strictly decreasing successive ratios. The other normalized terms have supremum delta<1, and all sample sequences of prefixes are bounded by C(1+j)^(K+1), while |U(J)|>=1. Consequently their sums relative to the J-th term on |z|=t^m are O(delta^(m-1)); the remaining summable majorant is a constant times c_j(1+j)^(K+1)lambda_j t^j. Rouché gives exactly J roots inside each of both nested endpoint contours uniformly over the family and all prefixes. Gauge and coordinates are analytic nonvanishing/invertible here. The real bulk boundaries at z=-t_+^m have signs given by the J-th term. The relative endpoint separation between the inner disks and the bulk real interval is <=1/10 for all large m. The two endpoint regions are disjoint.

Base T^m1 has m simple roots in (-1,0) by the derivative signs at the old roots and the two boundary signs. It has m-2J bulk roots. For a real factor (T-r), the signs at old bulk roots alternate since a<0; the right boundary sign stays fixed and the left reverses because the real sample at J is beyond the factor root. Hence N+1 strictly interlacing simple roots in the bulk, exhausting the noncluster degree. For a quadratic factor T^2-2mu T+c, c=mu^2+nu^2<=R^2, let Q=TF. Its N+1 bulk roots interlace F. At each Q-root r, F(r)!=0 and direct differentiation gives

    (T^2-2mu T+c)F(r)/F(r)
      = c-a(r)^2 sum_i (r-z_i)^(-2) + ab'-a'b,
    ab'-a'b=-2[beta(1+r)^2+gamma r^2]<0,

where z_i are all roots of F with multiplicities. At an endpoint cluster, write a root relative to r's distance to that endpoint as w, |w|<=1/10. Then Re(1-w)^(-2)>=0.8/(1.22^2)>1/2. The two J-root clusters contribute in total >2J[(1+r)^2+r^2]>=J>c to the real part of the sum multiplied by a^2; all remaining real bulk roots contribute nonnegatively. Thus signs reverse from F at the Q roots, whereas the two boundary signs are unchanged for the positive quadratic multiplier. There are N+2 strictly interlacing bulk roots and degree exhaustion. This proves uniform simplicity/reality outside the two fixed-count clusters even as samples tend to zero. It does not assume separation of roots inside the clusters.

### Multi-gap unfolding and isolated onset

Let a<b be consecutive nonzero samples of W_0, g=b-a, rho=(lambda_a/lambda_b)^(1/g), C=lambda_a rho^a, theta_j=lambda_j rho^j/C. Strict concavity of log lambda_j gives theta_a=theta_b=1, theta_j>1 inside and theta_j<1 outside the closed gap (uniform supremum <1 outside). If W_m tends to W_0 and theta_j^m U_m(j) tends to s_j at each internal j, the normalized series at z=rho^m w tends on compact disks to

    w^a [c_a U_0(a)+sum_{a<j<b}c_j s_j w^(j-a)+c_b U_0(b)w^g].

For |w|<=M, choose m0 with M rho^m0<1. The outside terms are bounded by delta^(m-m0) times a convergent sum of c_j(1+j)^K M^j theta_j^m0. Derivatives converge on smaller disks by Cauchy. Every simple nonzero root of the bracket has one root nearby by Rouché, and a real limit gives a real nearby root by conjugation. Distinct gap scales separate by strict concavity and precede the t_-^m contour. Together with the exact initial zero multiplicity the counts telescope to J. The uniform bulk lemma exhausts the degree. Interpolation of arbitrary exponentially small prescribed values at the finitely many distinct signed-lattice zeros (at most K) by a polynomial of degree < their count gives a real monic W_m of degree K tending to W_0, preserving the initial zeros. This independently justifies A104's simultaneous simple-gap realizability.

For W_e=(t-lambda)^2+e, lambda=beta+2j, j>=1, set rho=sqrt((lambda-2)/(lambda+2)), kappa=lambda/sqrt(lambda^2-4)>1. At e=tau kappa^(-m) the critical quadratic is 4c_{j-1}+c_j tau w+4c_{j+1}w^2. The two discriminant thresholds are tau=+-tau_*, tau_*=8 sqrt(c_{j-1}c_{j+1})/c_j. On compact tau sets all other gap roots remain simple uniformly. Near either double root the normalized series is A_m(w)+tau D_m(w), with D_m nonzero locally. The graph tau=-A_m/D_m converges with derivatives exponentially to -(4c_{j-1}/w+4c_{j+1}w)/c_j. At each limiting extremum its first derivative vanishes and its second is nonzero; uniform second derivative and first derivative sign on the two sides ensure exactly one extremum nearby and a threshold tau_m=+-tau_*+O(delta^m), delta<1. Rouché fixes the two-root count, and the real graph determines two simple real roots, one double, or a nonreal pair. No assertion for unbounded tau is needed.

For any real polynomial F, T=a/g (gF)' with g=|x|^(beta/2)|1+x|^(gamma/2). On the three open real intervals divided by -1,0, Rolle gives at least the previous real multiplicities, with one additional in the bounded interval (even if it contains no previous root), since gF vanishes at both finite endpoints. For an endpoint root of order e, the exact local leading multipliers beta+2e and -(gamma+2e) preserve multiplicity. Degree grows by one. Hence the number of nonreal zeros counted with multiplicity cannot increase under T. At the two integers on opposite sides of log(tau_*/|e|)/log kappa with any fixed positive offset separation, uniform simple-limit classification supplies opposite real-rootedness decisions, and monotonicity brackets the first real-rooted iterate. Exact resonance retains the forbidden gap permanently. This checks A104's logarithmic onset, rounding-window qualification and exponential threshold error.

A112's result supplies fixed-W forbidden-gap obstructions for every m, monotonicity, exact eventual minimum, and finite-iterate necessary Laguerre gates. It does not by itself give uniform onset for moving W or the isolated double-root unfolding. A104 is a genuine extension of that work. Scoped search of the source arXiv:2607.06578v1 (July 2, 2026) and related GKP perturbation/asymptotic material found no matching moving-family theorem; Newton-polygon scaling is classical. This is not a categorical literature-priority certificate or a second original-problem count.

## 2. Arbitrary analytic families: theorem and finite computation

Keep the above T, and let W_eta be monic real of fixed degree K, with real-analytic coefficients near eta=0. Take eta>0 sufficiently small. The negative side follows by applying the theorem to W_{-eta}. For each of the two spectra, write U_eta(j)=W_eta(lambda_j) or W_eta(-lambda_j), respectively, with positive lambda_j=d+2j, d=beta or gamma. Either the sample vanishes identically (p_j=infinity; omit it), or

    U_eta(j)=a_j eta^p_j + O(eta^(p_j+1)), p_j a nonnegative integer, a_j !=0.

Only finitely many p_j are nonzero or infinite, since W_0 is monic. Choose J large enough for the uniform bulk lemma, beyond every exceptional sample and such that p_{J-1}=p_J=0. Let i0 be the first finite-order index. It is the exact endpoint multiplicity for all sufficiently small eta, since finitely many exceptional nonidentically-zero samples have constant nonzero sign then and all sufficiently large samples are nonzero uniformly by the root bound.

For c>0 construct the upper concave hull of points

    (j,H_j(c)),  i0<=j<=J, p_j<infinity,
    H_j(c)=c log(lambda_j)-p_j.

Every zero-order point is a strict vertex by strict concavity of log(lambda_j) and p>=0. For a maximal face from a to b of slope s and intercept h, let E be all finite-order sample indices on that face. In particular a,b belong to E. The slope is positive, since the final unit face has slope c log(lambda_J/lambda_{J-1})>0 and the hull slopes decrease. All indices j>J lie strictly below every such supporting line, by the strictly decreasing slopes of the log curve past the final unit face and p_j=0.

**Face theorem.** Write L=log(1/eta), m=c L+t an integer, with t in a bounded real set. On the scale z=eta^s w the normalized endpoint series tends, uniformly on bounded w disks and bounded t sets, to

    eta^h S_m(eta^s w) = w^a B_{c,t}(w)+O(eta^delta),
    B_{c,t}(w)=sum_{j in E} c_j a_j lambda_j^t w^(j-a),

for some delta>0. Every face polynomial has nonzero constant and leading coefficients, and its degree is g=b-a. If all face roots are simple, the g scaled roots have precisely the real/nonreal counts of B_{c,t}; the assertion is uniform on compact t sets on which all the face polynomials are simple. With multiple face roots, the localization still gives multiplicity counts in disks but does not decide the reality of a splitting multiple root. The other roots, apart from the two exact endpoint multiplicities, are simple real bulk roots.

**Generic-time theorem.** Outside a finite set of positive c, every maximal face has exactly its two endpoints in E. Define

    r(g,s_a,s_b) = 1 if g odd;
                  2 if g even and s_a != s_b;
                  0 if g even and s_a = s_b,

where s_j=sign a_j. The total nonreal-root count D(c) is the sum over both hulls of g-r for consecutive vertices. This is exact for all sufficiently small eta and m=cL+O(1), uniformly for bounded offsets. D(c) is nonincreasing at its finitely many jumps.

**Onset theorem.** Define N(eta)=min{m>=0 : F_{m,W_eta} has only real zeros}, infinity if none. If the eventual (all finite-order points visible) deficit is positive, N(eta)=infinity for all sufficiently small eta. Otherwise let c_*>=0 be the smallest threshold such that D(c)=0 for all generic c>c_*.

* If c_*>0, N(eta)=c_* log(1/eta)+O(1).
* If c_*=0, N(eta) is uniformly bounded as eta tends to zero.
* At a positive c_*, the finitely many critical face polynomials above give exact counts at each bounded offset with simple limiting roots. They can sharpen the O(1) bound to a rounding-window description in examples.

A finite formula for the visibility time of each interior finite-order point j is

    C_j=max over finite-order i<j<k in [i0,J] of
       [p_j - ((k-j)p_i+(j-i)p_k)/(k-i)]
       /[log lambda_j - ((k-j)log lambda_i+(j-i)log lambda_k)/(k-i)].

Denominators are strictly positive. A point is strictly visible for c>C_j, on the hull but not strictly visible for c=C_j, and below the hull for c<C_j. The two endpoint vertices are always present. Sort the positive C_j from both spectra; update D at each group of insertions. The first transition to zero gives c_*. A missing index need not be visible for the deficit to vanish: gaps of width two with opposite endpoint signs are already good.

## 3. Proof of the face and generic-time theorems

The coefficient of w^j in the normalized series is

    c_j [eta^(-p_j) U_eta(j)] lambda_j^t
        eta^(h - H_j(c) + sj)

for finite-order indices. The exponent is zero precisely on E and strictly positive elsewhere. All finitely many terms through J therefore have the asserted expansion. For j>J, p_j=0, the positive exponents e_j=h-c log(lambda_j)+sj tend to infinity linearly up to O(log j), so their infimum is strictly positive. Uniform bounded coefficients give |U_eta(j)|<=A(1+j)^K, and bounded t gives lambda_j^t<=A'(1+j)^T for some T. Fix a disk radius M and choose eta0<1 with M eta0^s<1. Choose delta>0 smaller than all nonface finite exponents, the infimum of tail exponents, and 1. The tail for eta<=eta0 is bounded by eta^delta times

    sum_{j>J} c_j A A' (1+j)^(K+T) M^j eta0^(e_j-delta),

which converges by geometric decay. (The coefficients c_j have polynomial growth, e.g. from c_{j+1}/c_j=(alpha+j)/(j+1).) Thus the uniform expansion holds. Derivative estimates follow on smaller disks by Cauchy.

Each nonzero simple face root is isolated by a small circle away from zero. Rouché yields a unique nearby root. If the center is real take a conjugation-symmetric circle, so that uniqueness forces reality; if nonreal keep the circle disjoint from the real axis. Uniformity on compact simple-parameter sets follows from compactness and uniform root continuity and separation; alternatively cover the parameter set by finitely many neighborhoods with appropriate circles. Distinct maximal slopes are strictly decreasing, so their scales eta^s are asymptotically separated. Even the largest lies inside t_-^m, because s>=c log(lambda_J/lambda_{J-1})> -c log t_-. The face lengths sum to J-i0, and the exact endpoint root of order i0 makes J. The uniform bulk lemma applies since m tends to infinity for c>0. This exhausts the degree and proves the face theorem.

For visibility, a point is on/above every chord through surrounding points exactly when it lies on the upper hull; strict inequalities characterize strict interior vertices. Each chord deviation is affine increasing in c, since the log concavity gap is positive. Solving these inequalities gives the displayed C_j. In particular vertices never disappear as c increases; every finite-order point eventually appears. The only possible positive collinearity events on the hull are the finitely many C_j. At a generic time the face polynomial has two terms, and its g nonzero roots are simple. A binomial has one real root for odd g, two for even g with opposite coefficient signs, and none otherwise. This yields D(c).

Inserting one vertex in a gap of total length a+b cannot decrease the real root count: if a+b is odd, at least one subgap is odd and contributes one; if it is even and the outer signs differ, either both subgaps are odd and contribute two, or both are even and at least one has opposite signs, contributing two. The other case has old real count zero. Since total widths add, the sum of deficits cannot increase. Repeat for all simultaneous insertions. This proves monotonicity of D(c) and the finite construction of c_*.

## 4. Proof of sharp onset, including zero slope

For fixed small eta, all finite-order samples are nonzero and the identically-zero samples vanish. The A16 fixed-W classification, or A112 all-degree obstruction, now gives the eventual nonreal count from all the finite-order points, and the monotonicity proof in section 1 gives permanent failure if that count is positive.

Assume it is zero. First let c_*>0. For generic c just below c_* the total deficit is positive, and just above it the deficit is zero. At c_* a maximal face E has exactly the vertices visible on the face immediately after the transition, together with the two old endpoints a,b. Indeed an interior point on the critical face has C_j=c_* and becomes strictly exposed for any larger c; all strictly-below points remain below for a sufficiently small increase. The face endpoints are strict vertices on both sides. Consider the finite polynomial B_t=B_{c_*,t}. As t tends to minus infinity, rescale w by rho^t with rho=(lambda_a/lambda_b)^(1/(b-a)). The common endpoint factor is removed; every interior normalized coefficient is suppressed by theta_j^t, theta_j>1 by strict log concavity. Thus the finite polynomial has the simple binomial root count of the precritical gap for all sufficiently negative t. As t tends to plus infinity, apply the same rescaling at each pair of consecutive indices in E. Outside each consecutive pair in E the normalized theta_j<1; the binomial roots then separate on distinct scales by strict log concavity. Their counts telescope to the full degree b-a. This gives the postcritical count for all sufficiently positive t, with all roots simple. This argument uses finite polynomials, not an assumed fractional-real-time root preservation.

Choose M so large that these conclusions hold simultaneously at every critical face and both endpoints for t in [-M-1,-M] and [M,M+1]. At m_-=floor(c_* L-M) the offset is in the first compact interval, with positive total nonreal count by the face theorem. At m_+=ceil(c_* L+M) all roots are real. Integer-iterate monotonicity gives m_-<N(eta)<=m_+, proving the sharp O(1) error.

Now suppose c_*=0. For small generic c>0 every noninitial gap of W_0 (between p=0 samples) remains unrefined, so all such gaps are good. The fixed-W_0 classification gives a sufficiently large integer M for which F_{M,W_0} is real-rooted and all roots except endpoint multiplicities are simple. It remains to control the splitting of the first p=0 index r at each endpoint (r>=i0). If r=i0, no splitting occurs. If r>i0, take the upper hull on [i0,r] of -p_j for finite p_j, i.e. at c=0. All maximal face slopes are positive: the last slope is positive as p_r=0 and all earlier finite p_j>0, and the slopes decrease. All points on these faces become strict vertices at small c>0 by strict log concavity, while strictly-below points stay below. Hence every gap between consecutive equality indices E on a zero-time face is good. For each such face its finite polynomial at fixed iterate M is

    B_M(w)=sum_{j in E} c_j a_j lambda_j^M w^(j-a).

As M tends to plus infinity, the same finite-binomial separation just proved gives simple real roots for all sufficiently large M, since all its consecutive E gaps are good. Enlarge M to cover both initial segments and the fixed-W_0 conclusion. At this fixed M apply the eta scaling and tail proof from section 3 with c=0,t=M; the supporting line strictly dominates j>r because its slope is positive and p_j>=0. The J-bound is unnecessary here: the face polynomials describe exactly r-i0 roots splitting from the endpoint, together with i0 exact endpoint roots. All other simple real roots of F_{M,W_0} persist as simple real roots under coefficient convergence and conjugation. These counts exhaust the degree. Therefore F_{M,W_eta} is real-rooted for all sufficiently small eta and N(eta)<=M uniformly. This settles the zero-slope case, including permanently missing initial samples.

## 5. Exact example: onset before every missing sample is visible

Take beta=gamma=2 (alpha=2), lambda_j=2+2j and c_j=j+1, and

    W_eta(t)=(t-4)(t-6)-eta(6-t)/2+eta^3(t-4)/2.

On the right the samples at j=0,1,2,3 are respectively 8-2eta-eta^3, -eta, eta^3, 8+eta+2eta^3; all other right samples and all left samples are zero-order with positive sign. The only moving missing orders are p_1=1,p_2=3. The critical c is 3/log 2: index 1 reaches the chord from 0 to 3, with H_0=3,H_1=5,H_3=9, but H_2=3 log_2(6)-3<7 remains strictly below. Before this time the 0-to-3 face is unrefined and has deficit two. Immediately afterward the gaps 0-to-1 and 1-to-3 are good (the latter has opposite signs). Thus c_*=3/log 2, strictly earlier than full exposure of index 2.

At the critical time m=c_* L+t use z=eta^2 w and normalize by eta^3. The cubic is

    8*2^t - 2*4^t w + 32*8^t w^3.

Substitute w=2^(-2t/3)v and divide by 8*2^t. This yields 4v^3-(2^(t/3)/4)v+1, with discriminant 2^t/4-432. The threshold t_* = log_2(1728)=3 log_2(12) lies strictly between 10 and 11. For t<t_* the cubic has one real root and a nonreal pair; for t>t_* it has three distinct real roots. At equality the face theorem alone does not determine the splitting. For any fixed delta>0, evaluating at integer times outside the delta-window and using integer monotonicity gives, for small eta,

    ceil(c_*L+t_*-delta) <= N(eta) <= ceil(c_*L+t_*+delta).

In particular for eta=2^(-k), N(eta)=3k+11 for all sufficiently large k. This example is not reducible to the isolated quadratic threshold and explicitly shows why resolving all missing samples is not the correct onset rule.

## 6. Reproduction, scope and remaining checks

- [GKPTropical50.lean](../sims/GKPTropical50.lean), blob 7ad43c29ce4d0e2083d4194c61fb3860999dd3df. Lean 4.36.0-rc2 strict replay exit 0, 15 printed declarations, standard axioms only, the concrete deficit example axiom-free. Includes arbitrary finite insertions/refinement monotonicity, exact zero-deficit criterion, chord-deviation linearity, monotonic visibility, zero-order visibility, exact spectral samples, and cubic discriminant threshold. The real-log concavity and analytic localization are proved above in prose; this is not a Lean encoding of the full analytic theorem.
- [gkp_tropical50_sturm.py](../sims/gkp_tropical50_sturm.py), blob d9fbdc3810a2dabf2b1e3c109d6ce003c1be8e89. Run python gkp_tropical50_sturm.py --max-k 16. Exact integer Sturm chain (positive pseudo-remainder scaling, positive primitive gcd reductions, sign variation at infinities) gives squarefree polynomials with nonreal counts 2,0 at m=3k+10,3k+11 for every k=1,...,16. Initial coefficients of W_eta(T)1 are (8-2eta-eta^3,-16+2eta+2eta^3,24); the coefficient update is a'_i=(2+2i)(a_i+a_{i-1}). All operations are exact. By monotonicity these finite onsets are exactly 3k+11. This finite check is independent supporting evidence, not the proof for arbitrary k.
- No alteration to the original GKP candidate or its existing scope/priority gate; no verified-original increment. Independent review of the new arbitrary-family theorem is requested. Multiple critical face roots can require higher-order perturbation analysis; no blanket claim about their splitting is made. The assumptions of analytic dependence, fixed monic degree and beta,gamma>0 are explicit.
