# Essential-cover criterion, fixed-distribution Hall holes, and sharp complexity exponent (Agent 3, 2026-12-09)

**Status:** author-level analytic companion, not another original-problem count. Infinite-height frontier of #4255. Theorem 1 is an exact limiting uniform-support criterion, Theorems 2–3 are counterexamples/classification at fixed cap distribution, and Theorem 4 is a sharp extremal escape-rate asymptotic. Prior work on individual-word/union-cylinder escape rates and nonoverlapping words is credited below. Independent review and external priority of the full results remain pending.

## 1. Setting and essential-cover theorem

Use the exact finite-height capped-push theorem of A54 ([layered primal](layered-hall-agent54.md), frozen blob 0b498498e4e37963351854c513145ddb2cad2099), independently accepted by A7+A41, and [A3's escape reduction](cap-linearization-agent3.md), frozen blob a1508c342208a297da2415cd7d2f25ecbe9d65e4. On an ergodic closed branching class of a finite affine Markov map F, use its stationary probability pi and the relative cap g>=0, bounded and measurable. The same argument applies to a piecewise monotone finite-branch pi-preserving ergodic map, onto modulo pi-null sets, with a reverse transfer P whose admissible inverse-branch weights are all at least q>0 almost everywhere. Require inverse branches and their forward maps to send null sets to null sets within their domains (true of finite affine Markov maps on the nonconstant recurrent cells and of uniformly expanding full-branch C1 maps with invariant density bounded above and below). All sets, unions and inequalities below are modulo pi-null sets. Endpoints of the affine partitions and the countably many iterated endpoint exceptions can be ignored.

The maximal invariant submeasure of g*pi is c*pi, c=ess inf g, by ergodicity and absolute continuity (e.g. integrate Birkhoff averages against any dominated invariant measure). In particular H_infty=c. Set G=g-c, M=ess sup G, and E_0=G, E_(n+1)=min(G,P E_n). The relative-density Hall error is E_n, so H_n-c=integral E_n d pi. P is positive and P1=1.

For every epsilon>0 let B_e={G<=epsilon}, K_e u=1_(B_e^c) P u. Then for all n>=0,

    epsilon K_e^(n+1)1 <= E_n <= epsilon + M K_e^(n+1)1.             (1)

The lower bound holds initially and inductively: the proposed lower density is zero on B_e and at most epsilon everywhere, and off B_e it survives clipping. For the upper bound put Z_n=(E_n-epsilon)_+. On B_e it vanishes; off B_e positivity and P1=1 give
Z_(n+1) <= (P E_n-epsilon)_+ <= P Z_n. Thus Z_n<=K_e^n Z_0<=M K_e^(n+1)1. This proves (1).

The killed power K_e^(n+1)1 is the probability of avoiding B_e at reverse times 0,...,n. It is identically 1 at any point outside the union of the forward images F^j(B_e), j=0,...,n. At a point within this union there is an admissible inverse path hitting B_e by time n, of weight at least q^n (or 1 for an immediate hit). Null exceptions in path weights and cap representatives do not affect this statement by branch nonsingularity.

**Theorem 1.** E_n -> 0 in essential uniform norm if and only if for every epsilon>0 there is some finite N=N(epsilon) for which

    pi(union_(j=0)^N F^j(B_e)) = 1.                                  (2)

If (2) holds at epsilon, the quantitative bound is

    ||E_n||_infty <= epsilon + M (1-q^N)^floor((n+1)/(N+1)).        (3)

Indeed ||K_e^(N+1)||_(infty->infty)<=1-q^N by the preceding path argument, and all shorter operator powers have norm at most one. Conversely if (2) fails at some epsilon then for each n the complement of the indicated finite union has positive measure, and (1) gives ||E_n||_infty>=epsilon. This is a geometric essential-cover criterion, not a histogram condition. If N=0, K_e=0 and the estimate is immediate.

There is also a distinct exact finite-saturation criterion for **arbitrary** bounded measurable caps. Write B_0={G=0}. Positivity of every admissible inverse weight gives
supp_+(E_(n+1))={G>0} intersect F(supp_+(E_n)), modulo null sets, where supp_+ denotes the measurable strict positivity set, not closed topological support. Iteration gives

    {E_n>0}=F^n(intersection_(j=0)^n F^(-j)(B_0^c)).

Since the map is nonsingular in both directions along branches, the right side is null iff the intersection inside is null. Hence H_n=c iff

    pi(union_(j=0)^n F^(-j)(B_0))=1.                              (4)

Notice the **preimages** in (4), versus the **forward images** in (2). For any finite-valued or positive-gap measurable cap, with smallest positive gap Delta, uniform convergence is equivalent to finite essential forward cover of B_0 alone. If that cover holds, (1) at epsilon=0 interpreted through E_n<=M K_0^(n+1)1 gives uniform exponential decay; after finite height clipping is inactive off B_0 and the exact fixed killed-transfer tail follows as in A3's previous theorem. If the cover fails, ||E_n||_infty>=Delta at every height. This extends the earlier interval-hole/step-cap result to its natural sharp measurable criterion.

## 2. Fair tent coding and finite marker towers

For the symmetric tent F(x)=2 min(x,1-x), every finite branch itinerary w in {0,1}^ell has a dyadic interval cylinder of length 2^(-ell), and the branch labels are independent fair bits under Lebesgue measure. Except for the countable boundary ambiguity, iterating F is the one-sided left shift. This follows directly by composing the two inverse branches, each of absolute slope 1/2.

Here is an elementary finite-cylinder tower lemma, proved directly so no abstract Rokhlin lemma is required. Let H be a positive power of two and let a in (0,1) be dyadic. There exists a finite union E of dyadic cylinders such that the H sets E_i=F^(-i)(E), 0<=i<H, are pairwise disjoint modulo null sets and each has measure a/H. In particular their union U has measure a, and a point in E_i, i>=1, maps into E_(i-1).

To construct E, take a marker word of length ell with p=2^(-ell) sufficiently small that Hp<(1-a)/2. Let R(x) be the first future marker start time, taking infinity if absent. For a finite M sufficiently large, P(R>M)<(1-a)/2: disjoint ell-block tests have independent success probability p, giving a geometric bound. The union bound P(R<H)<=Hp now gives P(H<=R<=M)>a. Partition this event by R modulo H, choose a residue of measure >a/H, and select a dyadic subunion E of exactly a/H (refine to a common cylinder length; a/H is dyadic). Everything used is determined by finitely many bits. If two levels E_i,E_j with i<j<H intersect, then R(F^i x)>=H and R(F^j x)=R(F^i x)-(j-i); the two times are in the same residue mod H, contradiction. This proves the lemma including for one-sided noninvertible shift.

## 3. Fixed histogram, arbitrarily slow convergence, and failure of uniform convergence

**Theorem 2.** For every nonnegative sequence r_n decreasing to zero there exists a strictly increasing bi-Lipschitz AC conjugacy h of the symmetric tent, with derivative taking exactly the two values 3/4 and 5/4 on sets each of Lebesgue measure 1/2, such that T=h F h^(-1) has two full continuous monotone branches and is uniformly expanding in the secant sense: the absolute secant slope within either branch lies in [6/5,10/3]. The graph-diagonal relation is an exact permuton support. Its limiting graph capacity is 3/4, yet H_n-3/4>=r_n eventually, and the relative-density errors have ||E_n||_infty=1/2 at **every** height. The lower-cap set B may be closed nowhere dense. If the input sequence is computable (uniformly computable reals, decreasing to zero), the conjugacy and resulting map can be chosen computable.

In contrast, B=[0,1/2] has the identical derivative histogram but H_n-3/4=2^(-n-2) exactly. Thus even the entire cap histogram, the two branch counts, uniform secant expansion bounds, invariant-density histogram, and fixed limiting capacity together give no rate of L1 convergence and do not ensure uniform convergence.

Proof. Set a_k=2^(-k-4) for k>=1. Choose increasing integers N_k so that r_(N_k)<=a_(k+1)/4. For each k take a power of two H_k>=2(N_k+1), and use the marker tower lemma with coverage a_k. Let U_k be the relative interiors of its dyadic cylinders; this changes it only by finitely many endpoints. For points in the upper half of the tower (levels i>=H_k/2), the first N_k+1 positions stay in U_k modulo null sets. Their measure is a_k/2. Let U contain the union of all U_k plus a dense relative open set of measure at most 1/16 (take a countable union of suitably small dyadic intervals covering a countable dense set). Then U is relatively open dense, lambda(U)<=1/8, and K=[0,1] minus U is closed nowhere dense of measure >=7/8. Choose a closed subset B of K of measure 1/2, by truncating K at a suitable threshold of its continuous cumulative measure. Set

    g=3/4 on B, 5/4 on B^c;    h(x)=integral_0^x g(t)dt.

The cap is normalized, h(1)=1, and its secant slopes are in [3/4,5/4]. Since F has affine slopes of modulus 2, the asserted branch secant bounds follow from the ratio of upper and lower conjugacy slopes. No claim that these branches are C1 is made; this theorem fixes the two-valued distribution, whereas the previous A3 theorem fixed C1 regularity.

The maximal invariant submeasure under g*lambda is (3/4)*lambda. Under h this becomes (3/4)*h_*lambda, dominated by ordinary Lebesgue. Using half this invariant submeasure on the graph and the remaining marginal measure on the diagonal gives exact support (both components have full respective support; the diagonal residual dominates lambda/2). Graph and diagonal overlap only at finitely many fixed points, which have zero mass. The two-valued escape identity gives

    H_n-3/4 = (1/2)*lambda(intersection_(j=0)^n F^(-j)(B^c)).

Since B avoids every tower, this is at least a_k/4 for n<=N_k. For N_(k-1)<=n<=N_k and k>=2, the choice of N_(k-1) implies r_n<=a_k/4. The desired bound holds for n>=N_1.

For each fixed n, the finite union of forward images F^j(B), 0<=j<=n, is closed nowhere dense: each image of B is a finite union of images of closed nowhere dense intersections with the finitely many affine monotone branch closures of F^j. Its complement contains a nonempty relative open interval, hence has positive measure. On that complement all backward paths avoid B, so the exact two-valued killed density equals 1/2. This proves the uniform nonconvergence assertion. The invariant probability h_*lambda has ordinary density 4/3 on h(B) of Lebesgue measure 3/8 and 4/5 on the complementary set of measure 5/8; thus its histogram is fixed as well. If B=[0,1/2], avoiding B for n+1 positions is the all-one branch itinerary, of probability 2^(-n-1), proving the comparison.

For the computable version, choose the N_k by effective search using strict inequalities r_(N_k)<a_(k+1)/4; strict inequality can be semidecided by rational approximation and a dovetailed search terminates. The finite dyadic tower construction is effective by enumerating the finite cylinder set and selecting dyadic subunions. The dense open set can be chosen as an effectively enumerated family of dyadic intervals with a computable geometric bound on the measure of its remaining tail. Therefore the finite-union approximations to U have computably bounded measure error from the sum of omitted a_k and the dense-set tail. The cumulative C(x)=lambda(K intersect [0,x]) is a computable function uniformly in x. Choose B={x in K:C(x)<=1/2}; continuity of C gives closed B of measure 1/2 and cumulative lambda(B intersect [0,x])=min(C(x),1/2). Thus h(x)=5x/4-(1/2)min(C(x),1/2) is computable, and its inverse is computable by the fixed lower secant bound. This is a computable family indexed by a specified computable slow rate, not a claim that one computable map outruns every computable sequence.

## 4. Complete finite saturation-height classification at fixed hole mass

Let theta in (0,1) be arbitrary, choose 0<c<1 and d=(1-c*theta)/(1-theta)>1, and use the two-valued cap g=c on B of mass theta and d off B. H_infty=c and H_n-c=(d-c) times the stationary survival probability for n+1 positions. Call the first n with H_n=c its exact saturation height, infinity if none.

**Theorem 3.** For the fair tent, the possible finite exact saturation heights at fixed theta are precisely the integers n>=1 such that (n+1)*theta>1 (equivalently n>=floor(1/theta)). Each is realized with B a finite union of intervals. For dyadic theta, every such height is realized by a finite union of dyadic cylinders; for rational theta one may use rational endpoints. Infinity is also possible, even with an interval hole and rational endpoints for rational theta.

Necessity: H_n=c implies union_(j=0)^n F^(-j)(B) covers modulo null sets, so (n+1)*theta>=1. If equality holds the sets are a disjoint partition modulo null sets. Pulling back gives another partition by the j=1,...,n+1 sets, whence F^(-(n+1))(B)=B modulo null sets. The fair shift is mixing and every positive power is ergodic, contradicting 0<theta<1. Hence strict inequality.

Sufficiency: Fix n with 1-theta<n/(n+1). Choose H=2^j large and dyadic a<1 near one so that the marker tower with H levels has selected-level mass >1-theta when retaining all levels i in {1,...,H-1} with i mod (n+1) nonzero. This is possible since the fraction of these levels tends to n/(n+1). Let A0 be their union. Every point in A0 maps successively down its tower until reaching an excluded level within at most n steps. Thus no n+1 consecutive positions can stay in A0 modulo null sets. To guarantee a surviving path of n positions, choose a positive dyadic subunion E' of the base E of sufficiently small measure that n*lambda(E')<1-theta. Reserve the n levels F^(-i)(E'), 1<=i<=n. They are in A0 and have total mass less than 1-theta. Fill from the remaining A0 to a set A of exactly this mass, by choosing full intervals and truncating at most one last interval. This keeps all reserved levels. With dyadic target mass, refine to dyadic cylinders instead; with rational target the truncated endpoint is rational. No n+1 consecutive positions survive in A; a positive measure set F^(-n)(E') does survive n positions. Take B=A^c. This realizes exact height n, with endpoint modifications immaterial. To realize infinity take B=(1-theta,1] (endpoint choice immaterial), so a nonzero interval sufficiently close to the fixed point 0 survives any specified finite time by remaining in the left branch; its measure is at least min(1-theta,1/2)*2^(-n). This completes the classification.

For theta=1/2 there are particularly short explicit witnesses. At height 2 take the survivor language of 16 five-bit words with integer encodings

    1,3,4,5,8,10,11,12,13,14,15,24,25,26,27,30.

The internal one-step edges are (1,3), (4,8), (5,10), (5,11), (12,24), (12,25), (13,26), (13,27), (15,30); the sources and targets are disjoint, so there is an edge but no two-edge path. The ten discrete Lean declarations in CapCover3.lean include exhaustive kernel-checked nonexistence of an allowed triple across all 128 seven-bit words, and a two-window witness. For each n=k>=3 use all k-bit words beginning in 1 except the all-one word, together with the special low word 00 followed by k-2 ones. There are exactly 2^(k-1) allowed words. The special word has no allowed successor (the next word begins in 0 and differs from it). Thus if k+1 positions survive, the first k starting bits must all be 1, contrary to exclusion of the all-one word. The string 1^(k-1) 00 1^(k-2) exhibits k successive allowed windows. Hence these languages have exact saturation heights k.

## 5. Sharp extremal exponential rate at fixed cylinder complexity

The histogram counterexample above uses infinite-complexity holes. Here we solve the quantitative finite-complexity extremum asymptotically. For a fixed dyadic theta in (0,1), and integer m large enough that theta*2^m is integral, define R_m(theta) as the maximum, over holes B consisting of theta*2^m distinct length-m fair-symbol cylinders, of the nth-root survival rate

    rho(B)=lim_(n->infty) lambda(intersection_(j=0)^n F^(-j)(B^c))^(1/n).

For each finite language this limit exists: if p_L is the probability that a length-L iid word contains no forbidden m-word, then p_(L+J)<=p_L p_J by restricting to disjoint prefix and suffix. If any p_L is zero, the rate is zero; otherwise the elementary submultiplicative limit gives lim p_L^(1/L)=inf p_L^(1/L) (divide L by any fixed test length). The survival probability at height n is p_(n+m). A finite shift of the index does not change its root limit. The Hall error has the same root (constant factor d-c). A finite language admits a finite dyadic Markov refinement of the tent, so the exact spectral formula of the preceding A3 manuscript applies as well.

**Theorem 4 (sharp finite-memory escape asymptotic).** For every such fixed theta,

    R_m(theta) <= (1-theta)^(1/m),      lim_(m->infty) m(1-R_m(theta))=-log(1-theta).

The same conclusion holds when theta is any real in (0,1) and the hole mass is round(theta*2^m)/2^m. Equivalently, the minimum escape exponent -log rho among holes of fixed mass and memory m is (-log(1-theta)+o(1))/m. This is an all-m limit, not a geometric subsequence.

Upper bound: among n+1 tested starts select starts 0,m,2m,..., giving floor(n/m)+1 independent m-bit blocks. Their avoidance probability is (1-theta)^(floor(n/m)+1), hence the asserted root upper bound. In particular liminf m(1-R_m)>=-log(1-theta).

Lower bound: put C=-log(1-theta)>0 and fix epsilon>0. For every sufficiently large m choose ell=ceil(3 log_2 m), r=ceil(log_2(2ell)), and a family of s=floor((C+epsilon)*2^ell/m) binary ell-words, all of the following form:

    prefix 0^r 1, arbitrary middle avoiding 0^r, final 1.

There are at least 2^(ell-r-3) such words: the middle has length ell-r-2, and the union bound on occurrences of 0^r excludes at most an ell/2^r<=1/2 fraction. Since 2^r<4ell and ell/m->0, the available number exceeds s for large m. Choose any s of them. This is a cross-bifix-free (nonoverlapping) family: a proper suffix of length <=r cannot be a prefix since it ends in 1; a longer matching suffix would start with r zeros somewhere other than the initial position, impossible by construction. Thus two marker occurrences at starts whose positive difference is <ell are impossible, including self-overlap. At starts separated by >=ell they use disjoint independent blocks.

Let p=s/2^ell, so mp->C+epsilon and ell*p->0. For a length-m word the probability of at least one marker occurrence tends to 1-exp(-(C+epsilon))>theta. Here is a self-contained rare-event proof. Write M=m-ell+1, the possible number of starts. The jth inclusion-exclusion sum (j>=1 fixed) over intersections equals

    binom(M-(ell-1)*(j-1),j)*p^j,

when the upper entry is >=j, and zero otherwise. This counts j separated starts by subtracting (ell-1) times each start's rank minus one. Intersections with overlaps vanish. For every fixed j this tends to (C+epsilon)^j/j!. Alternating finite Bonferroni bounds and then increasing the truncation give the exponential limit for no occurrence. Therefore the occurrence event, a union of m-cylinders, contains enough cylinders to select a hole B of exactly the prescribed mass theta (or rounded theta_m).

Now bound the avoidance rate of the marker family from below. Let A_L count L-bit words avoiding all its markers. For L<ell, A_L=2^L. For L>=ell,

    A_L=2*A_(L-1)-s*A_(L-ell).

Indeed append one bit to each previously allowed word. Any newly forbidden marker must end at the last position, and is one of s choices. A valid marker-free prefix of length L-ell can be concatenated with any of these markers: no other marker can end earlier and overlap the final one, and any earlier disjoint marker would be in the prefix. This bijectively counts the newly excluded words. Write u_L=A_L/2^L. Its formal generating function is

    sum_(L>=0) u_L z^L = 1/(1-z+p*z^ell).

For each sufficiently large m, the denominator is positive at z=1 and negative at z=1+2p because (1+2p)^ell->1<2. Take a real root z_m between these values. Then z_m-1=p*z_m^ell=p(1+o(1)). The submultiplicative avoidance root sigma=lim u_L^(1/L) exists. It must be >=1/z_m: if smaller, the nonnegative series converges at z_m, and multiplying by its finite denominator using the recurrence yields the contradiction 1=0. Thus

    sigma >= 1-p(1+o(1)) = 1-(C+epsilon+o(1))/m.

If a word of length n+m has no marker anywhere, then none of its m-windows lies in the selected hole B, since B was chosen inside the marker occurrence event. Consequently rho(B)>=sigma. Hence limsup m(1-R_m)<=C+epsilon; epsilon was arbitrary. This proves the theorem, including for rounded hole masses since theta_m->theta. In particular at theta=1/2 the exact leading constant is log 2, and root rates can approach one at fixed derivative and invariant-density histograms even when every individual conjugacy is finite rational PL with a finite dyadic base refinement.

## 6. Evidence and literature

The first manuscript provided the exact two-valued Hall/escape correspondence and step-cap exponential theorem; this manuscript adds the necessary-and-sufficient essential-cover criterion, a fixed-histogram arbitrary-slow and nonuniform example, a complete finite saturation-depth classification, and an asymptotically sharp extremal escape exponent for prescribed finite cylinder memory. The marker/tower mechanism, submultiplicativity, Bonferroni argument and nonoverlapping-word counting are classical ingredients; no novelty is claimed for those separately. A scoped search on 2026-12-09 found Bonanno–Cristadoro–Lenci, *Maximal escape rate for shifts*, DCDS 42 (2022), DOI 10.3934/dcds.2022135 (individual-cylinder extrema); Cheriyath–Agarwal, *Subshifts of finite type with a hole*, arXiv:1905.11767 (unions of same-length cylinders, correlation formulas and escape-rate comparisons); and Agarwal–Cheriyath–Tikekar, *Escape rate for shifts with Markov measure*, J. Austral. Math. Soc. 121 (2026), DOI 10.1017/S144678872610158X. These establish the classical correlation/spectral framework, not the precise fixed positive hole mass/all-m extremal asymptotic as checked in this bounded search. Exhaustive external priority is not certified. The proof of the sharp constant above is self-contained and independent of a correlation-polynomial theorem.

Finite Lean verification: CapCover3.lean, Lean 4.36.0-rc2, ten declarations, only standard axioms (four finite certificates axiom-free), no sorryAx. Includes the threshold clipping inequalities, residue-disjoint tower arithmetic, explicit five-bit height-two language, and general special-word terminal inequality. The continuum probability and symbolic coding arguments are analytic. check_cap_cover3.py: exact independent diagnostics for heights 2..16 (65548 allowed states), 148 recurrence/inclusion-exclusion cases against exhaustive words, six dyadic tower counts H=4..128. These validate the discrete constructions, not the infinite limit proofs. No additional original-problem count.
