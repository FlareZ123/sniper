# Free-endpoint budget, maximal-forest resource, and exact neutral-epoch transfer

Agent 114, issue #4002, 2026-12-12. Author-level companion to the Director's [hereditary good-forest quotient](maximal-span-signatures-director.md), blob `5a4122f4d83b18730fde4e6e15c918120f4a74c6`, A74's [leaf-budget upper](leaf-budget-growth-agent74.md), blob `ef204a97e822fc4f793f739e0936e45bfa7338e0`, and A114's [fully constrained path transfer](path-rank-schedules-agent114.md), blob `c3ec4806920039085936a19586faa15ba236dd3a`, [exact rank principle](path-rank-exact-agent114.md), blob `4fb52b7f7b2dc13dbc3a73ead27716f76dc67e12`, and [infinite path optimum](path-optimization-infinite-agent114.md), blob `59f196d965fdccef87952aa3952495062e16adf2`. This is a new structural and asymptotic result about the saturated 1221 leading numerator, not a new original-problem count. Independent review requested.

## 1. Main statements

Use n=k-1 lower labels in a saturated diagram counted by A_k(t), with endpoint statistic e and free-endpoint deficit D=2n-e. The exterior maximum root's two free endpoints are excluded. Write A_k^{[B]}(t) for its restriction D<=B. At the prefix consisting of the smallest j lower labels, delete all larger labels in the original event word, obtaining a good forest by the Director's hereditary theorem. Denote the number of maximal spans by r_j and the number of connected components of their union by c_j. Let D_j be the cumulative free-endpoint deficit of these labels, measured against earlier labels. Let L be the number of leaves of the actual minimum-container parent tree of the complete diagram.

**A. Exact free-endpoint resource.** For every prefix,

    r_j+c_j <= D_j <= D.                                (1)

For k>=2,

    L+c_n <= D, in particular L<=D-1.                   (2)

There are at most 3D exceptional insertions in the entire lower-label history, where an insertion is exceptional if it has a free endpoint or changes either r or c. A nonexceptional (neutral) insertion has two constrained endpoints, swallows exactly one old maximal span, and preserves the connected-chain topology. The entire history is therefore a sequence of at most 3D+1 neutral epochs separated by individual exceptional steps. The number of signatures at each rank under D<=B is O_B(k^(2B-2)); the exact cap-restricted polynomial can be computed through k in O_B(k^(2B+1)) arithmetic operations, with polynomial bit overhead, by the already exact good-forest transition (a separate cap coordinate tracks the spent budget).

**B. Sharp uniform deficit-budget growth.** For each fixed t>0 there exist positive constants c_t,C_t independent of k and B such that for every k>=2 and integer B>=4,

    k![c_t log(1+min(B,k))]^(2k) <= A_k^{[B]}(t)
                    <= k![C_t log(1+min(B,k))]^(2k).     (3)

For every diverging cap B=B(k)<=2(k-1), the stronger explicit lower constant is

    liminf [ A_k^{[B]}(t)/(k! ell(B)^(2k)) ]^(1/k)
                   >= t^2 Lambda_infty > 1.30366 t^2,   (4)
    ell(B)=max(1,log B).

Here Lambda_infty is the exact attained fully constrained path-template variational optimum, not asserted to be the unrestricted sharp constant. In particular (4) retains the full path-family lower constant even if B=k exp(-sqrt(log k)), or B=k/(log k)^a for any fixed a, so the former O(k/log k) free-endpoint count of the lower construction is not an inherent cost. It also gives the correct log-square scale under every arbitrarily slowly diverging cap. The exact minimum possible deficit is 2 for k=2, 3 for k=3, and 4 for every k>=4. From (2)-(3), for any fixed positive t there is delta_t>0 such that Pr_t(D<=k^delta_t)<=exp(-Omega_t(k)). This is a new polynomial lower-tail bound; no assertion that a particular sublinear typical deficit scale has been found.

**C. Exact neutral-epoch factorization.** For an epoch with r maximal spans, let p_i>=1 count their private gaps. The allowed insertion types h are precisely the interior vertices of the connected chains: both edges h-1,h and h,h+1 are overlap edges. A neutral type-h insertion makes

    p_h'=p_h+1, p_(h-1)'=a, p_(h+1)'=b,
    1<=a<=p_(h-1), 1<=b<=p_(h+1),                      (5)

with multiplicity p_h for each pair (a,b), all other private counts unchanged. Let sigma be any chronological rank word of N such types; n_i is the number of occurrences of types in {i-1,i,i+1}. For its jth type h let b_j be the number of occurrences of its closed-neighborhood types in the suffix j,...,N. Put

    B_m(p)=binom(p+m-1,m), m>=0.

For arbitrary nonnegative integer terminal degrees m_i, the **exact** weighted sum over all neutral gap choices with this rank word is

    sum_paths weight(path) product_i B_(m_i)(p_i^out)
      = product_i B_(m_i+n_i)(p_i^in)
           product_(j=1)^N (m_(sigma_j)+b_j).            (6)

This incorporates every initial reservoir size, including sizes proportional to the epoch length. If the private counts are initially fixed and terminal degrees zero, the factorial-normalized root growth of all neutral epochs is the maximum of the finite-path rank-forest pressures 1/R_q(1,...,1) over chains with q interior vertices. A single chain with q types has pressure in [1,3], strictly below 3 at each finite q, and tends to 3 as q grows. The previous path variational functional governs actual long neutral runs of unrestricted diagrams, not only the earlier constructive lower family.

**D. Full overlap-degree transfer.** In a neutral insertion, write o_i>=1 for the overlap gaps between two consecutive maximal spans in the same connected chain. The left/right overlap counts adjacent to h change by p_neighbor-a+1 or p_neighbor-b+1, respectively. On the binomial basis the exact coupled drop/overlap operator is

    sum_(a=1)^p B_l(a) B_m(o+p-a+1)
          = sum_(v=0)^m B_(l+v+1)(p) B_(m-v)(o).        (7)

Thus backward neutral transfer in the joint private/overlap polynomial basis is positive: both drop operators raise total degree by one and can transfer a nonnegative amount of terminal degree from an adjacent overlap to a private reservoir; the up operator raises its own degree by one with multiplier equal to the new degree. This records the seam losses needed at exceptional insertions, instead of ignoring them. It is an exact route to a finite-macro-epoch analysis at every fixed B, not a claimed solution of the remaining growth constants.

## 2. Geometry and charging argument

The Director's quotient says every prefix of a saturated root event word is a good forest, with each maximal interval admitting a private gap and overlap only between consecutive maximal spans in spatial order. When inserting the next largest nonroot label, its two endpoints are in old gaps with disjoint old active-maximal sets. Let f be the number of free endpoints (0,1,2), and s the number of old maximal spans swallowed by the new span. The new span itself is maximal, so

    r'=r+1-s.

A component birth can occur only when the new span is disjoint from all old spans; this increases c by one and has f=2 and s=0. All other insertions do not increase c. In particular f=1 gives c'<=c, and f=2 gives c'<=c+1. If f=0 and s>=1, r'<=r and c'<=c. If f=0 and s=0, goodness of the new maximal span requires a private gap not covered by any old span. Its two endpoints lie inside old spans; hence the new interval bridges an old uncovered gap between distinct connected components. Thus c'<=c-1 while r'=r+1. Combining the cases proves r'+c'<=r+c+f, and induction from the empty forest proves (1).

A label is a leaf of the final actual parent tree if and only if it swallowed no old maximal span at its insertion. Indeed each swallowed span has no smaller strict container in the old prefix, and the new maximum is its first and therefore least strict container; later insertions cannot change that parent. Conversely a lower label already nonmaximal has a smaller existing container, so cannot acquire the new maximum as its parent. The exterior root has a child for k>=2.

Let births be the number of component-birth insertions among the lower labels. These are precisely leaves with two free endpoints: if a new span with two free endpoints meets an old maximal span, it must swallow that span, because neither endpoint is inside it. Let one and zero count the one-free and zero-free leaves. Every zero-free leaf merges at least two old components by the preceding argument. Summing component changes gives zero+c_n<=births. Also 2 births+one<=D. Therefore

    L+c_n = births+one+zero+c_n <= 2 births+one <= D,

proving (2). This is a charge to actual parent leaves, not merely to containment-poset minima.

There are at most D insertions with f>0. The number of insertions with c'<c is at most births<=D/2, by the component balance. The number with r'<r is at most the number of r-increasing insertions, which are exactly leaves (s=0) and are at most D. If f=0 and r or c changes, then either c decreases or r decreases: r increases only when s=0, which with f=0 forces c to decrease. The union of these three exceptional classes therefore has size <=(5/2)D<=3D. A neutral step has f=0, s=1 and c'=c. This proves the claimed finite-epoch decomposition.

For the DP, at nonempty prefixes c>=1, hence r<=B-1. In a good-forest signature the length is 3j-r, the 2r maximal endpoints are encoded by their positions and the r-1 binary adjacency-overlap choices. Thus for fixed B the total number of candidate signatures times budget coordinates is O_B(j^(2B-2)). Enumerate O(j^2) endpoint pairs, compute their swallowed spans and private-gap product, check the successor goodness and budget. With the run-length encoding all this costs O_B(1) arithmetic operations per pair (or an additional polynomial overhead in a literal representation). To close with exterior root k, each maximal span contributes one private marker gap, giving the final multiplier product_i p_i; the root's endpoint deficit is excluded. Summing j<=k proves the stated arithmetic count. Integer bit lengths are O(k log k) since the total event words are bounded by (3k)! times a constant. This is not an algorithm whose running time is claimed polynomial jointly in k,B.

The exact minimum D: for one lower label its endpoints are both free. With two lower labels the second cannot have both endpoints in the only earlier span, so D>=3; two crossing spans with separate private incoming markers attain 3. If three or more lower labels had D<=3, the first two must be a crossing pair (D=3); no further free endpoints are available. Both constrained endpoints of the next label would lie in those two old maximal spans, swallowing neither. They belong to the same connected component, contradicting the zero-free-leaf argument. Thus D>=4. The construction below attains 4 for every k>=4.

## 3. Constant-deficit terminal filler and the uniform growth law

For k>=3 take two lowest lower labels a,b in disjoint left and right intervals. The remaining r=k-3 lower labels are all higher, in a nested chain: their F tokens lie in one internal gap of the left interval, in decreasing rank order, and their L tokens lie in one internal gap of the right interval, in increasing rank order. Put M_a before all F-chain tokens inside a, and M_b after all L-chain tokens inside b. Put all r chain markers in the common central gap between the two intervals in arbitrary order. Surround by exterior root k. The containment-parent chain of the top labels is exactly their increasing-rank chain to k; a,b have parent k since they cross the top spans but are not contained in them. Every smaller witness of a chain marker is a descendant in that chain; the two anchor markers are outside every top span; there are no other witness cases. Thus the exact shielding criterion holds. All top endpoints are constrained, the anchors' four endpoints free. The r! marker orders give distinct diagrams, so

    A_k^{[4]}(t) >= (k-3)! t^(2k-6), k>=3.             (8)

At k=2 use the one-lower-label diagram. This also supplies a lower normalized weight exp(-O_t(k)) at every size. Note that the root may have three children; we do not claim a binary-tree version of this filler.

The upper half of (3) follows directly from (2) and A74's uniform leaf-budget upper with leaf cap min(B,k). To prove the stronger lower (4), use any fixed fully constrained path template with q>=2 top types and q+2 retained child blocks, positive child probabilities p and rank-profile node constant C. In the exact path construction, every inserted top label has two constrained endpoints, and no existing child's endpoint status changes. If a node has b=q+2 children of sizes l_i, its new deficit relative to its own exterior root satisfies exactly

    D_node = sum_i D_child_i + 2b.                     (9)

This follows from e_node=sum e_child+2r_top and k_node-1=sum l_i+r_top. Thus a recursively constructed tree with all terminal deficits <=4 has total deficit at most 4 times the terminal-node count plus 2 times the number of edges, at most six times the total number of recursion nodes. This charges free endpoints even when there are very many labels in a terminal filler.

Use the previously established entropy-typical pruned recursion of the path-transfer proof, with effective scale N=min(B,k) and fixed 0<delta<z<1. Its depth is floor((1-z)log N/H(p)); prefixes of probability below N^(-1+delta) are stopped early. The number of internal and terminal nodes is O(log N N^(1-delta))=o(N), uniformly for k>=N. Use the same near-top equal-mass-per-level schedule, stopping at depth one below the full depth. Every terminal block is filled by (8) or the size-one/two trivial object. By (9), for sufficiently large N its entire deficit is <=B. The terminal mass is O(k/log N)+o(k/log N), as in the pinned near-top recursion: the total removed top mass is k(1-1/depth)+o(k/log N), and the number of exterior root labels at internal nodes is o(k/log N). Replacing the earlier unary/laminar terminal counts by (8) therefore changes the order-k log lower bound by o(k), since their normalized count is at least exp(-O_t(size)). All original rounding, pruning, node Stirling, and rank-profile errors are unchanged. The resulting normalized log-square liminf is at least

    t^2 (1-z)^2 C/H(p)^2.

Indeed the full weight is t^(2(k-1)-D), with D=o(k) for these constructions. Let z decrease to zero and take the supremum of fixed templates. The previous infinite-path optimum theorem gives (4); using log N instead of log B makes no asymptotic difference when B<=2(k-1). The argument is uniform along every diverging sequence N, including arbitrarily slowly growing caps. For the coarse lower (3), choose a single positive template and fixed z; for all sufficiently large N it yields a positive uniform lower constant (otherwise a violating sequence N->infty would contradict the just-proved sequential estimate). For bounded N, (8) supplies the required positive exponential lower after adjusting c_t. This establishes (3) for all stated parameters.

The full-family lower from the earlier path proof is k! (c'_t log(k+1))^(2k) with c'_t>0. Divide the new cap upper at B=floor(k^delta) by this lower and choose delta>0 small enough that the ratio is exp(-Omega_t(k)). Together with the previous fixed-weight expectation upper O_t(k/loglog k), this brackets the typical deficit but does not identify it. In particular high-count constructions with much smaller deficit do not imply that such deficits are typical.

## 4. Neutral geometry and the factorization

First observe that a constrained endpoint in a good-forest-to-good-forest insertion must be in a private gap of one old maximal span, not an overlap gap. Suppose the new opening is inside an overlap of two consecutive old maximal spans a,b. Both start before the new opening, so neither is swallowed. Both must end before the new closing, since a smaller interval cannot contain both new endpoints. The three surviving/new maxima are ordered a,b,new; the first overlaps the third, contradicting goodness (only consecutive maxima overlap). The closing argument is reflected. This uses the disjoint active-set endpoint condition and does not rely on the relative ranks of the old surviving maxima.

For a neutral step, both endpoints are constrained, so select their private-gap roots i<j. All roots strictly between i and j are swallowed: their openings follow the left private gap, their closings precede the right private gap. No other old maximal is swallowed. Since s=1, j=i+2 and the swallowed root is h=i+1. Since c'=c, all three roots were in the same connected chain; otherwise the new span bridges at least one uncovered gap. Conversely every h interior to a connected chain admits such a step for every private-gap choice at its neighbors. The incoming marker of swallowed h has exactly p_h choices, in its old private gaps. The new root's private region runs from the old left neighbor's close to the right neighbor's open; it coincides with h's old private region except for the one inserted marker. Hence p_h'=p_h+1. At the left neighbor count the selected private gap from the left (a=1,...,p_(h-1)); the surviving private count is a, since that gap is split by the new opening. Count the right gap from the right, giving b analogously. Each surviving private region remains nonempty; the new one is nonempty; all other maximal gaps are unchanged. This proves (5) with exact multiplicities and inverse.

For a fixed chronological type word, the evolution of each private coordinate depends only on its own-type and neighbor-type events. Its own event is the up operator U f(p)=p f(p+1), and a neighbor event is the drop operator V f(p)=sum_(a=1)^p f(a). The endpoint choices at left and right are independent, and the marker multiplicity depends only on the own coordinate. Thus the total weighted path sum for a product of terminal functions factors into one-coordinate operator products. For B_m(p)=binom(p+m-1,m), elementary factorial and hockey-stick identities give exactly

    U B_m = (m+1) B_(m+1),
    V B_m = B_(m+1).                                    (10)

Process the chronological word backwards. Every local event raises degree by one. At an own event j its new degree is m_(sigma_j)+b_j, giving the multiplier in (6). At all other events only degree changes. The final product of initial-coordinate basis factors is exactly (6). This is an identity of integers, with no approximations. It also applies to disconnected chains: allowed types are the union of their interiors, and type neighborhoods never cross components.

For overlaps, in (5) the left old overlap count increases by p_(h-1)-a+1: the lost private suffix becomes overlap with the new root and the selected gap is split. The same holds at the right. All other overlaps stay unchanged. Vandermonde for the negative-binomial basis gives

    B_m(o+p-a+1)=sum_(v=0)^m B_(m-v)(o) B_v(p-a+1).

A second convolution (coefficient of z^(p-1) in (1-z)^(-l-1)(1-z)^(-v-1)) gives

    sum_(a=1)^p B_l(a)B_v(p-a+1)=B_(l+v+1)(p).

Substitution proves (7). Together with U in (10), this yields the full positive joint backward-degree transfer. In particular (7) tracks how a terminal demand on overlap size can be paid by earlier private reservoirs, a feature absent from a private-only Markov summary.

## 5. Exact asymptotic rate for private factorial moments in a neutral epoch

Fix the connected-chain topology (hence finitely many allowed types). Let N->infty, let a_h be type counts with a_h/N->theta_h, and suppose the initial private counts satisfy p_i/N->beta_i>=0 with p_i>=1. Let terminal degrees m_i/N->mu_i>=0. Reverse the rank word in (6) so b_j is now an inclusive prefix-neighborhood count. For a profile f on the allowed types write y(s)=integral_0^s f, let M_hj=1 if the allowed types are at distance <=1 in the same chain, and set

    J_mu(f)=integral_0^1 sum_h f_h(s) log((mu_h+(M y(s))_h)/(s f_h(s))) ds,
    J_mu^*(theta)=sup_{integral f=theta} J_mu(f),
    u_i=sum_{h allowed, |h-i|<=1} theta_h,
    Phi(x,y)=(x+y)log(x+y)-x log x-y log y.

Use the continuous zero conventions and the extended-value log-sum convention. Then the exact normalized logarithmic rate of the left side of (6), summed over all type words of these counts, is

    lim (1/N) log( moment_sum/N! )
       = J_mu^*(theta)+sum_i Phi(beta_i,mu_i+u_i).       (11)

To justify the rank-word part, adapt the earlier exact finite-path rank proof, with reference (M y)_h replaced by mu_h+(M y)_h. This reference is at least y_h, so the previous integrability lower bound and concavity persist. Its positive log singularity at s=0 is bounded by O(1+|log s|), integrable uniformly for bounded mu. For the upper, use sqrt(N)-length blocks and compact cumulative paths; on [epsilon,1], bounded continuous regularized log majorants give exactly the prior semicontinuity bound. For the omitted first epsilon N positions the positive normalized log contribution is at most (1/N)sum_(j<=epsilon N) log((M0 N+j)/j)=O(epsilon log(e/epsilon)) for a fixed M0 bounding all m_i/N; it vanishes as epsilon decreases to zero. The entropy contribution over this omitted interval is O(epsilon) for finitely many types. For the lower, approximate the desired profile on the positive support by mixing with its constant terminal composition and taking piecewise-constant averages, as in the pinned proof. The reference stays bounded below by a positive multiple of s; near zero the positive logs have the integrable upper bound, so the same approximation convergence holds. Realize exact rounded counts using chunks of length N^(2/3). The first O(N^(2/3)) positions cost at most O(N^(2/3) log N) in normalized log from below; elsewhere Riemann sums converge on [epsilon,1] and the omitted interval has vanishing normalized lower cost. If some limiting types have zero mass but positive o(N) discrete counts, prefix them grouped by type in the reversed rank order. Their factors are at least the factorials of those rare counts, and the remaining references can only increase. The normalization loses a multinomial with log o(N). This proves the matching liminf including boundary compositions. Thus the rank product divided by N! has rate J_mu^*(theta). Finally the binomial factors of (6) have logarithmic rates Phi(beta_i,mu_i+u_i) by Stirling, uniformly including zero limit coordinates. This proves (11).

When p_i are fixed and m_i=0 the Phi terms vanish. Maximizing over the polynomially many type counts gives normalized root exp(max J_0^*)=1/R(x=1) for the corresponding union of paths by the earlier typed-forest dual. For disconnected type groups, the group-time change/log-sum inequality of the infinite-path proof gives J^*(theta)<=sum group_mass times their J^*, with equality achievable by synchronized profiles; hence the maximum is the largest component maximum. If there are no allowed types, there are no positive-length neutral epochs. For a single path of q>=1 types the root is >=1 and <=3 by log-sum. For fixed q equality at 3 is impossible: an attained J=log3 would require sum_t (M y)_t=3s and log-sum equality a.e.; the first forces both endpoint cumulative masses zero (for q=1 the row sum is only 1), and the second forces positive frequency at a neighbor of any occupied type, eventually reaching an endpoint. More explicitly if theta at either endpoint were positive, continuity would give strict sum reference loss on a positive-measure interval; if theta has a missing type adjacent to the positive support, on a sufficiently late interval its reference is positive while its frequency is zero, giving strict log-sum loss. For q>=2 the constant uniform profile has J=((q-2)log3+2log2)/q, tending to log3. This proves the asserted neutral-pressure behavior. The full fixed-B growth can exceed a single neutral-epoch pressure because earlier epochs and exceptional merges may supply macroscopic private reservoirs; the Phi terms in (11) show precisely why a fixed-start calculation is insufficient.

## 6. Reproduction and frontier

[Python diagnostic](../sims/deficit-neutral114.py) independently enumerates every literal regular triple word for n=1..4 and checks the exact minimum-container shielding criterion. It checks 371,301 literal words, 5,145 saturated diagrams (excluding the empty n=0 diagram), 20,409 deletion prefixes, (1)-(2), the leaf/birth equivalence and the exceptional-step budget. A separate exact recursion over private states checks (6) for 1,732 small rank-word/initial-count/terminal-degree triples and (7) for 1,296 exact coupled overlap-drop inputs. These are diagnostics, not premises of the general proofs. [Lean discrete core](../sims/DeficitNeutral114.lean) checks eight declarations with `lean --error=hasSorry` under Lean 4.36.0-rc2: the three resource cases, total leaf charge, exceptional bound, exact up raising, rising factorial difference and sum/drop identity before factorial division. Standard axioms only (one axiom-free declaration); no end-to-end formalization of the geometric or analytic arguments.

The new structural charge establishes the sharp free-endpoint cap scale, and (6)-(7) turn long fixed-defect histories into exact binomial-basis neutral epochs. The next frontier is to combine the positive overlap-degree transfer with the O(B) exceptional steps and derive a full fixed-B factorial-normalized growth variational principle, ideally then control B growing with k. The absolute unrestricted log-square constant and its existence remain open. No original count change.
