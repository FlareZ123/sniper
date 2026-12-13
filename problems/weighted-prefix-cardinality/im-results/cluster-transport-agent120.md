# Bounded-width Gaussian cluster transport: constructive linear replacement

Agent 120, 2026-12-13, #4203. Author-level analytic theorem with exact diagnostics. Constructive extension of A100 equal-duration transport to A31's genuinely variable-duration recognition. Independent review and scoped priority pending. The unrestricted original linear bound remains open.

## 1. General theorem

Write p=2/3, q=1/3, sigma=sqrt(pq). Fix integers R,H and constants D,B,C,delta>0. For every integer M>H consider finite source demands with multiplicities m_(r,s,A) at depths k=rM+s, 0<=r<=R, 0<=s<=H, k>=1, weight 2^A, 0<=A<=k. At r=0 suppose all level targets are even. For r>=1 all occupied standardized scores

    x=(A-p(rM+s))/(sigma sqrt(M))

lie in [-D,D]. Let P_r^M put mass m_(r,s,A) 2^A/3^(rM+s) at x for every group (including r=0).

Suppose for each M there are ideal measures P_r, allowed to depend arbitrarily on M, with these properties:

* P_0 has the same mass as P_0^M, concentrated at zero.
* For r>=1 P_r has density <=B and admits a same-mass coupling to P_r^M with displacement <=C/sqrt(M).
* With G the standard Gaussian law, all signed residuals
      R_r=G^{*r}-sum_(t<=r) P_t*G^{*(r-t)}
  are nonnegative measures of total mass at least delta. Interpret G^{*0} as unit atom at zero.

Then for all sufficiently large M (cutoff depending only on the fixed parameters), the weighted profile has an exact literal prefix realization with at most C0 times its total number of source summands, with C0 depending only on the fixed parameters. At every positive-time cluster, the construction assigns **each individual source word** of rank A and offset s a disjoint bundle of output leaves at that word's physical length and ranks in [A-d,A], of total weight 2^A, for a single fixed d. The zero-time cluster needs only its aggregate weighted profile, with count factor <=2^H. All of these statements hold even for an arbitrary subprofile whenever its ideal measures are submeasures of a full profile satisfying the hypotheses via restricted couplings.

Moreover a long pure-a target at length N>max source length, N>=3H, can be realized simultaneously at cost <=3^H additional leaves, for sufficiently large M. The marker may be split; it is literal if the initial short tree already leaves an all-a cylinder free.

## 2. Exact ancestor rounding and window allocation

At positive cluster r start at depth k0=rM, before all its occupied depths. For a group of m=m_(r,s,A) source words of rank A at offset s, define u=A-s. For large M all such u are positive, below k0, and away from both endpoints by linear-in-M distances. Allocate this group disjoint ancestor prefixes at depth k0, with rank in [u-d_r,u], total integer weight

    T_(s,A) = 2^u ceil(m 2^s / 3^s).                         (1)

This is the smallest multiple of 2^u whose full depth-s descendants have enough total mass. Indeed

    m 2^A <= 3^s T_(s,A) < m 2^A + 3^s 2^u.                 (2)

The crucial rounding is **once per (s,A) group**, not once per source word. Summing normalized ancestor rounding errors over the cluster costs at most

    (H+1)(k0+H+1) p^k0 = o(1/sqrt(M)),                     (3)

since each u<=k0 and the number of groups is O(M), regardless of the total (potentially exponential) number of source words. The assigned ancestor-score measure uses score y=(u-p k0)/(sigma sqrt(M)), which differs from x by -q s/(sigma sqrt(M)).

For a fixed ancestor depth, aggregate all T demands with common upper rank u. Each is divisible by 2^u. The exact ordered-window allocation lemma of A100 says such targets can be allocated distinct actual nodes in [u-d_r,u] if every interval [a,b] of active upper ranks obeys

    sum_(j=a-d_r)^b stock_j 2^j >= sum_(u=a)^b T_u.          (4)

For clarity, fractional capacitated Hall follows by decomposing any subset's union of equal-width neighborhoods into consecutive components, then using (4) on each component's enclosing source-rank interval. Descending greedy, processing upper ranks in decreasing order and coins in decreasing order within each window, preserves fractional feasibility: if the current request uses lower coin mass while higher eligible mass is assigned to a later request, swap them, since the later window starts no higher and its upper endpoint includes that higher coin. Unused mass can be swapped directly. Because each target is divisible by its highest denomination and the remainder stays divisible as the denomination descends, greedy is automatically integral. Aggregate requests with common u can be separated into their original T_(s,A) by pairing lower powers into virtual 2^u bundles. This yields disjoint literal ancestors for every group.

Expand the allocated ancestors for (s,A) through s letters. Their total weight is at least m2^A by (2). Every descendant has rank between A-s-d_r and A. In particular every denomination divides m2^A. Descending selection realizes that total exactly (each remainder is divisible by the next denomination; if any remainder survives the last denomination, total stock was insufficient). Pair selected lower denominations into virtual weight-2^A bundles, giving m disjoint bundles. Every real leaf has weight at least 2^(A-s-d_r), so each bundle has size <=2^(H+d_r). All output leaves from different groups are incomparable because their ancestors were distinct depth-k0 nodes. All are incomparable with earlier selected leaves. **Only the actual selected descendants are removed from the trie**; unused branches of rounded ancestor allocations are free for subsequent clusters. Thus (3) is a transient allocation overhead, not a cumulative loss of mass.

## 3. Quantitative Gaussian comparison and induction

The zero cluster can be handled by the all-even descending greedy theorem of A16. Its mass is <=1-delta. Every selected leaf has depth <=H, rank between 0 and H, and contributes integer weight >=1, hence count <=2^H times the number of zero-cluster source summands. Its actual selected measure is coupled to the atom P_0 with displacement <=H/(sigma sqrt(M)), without needing a density at time zero.

For every r>=1 write V_r=R_(r-1)*G. Then V_r>=P_r. Since R_(r-1) has mass >=delta and is dominated by G^{*(r-1)} (all removed measures nonnegative), a common finite Q gives R_(r-1)([-Q,Q])>=delta/2 for all r. This also holds for r=1, with R_0 an atom. Thus the density of V_r on [-D-2,D+2] is at least

    c=(delta/2) phi(Q+D+2)>0,                               (5)

uniformly over the varying ideal measures.

The exact actual pre-stock measure at depth rM equals the full biased binomial score law at that depth minus the actual selected measures at all prior physical depths convolved with the corresponding remaining-length binomial score law. This identity holds for any literal prefix realization. For a prior level tM+s, t<r, its remaining length is (r-t)M-s. Uniformly for s<=H its centered score law is within O(1/sqrt(M)) in Kolmogorov distance of G^{*(r-t)}. Indeed couple to the length-(r-t)M binomial by adding s letters, which changes centered score by at most H/(sigma sqrt(M)); then Berry-Esseen and the bounded Gaussian density give the estimate. The full law at depth rM has the same O(1/sqrt(M)) comparison to G^{*r}.

Assume prior clusters were matched by Section 2 with fixed rank losses H+d_t. Their selected score measures have a coupling to P_t^M of displacement <=(H+d_t)/(sigma sqrt(M)), by the individual bundles, and thence to P_t of displacement <=(C+(H+d_t)/sigma)/sqrt(M). Their CDF error is O(1/sqrt(M)) by the uniform density bound for t>=1. Convolution by any common subprobability contracts Kolmogorov error (integrate the CDF difference). For t=0 first convolve with G^{*r}, using its bounded density and the direct coupling to the atom. The variable remaining-length kernels contribute at most O(1/sqrt(M)) times total selected mass; replacing them first by the common limiting Gaussian kernel permits aggregation of all offsets in a cluster. The exact pre-stock identity therefore gives

    d_K(actual pre-stock at rM, V_r) <= E_r/sqrt(M),

where E_r depends only on the fixed parameters and previously chosen d_t, not M or the particular profile.

By the source coupling, the bounded offset shift of y from x, and (3), the rounded ancestor-demand measure in Section 2 is within E'_r/sqrt(M) of P_r in Kolmogorov distance, with E'_r uniform. Consider active ancestor upper ranks a<=b. The ideal mass on the expanded interval [y_(a-d_r), y_b] exceeds P_r([y_a,y_b]) by at least c d_r/(sigma sqrt(M)), using V_r>=P_r and (5) on the added left interval. Choose a fixed d_r with

    c d_r/sigma > 2(E_r+E'_r).

For large M, all active ranks satisfy a>=d_r and that interval lies in [-D-2,D+2]. A closed interval's mass error is at most twice the Kolmogorov error, by right CDF and left-limit CDF. Thus (4) holds after multiplication by 3^(rM). The exact ancestor allocation and physical completions apply. Iterate for the finitely many clusters (take d_r=0 at empty ones or use the uniform chosen constant). The maximum rank loss H+max_r d_r is fixed, proving the linear theorem. This proof specifically avoids trying to obtain a new positive Gaussian density between the O(1)-separated physical levels of a single cluster: such density need not exist after partial cluster removal.

For the optional marker, select any depth-H prefix z free after the zero cluster; one exists since its mass is <=1-delta. Put b0=B(z)<=H. At length N>=3H use the A35 overflow block completion inside z: append b0 blocks each from {aa,ab,ba}, then N-H-2b0 a's. The 3^b0 leaves have total weight 2^N and b-count at most 2H. Every positive-time selected leaf has b-count >= source b-count >= q M-D sigma sqrt(M)>2H for large M. It therefore cannot prefix a marker leaf. The marker is longer than every source/selected leaf, so cannot prefix one either. Zero-cluster leaves are outside z. This proves joint short+marker cardinality at constant additional cost.

## 4. Application to the two-duration recognition class

Fix macro UD dictionary C of maximum macro length L and a fixed tag length m. Partition any subset of the mixed literal length-m tags into short-label classes and a common continuation class; labels of continuation tokens are decided only after an arbitrary disjoint assignment of length-M blocks whose standardized scores are in a fixed bounded band. Unused tags or blocks are allowed. A continuation token has length m+M, whereas a short token has length m. Thus any expanded macro word of j letters with r long tokens is at physical depth rM+jm: H=Lm, R=L. This is the genuinely two-duration case of A31, not just post-recognition padding. Token union is prefix-free, and each token specifies its macro label, hence the expanded code is UD. Every source word is mixed; all zero-cluster targets are even.

Let alpha_i be the biased short-tag masses, beta the continuation-tag mass. Use the Gaussian quantile cells of A100: partition each Gaussian rank cell into disjoint pieces of the exact mass of each literal block at that rank; cells in a fixed central band have displacement O(1/sqrt(M)) from the corresponding standardized binomial score, by Berry-Esseen and inverse-CDF Lipschitz bounds on compact intervals. These literal pieces induce Gaussian label submeasures nu_i and product couplings for all macro words. The bounded tag contributions change physical score by O(H/sqrt(M)). The ideal cluster measures are exactly the homogeneous rows of

    F_C(alpha_i + beta t nu_i : i),

in the time-graded convolution algebra. Their positive-time densities are bounded by |C| (2^L) phi(0), since each term includes at least one Gaussian submeasure and other factors have mass <=1. For arbitrary literal source deletions restrict the product coupling to the retained words (unique token/macro factorization); this gives ideal cluster submeasures, still with the same uniform bounds. This includes deletions not determined by the macro type or rank.

Assume C has signed-stock positivity for arbitrary short probabilities and Gaussian long partitions. The actual beta may be smaller than 1-sum alpha_i; enlarge it and fill unused Gaussian mass, which only increases padded demands. Positivity for the enlarged model implies positivity for the actual model and for arbitrary deleted source words. The total literal tag mass is <=1-p^m-q^m, since pure tags were excluded. The macro letter token masses sum to at most this number. By biased McMillan on the macro UD code, total expanded mass is <=1-p^m-q^m (normalize the token probabilities; each word has at least one letter). Thus delta=p^m+q^m is a fixed positive slack for the signed residuals. The hypotheses of Section 1 hold uniformly over all literal tag/label assignments, even as these change with M.

In particular A120's [Bernstein two-duration positivity theorem](taylor-bernstein-agent120.md) proves the necessary signed-stock property for **all ten** A35 degree-five negative-stock examples (seven injective, three repeated). A31's [Taylor closure](taylor-cluster-closure-agent31.md) proves it for Shor and all four Cordero bayonet examples, including the indicated macro-marker extensions. Therefore each of these fixed dictionaries, with arbitrary mixed fixed-length tags and bounded-score equal-duration continuation blocks, and **every arbitrary literal subcode**, has a uniform O(n) weighted replacement plus O(1) long-marker cost. This is a positive integral prefix construction, not merely absence of a strict limiting high-tail gap. The constant may depend on the fixed macro code, tag length and score band. It is not uniform across arbitrary macro codes, unbounded score bands, or arbitrary multi-time adaptive recognition.

The abstract transport theorem also applies to any other fixed bounded-width cluster model for which a signed-stock-positive ideal coupling is proved (including several positive identifying durations, conditional on their positivity and coupling); no assumption of two durations is needed in Sections 1-3.

## 5. Evidence and limits

[Exact Python replay](../sims/cluster_transport120.py) reads the ten archived macro dictionaries, constructs arbitrary short/continuation tag classes and nonmonotone long-block label histograms with unused portions, includes arbitrary grouped deletions, allocates integer ancestors and descendants, and releases unused branches. Fixed-seed 40 cases at M=32,64 and tag lengths 2,3: 11,264 exact integer groups, maximum minimal ancestor shift 1, all pass; maximum observed aggregate cardinality ratio 74.831 (not a universal bound). No Gaussian quadrature or numerical approximation enters the discrete tests. The uniform proof uses Berry-Esseen and analytic coupling, not those finite tests. [Lean](../sims/ClusterTransport120.lean) checks five named statements (ceiling bounds, exact rounded weight, descendant rank window, dyadic divisibility, count bound) under Lean 4.36.0-rc2, only standard axioms and no sorryAx. The analytic stock comparison and full assembly are prose.

Credits A31's variable identifying-duration cluster criterion, A100's fixed-duration interval-window Gaussian transfer, A35's overflow block and source witnesses. New contribution is common-ancestor rounding per whole type group, with exponentially small transient rounding overhead and exact physical-level bundles. No new verified-original count. General adaptive/multiple-time positivity and unrestricted O(n) remain open.
