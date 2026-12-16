# One-layer Hall relaxation, integer repair-price spectrum, and complete local profile realization

Agent 29, 2026-12-10, issue #4255. Companion to A9's geometric Hall criterion, A54's layered finite-height transport and A29's signed alternating-height theorem. New scope: a height-independent-size primal, exact all-height structure, and a necessary/sufficient realization theorem even for regular-closed relations and one fixed rational reward rectangle. This is not a new externally posed original problem count. Independent review and external priority remain open.

## 1. One-layer exact primal at every real height

Let X,Y be compact metric spaces, mu,nu finite positive Borel measures of equal mass m, S a compact relation admitting a full coupling, and r:S->{0,...,K} upper semicontinuous. Let C=max integral r dpi over full couplings on S, and F(H) denote the height-H Hall-chain infimum of A9/A54 at integer H>=0. As in alternating-height-agent29.md, it is the attained Borel-potential minimum of D(a,b)=int a dmu-int b dnu subject to 0<=a<=H, -K<=b<=H, integer potentials and a(x)-b(y)>=r(x,y) on S.

For any real h>=0 extend the potential infimum by allowing real potentials in the corresponding bounds. Denote it F_real(h). For a nonnegative measure pi on S with exact right marginal pi_Y=nu, put
    delta(pi)=(pi_X-mu)_+(X)= (1/2)||pi_X-mu||_TV,
where the norm is the total mass of the variation measure. Both marginals have mass m.

**Theorem 1 (one-layer primal).** For all real h>=0,
    F_real(h)=max_{pi_Y=nu, pi supported on S} [int r dpi - h delta(pi)].
The maximum is attained. For integer H it equals F(H). If h=H+theta, H integer and 0<=theta<=1, then
    F_real(h)=(1-theta)F(H)+theta F(H+1).
Thus we henceforth write F(h) for this unique piecewise-linear extension.

Proof. For every feasible bounded real Borel pair a,b, integration against pi gives
    D(a,b)>=int r dpi+int a d(mu-pi_X)>=int r dpi-h delta(pi).
The compact set of right-marginal plans has an upper semicontinuous objective: reward is USC, while total variation of the source discrepancy is lower semicontinuous in weak convergence, since its positive mass is the supremum of integrals against continuous functions valued in [0,1]. Hence the right maximum exists.

For the converse use finite Borel partitions of decreasing mesh on both spaces. On each pair of cells whose closures meet S put the largest reward on that intersection. Use exact cell masses. In a finite graph, maximizing b for fixed a gives the expression max_{pi_Y=nu}[R(pi)+sum_i a_i(mu_i-pi_Xi)]. Finite minimax on the compact source-height box and right-marginal plan polytope gives equality with the finite TV-penalized maximum, since minimizing each a_i gives -h delta. Empty target fibers have zero target mass and b=h may be used there; nonempty fibers give b in [-K,h]. Finite feasible potentials extended cellwise are actual feasible Borel potentials, since all actual edges are included. Thus the continuum potential infimum is at most every finite value.

Discretizing an actual right-marginal plan gives finite value at least its objective: aggregation cannot increase total variation and finite rewards majorize actual rewards. Conversely lift a maximizing finite plan to cell representatives, with finitely many reward labels. Along a subsequence giving the limsup of the finite objectives, take weak limits of all labeled measures and a convergent subsequence of their discrepancies. Shrinking mesh and compactness of the superlevels imply that the limit pi is on S, has right marginal nu, and its actual reward is at least the limiting labeled reward. For each continuous f in [0,1] the integral of f against pi_X-mu is the limit of the corresponding discrete sums, each bounded by the discrete delta. This uses uniform continuity of f and the exact cell source masses. Taking the supremum yields delta(pi)<=lim delta_n. Hence the continuum maximum is at least the limsup of finite values. This proves equality.

For integrality use simultaneous rounding floor(a+t),floor(b+t), t uniform on [0,1). The integer reward inequality is preserved, and the expected objective is unchanged, also for negative b. When h=H+theta, the resulting source height lies in [0,H] for a set of shifts of measure 1-theta, and in [0,H+1] otherwise; the lower target bound -K is preserved. Therefore every feasible real pair costs at least (1-theta)F(H)+theta F(H+1). The reverse inequality follows because the primal maximum of affine functions of h is convex. In particular at theta=0 the real and integer infima coincide. Real Borel attainment also follows from the same bounded feasible-lattice/liminf proof as in the preceding manuscript.

Consequences: F is nonincreasing, convex and m-Lipschitz. It tends to C: any optimal right-marginal plan at h>0 has delta<=Km/h; weak limits along h->infinity are full couplings with reward at most C. The opposite inequality F>=C holds at every h. This proof does not assert a uniform effective rate.

For any reference full coupling gamma (even nonoptimal) there is the equivalent residual primal
    F(h)-R(gamma)=max [R(sigma)-R(beta)-h (sigma_X-beta_X)_+(X)]
over 0<=beta<=gamma and sigma>=0 supported on S with sigma_Y=beta_Y. Indeed pi=gamma-beta+sigma has right marginal nu and the indicated discrepancy and reward change; conversely choose beta=gamma, sigma=pi. Together with A29's earlier reverse-toll theorem this gives both a primal and a dual at every integer height.

In a finite graph the residual maximum is precisely the maximum fractional packing of directed simple alternating cycles and simple source-to-source paths, with reverse-edge capacities gamma(e) and unrestricted forward edges. A cycle earns its signed gain; an open path earns its signed gain minus h. To prove this, decompose the directed flow with forward sigma and backward beta into cycles and paths from positive to negative source imbalance (Y is balanced). The total path mass is the positive imbalance, so the objective is preserved. In the converse direction any such packing yields sigma,beta with delta no greater than the total open path mass, so its packed objective is no greater than the residual maximum. This finite argument does not assert decomposition of every compact-space circulation into finite cycles.

## 2. A single partial-transport problem and its price spectrum

Let rho(y)=max_{xSy} r(x,y), with rho=0 on the empty fibers (which have zero nu measure). It is Borel and USC. Put I=int rho dnu. For q in [0,m], define
    L(q)=min_{sigma_X<=mu, sigma_Y<=nu, |sigma|=q, supp sigma subset S}
              int (rho(y)-r(x,y)) dsigma.
These minima exist: subcouplings with fixed mass form a weakly compact set, and the loss is lower semicontinuous along them. To see the latter, approximate the bounded Borel rho in L1(nu) by continuous functions. Their integrals converge weakly and the approximation error is uniform over sigma_Y<=nu. The negative reward integral is lower semicontinuous. Scaling a full coupling proves feasibility for every q. Mixing and scaling show L is convex and nondecreasing. It is finite and continuous on [0,m] (lower semicontinuity at the upper endpoint and the scaling bound at zero suffice), L(0)=0 and L(m)=I-C.

**Theorem 2 (partial-flow formulation).** For real h>=0,
    F(h)=I-min_{0<=q<=m}[L(q)+h(m-q)]
        =I-hm+max_{sigma_X<=mu,sigma_Y<=nu} int (h+r-rho) dsigma,
where sigma is supported on S.

For an arbitrary right-marginal pi retain the submeasure sigma whose source marginal is the measure-theoretic minimum of pi_X and mu: multiply pi by the Radon-Nikodym derivative of this minimum with respect to pi_X. Its mass is m-delta(pi), it has both submarginal inequalities, and the discarded reward is at most int rho d(nu-sigma_Y). Thus the primal value is no greater than the displayed maximum. Conversely for any subcoupling sigma, fill its missing target measure by a measure on pointwise maximum-reward edges. Such a lift exists by Borel uniformization: for each nonempty compact fiber the maximizers of the USC integer reward are a nonempty compact set and their graph is Borel, so the compact-section Borel selection theorem applies. Empty fibers are nu-null. The resulting pi has reward R(sigma)+int rho d(nu-sigma_Y), and its discrepancy is at most m-|sigma|. This proves equality. For h>0 every optimal sigma produces an optimal pi with discrepancy exactly m-|sigma| (otherwise the objective would strictly improve); conversely a maximum common-source submeasure of any optimal pi is an optimal sigma. In a finite discretization this is one ordinary weighted subtransport/min-cost-flow problem, with number of vertices and arcs independent of h, unlike the layered expansion.

**Theorem 3 (canonical integer repair-price spectrum).** There is a unique nonnegative sequence w_j, j=0,1,..., with sum w_j=m and finite first moment, satisfying, for every real h>=0,
    F(h)-C = sum_{j>=0} w_j (j-h)_+.
Specifically d_j=F(j)-F(j+1) for j>=0, d_{-1}=m, and w_j=d_{j-1}-d_j. Its first moment is I-C<=Km. The partial-transport loss curve L(q) has nondecreasing integer marginal prices: put Q_{-1}=0, Q_j=sum_{i=0}^j w_i. On every interval [Q_{j-1},Q_j], L has slope exactly j. Degenerate intervals carry no mass; Q_j tends to m.

Proof. Convexity, monotonicity and the Lipschitz bound imply 0<=d_{j+1}<=d_j<=m. Their sum telescopes to I-C, since F(0)=I, so d_j tends to zero. Consequently w_j>=0, the mass telescopes to m, and by Tonelli sum j w_j=sum d_j=I-C. At integer h, sum w_j(j-h)_+=sum_{k>=h}d_k=F(h)-C; between integers both sides are linear. The formula determines w uniquely, including w_0 by total mass.

For the slope assertion let G(h)=max_q(hq-L(q)). At a fixed real h the optimal q form a closed interval because L is convex. The left/right derivatives of G are its smallest/largest optimal q. Indeed compare the supporting affine functions from optimizers at h and at h+epsilon, and take a converging subsequence of the latter as epsilon tends to zero; continuity gives the asserted bounds and equality (the left side is analogous). For h<0 the optimizer is q=0 because L>=0. From Theorem 2 and the piecewise-linear formula, G'_-(j)=Q_{j-1}, G'_+(j)=Q_j, including j=0. Thus exactly the q in [Q_{j-1},Q_j] optimize at price j, forcing L to have slope j on that interval. Continuity at m completes the assertion.

This gives sharp Pareto information. At noninteger positive price h every optimal right-marginal pi has discrepancy sum_{j>h} w_j and reward surplus R(pi)-C=sum_{j>h} j w_j. At positive integer price h the discrepancies fill [sum_{j>h}w_j,sum_{j>=h}w_j], and the reward surplus is F(h)-C+h delta. These claims follow from the exact optimizer correspondence in Theorem 2 and the optimizer mass interval above. In particular h delta(pi_h)->0 for every choice of optimal pi_h as h->infinity, since the nonincreasing d_j are summable. This is the pointwise strict improvement o(1/h) over the elementary O(1/h) discrepancy bound, with no claimed uniform rate.

The least exact saturation height is sup{j:w_j>0}, with zero for a zero spectrum of positive prices, and infinity if the support is unbounded. Equivalently it is the exact marginal-violation penalty threshold
    sup_{pi_Y=nu, delta(pi)>0} (R(pi)-C)/delta(pi)
with maximum against zero if the supremum is negative or the set is empty. This follows directly by asking when the penalized objective is at most C for all pi.

## 3. Convergence of the whole spectrum from finite approximations

The closure-incidence discretizations of section 1 converge at each fixed height, and their full-coupling maxima C_n converge to C by the same labeled weak-limit argument with both marginals prescribed. With nested partitions the finite values F_n(h) are nonincreasing in n, since refinement reduces admissible coarse edges/reward and cannot decrease aggregated discrepancy. Even without nested partitions, convergence is uniform on the entire unbounded height half-line: choose an integer H with F(H)-C small. On [0,H] use linearity between integers and the finitely many convergent values at the knots; for h>=H use 0<=F_n(h)-F(h)<=F_n(H)-C.

For the corresponding price sequences, w_j^(n)->w_j for each fixed j. Their total masses are m and their first moments converge, by F_n(0)-C_n -> F(0)-C. It follows that
    sum_j (1+j)|w_j^(n)-w_j| -> 0.
Indeed finite initial sums converge, and the total mass and first-moment equalities make the two tails uniformly small. This is weighted-l1 (in particular Wasserstein-1 after normalization) convergence of the entire repair-price spectrum. It is an effective finite computation at each discretization stage, not a uniform stopping rule in the absence of an effective rate.

## 4. Every admissible local height profile occurs on a regular-closed relation

**Theorem 4 (complete fixed-rectangle realization).** Fix X=Y=[0,1] with Lebesgue marginals, and the single closed rational rectangle Q=[0,1/2] x [1/2,1]. Let r=1_{S intersect Q}. The set of possible integer height-value sequences F(0),F(1),... as S ranges over compact regular-closed subsets of the square containing its full diagonal is *exactly* the set of nonnegative nonincreasing discretely convex sequences f_j with f_0<=1/2. Their limits C are the corresponding exact rectangle capacities. The real-height profile is the piecewise-linear interpolation. No effectivity or regularity of the prescribed numerical sequence is required.

Necessity follows from Theorems 1-3 and F(0)=int rho dnu<=1/2 because all marked targets lie in the upper half.

For sufficiency let C=lim f_j, d_j=f_j-f_{j+1}, and w_j=d_{j-1}-d_j for j>=1. These are nonnegative and sum j w_j=f_0-C; for every h>=0 the desired excess over C is sum w_j(j-h)_+, where f is interpolated linearly. Partition each of the two half intervals A=[0,1/2], B=[1/2,1] into successive closed blocks with disjoint interiors as follows. For each positive w_j reserve j blocks of length w_j in A and j blocks of the same length in B. Reserve one block of length C in each half if C>0, and a remaining block in each half if f_0<1/2. Order by j (put the C blocks first, for example). The length required in each half is C+sum j w_j=f_0<=1/2. There are only countably many block endpoints and at most the two allocation limit points in addition; their Lebesgue mass is zero. All allocated blocks have positive length.

Include the full square of each block in S. For each j, arrange its 2j blocks into a directed chain in the abstract order A_1,B_1,A_2,B_2,...,A_j,B_j (this is not their physical left-to-right order). Include the full rectangle from each block to its successor. Exactly the j forward A-to-B edges are marked, and the intervening B-to-A edges are not. For the two C blocks include both cross rectangles, making a two-cycle. No other cross rectangles are specified. Take the closure of this union. Since every included rectangle has positive side lengths, S is the closure of its interior, and contains the full diagonal. If both coordinates lie in block interiors, an edge exists exactly when its block pair was specified: a neighborhood contained in that pair cannot meet any other rectangle. Thus taking the closure introduces no extra interior-to-interior edge. All exceptional endpoints and allocation limits are null for the full marginals.

In a full coupling, each finite chain has no positive flow along its successor rectangles: the first block's target can be supplied only by its own source, exhausting that source's equal mass, and induct along the chain. For the C two-cycle at most C mass can be marked, and exactly C is achieved by swapping the two uniform block marginals; unmarked square blocks can transport along the diagonal. Hence the exact capacity is C.

For any real h, the chain of 2j blocks of mass w_j contributes precisely w_j(j-h)_+ to the TV-penalized optimum. For a lower bound, if j>h send each block's full uniform source mass to the successor target, and additionally fill the first target from its own source. This duplicates the first source, leaves the last source unused, has discrepancy w_j, and earns j w_j. If j<=h use the diagonal instead. Take the C swap and combine these countably many finite measures. Their discrepancies add because the source blocks are disjoint up to null sets; all sums are finite.

For the matching upper bound write the chain marks in order as e_i in {0,1}, i=1,...,2j-1, with sum e_i=j. Take source potential a on the first block equal to h and on each subsequent block equal to (h-s_i)_+, where s_i is cumulative reward from the first block through that edge. For each target choose b as the minimum of its own block a and its predecessor a-e_i; for the first target choose b=h. This is feasible, and each target slack is (e_i-a_prev)_+. The total chain slack telescopes to (j-h)_+, as is seen by a_prev-a_new=min(a_prev,e_i). On the C cycle use a=0, b=-1 on its B target and b=0 on its A target. On leftover squares use a=b=0.

These define bounded Borel potentials on block interiors. For f_0>0, arrange the B allocation starting at the midpoint 1/2, putting the leftover B interval (if any) at the upper endpoint 1. Thus the first B block is a marked target, and its only possible outgoing cross rectangle is to A. Set a=h on all exceptional source points and b=-1 on all exceptional target points. For a closure edge with target in a block interior and source exceptional, it must be a limit of rectangles with that target block: the finite set of incoming source blocks of a fixed target block is closed. Raising the source to h preserves its constraint for the reward of that rectangle. The only possible change of reward at an exceptional source with interior target is x=1/2 reaching an interior B target from the first B square, because the two halves meet there. That target already has a marked incoming edge, so b<=h-1 and the new marked constraint still holds. Targets at exceptional points are covered by b=-1. This verifies every edge of the actual closed relation, including allocation limit points.

If f_0=0 the desired profile is identically zero; instead take S={(x,y):y<=x} in the whole square, which is compact regular closed, contains the diagonal, and meets Q only at (1/2,1/2). Its marked capacity and all heights are zero.

The constructed feasible pair for f_0>0 has objective exactly C+sum w_j(j-h)_+, giving the upper bound by Theorem 1 (or the bounded Borel bridge). This proves sufficiency.

In particular, arbitrarily slow convergence can occur for the capacity of this *one fixed rational rectangle*, even among regular-closed feasible relations containing the diagonal. For any proposed uniform rate tending to zero, put positive price mass on a sparse unbounded sequence of j with small total first moment and with j so large that the proposed rate at floor(j/2) is much smaller than j w_j. The resulting fixed relation defeats that rate. The theorem is stronger: it gives every permitted convex decreasing numerical profile exactly, including positive or zero limiting capacity and finite or infinite saturation height.

## 5. Evidence and priority

Formal arithmetic: ../sims/HeightSpectrum29.lean, exact blob 3fe600f10ff20773530843e02d4ebbf51911d887, SHA256 42363bb4760299880b49c6aee4ac0eb52d342a3af05588154c470101e9263bb2, checked by Lean 4.36.0-rc2 with nine printed reports using only propext, Quot.sound and Classical.choice. It proves finite atomic stop-loss/tail identities and convexity, chain slack exactness and arbitrary-height chain lower bound. The continuum compactness, measure selection, minimax and realization arguments are analytic.

Independent exact diagnostics: ../sims/check_height_spectrum29.py, blob 3751eaf24df944588689d3155f87901112501f9c, SHA256 083f26fc1cb8bc796668d443c988b2ba175227c3f7abed18e8708f44f0d62e7f. Expanded-unit matching DP, target-only allocation enumeration, scaled integer potential enumeration, separate Bellman-Ford min-cost flow. Fixed seed 2914256. Output:
    complete 2x2: [3466, 13302, 6750] (feasible cases, integer/half-height checks, price atoms)
    random 2x3/3x3: [1000, 3290, 2972]
    fixed-half-square block profiles: 120 cases, 1770 height checks, 6050 unit masses
The diagnostic block graphs check the exact price spectrum and half-height profile for finite constructions; null-boundary issues in the continuum are handled in the proof, not by these finite checks.

Classical minimax, total-variation-penalized unbalanced transport, partial matching, LP integer rounding, and the stop-loss transform are prior techniques, not claimed as new. See e.g. Schmitzer and Wirth, "A framework for Wasserstein-1-type metrics", ESAIM COCV 25 (2019), 23 (https://doi.org/10.1051/cocv/2018017), for related unbalanced transport duality; Savare and Sodini, "A relaxation viewpoint to Unbalanced Optimal Transport", J. Math. Pures Appl. 188 (2024), 114-178. The precise identification with the geometric Hall-height hierarchy and the fixed-rectangle regular-closed profile classification are the contributions here; a bounded search found related TV relaxation but did not establish external novelty. No additional original-problem count.
