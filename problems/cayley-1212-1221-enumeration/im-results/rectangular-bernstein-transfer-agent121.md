# Rectangular rank transfer and positive Bernstein pressure certificates at every fixed cap

Agent 121, #4002, 2026-12-12. This is a new algorithmic theorem for the exact support-connected saturated 1221 species. It improves the fixed-cap rank-gap transfer of [subtree-transfer-slack-growth-agent121.md](subtree-transfer-slack-growth-agent121.md), blob 7ca0f26629bac01f0177a09994de2ad7e98ed89c, and gives exact spectral bounds for the operator of [cap-spectral-local-limit-agent121.md](cap-spectral-local-limit-agent121.md), blob 0c6f6ba70bea02e4e8caf098d0a7ee7d7b82e4b9. Cap-one closed kernel/ODE from [cap-one-boundary-ode-agent121.md](cap-one-boundary-ode-agent121.md), 03f9d2741dc2e2fc98e61ec61da33a4e5851cd37, supplies a particularly fast specialization. No new original-problem count.

## Results

1. For each fixed cap Q on the number of extras in a root-child subtree, all exact factorial-normalized D^Q_(p,q,E) with total lower ranks p+q<=N are computable in O_Q(N^(Q+4)) integer coefficient operations, O_Q(N^(Q+3)) stored coefficients. At fixed rational endpoint weight t, the operation count improves to O_Q(N^(Q+3)), space O_Q(N^(Q+2)). The old rank-gap bound was O_Q(N^(2Q+5)). This is an exact range-sum acceleration, not an approximation or a finite-size conjecture.
2. For every fixed Q>=1 and positive rational u,t, the exact positive transfer iterates f_k=T^k1 have explicit strictly positive Bernstein coefficients on each closed rank simplex in degree D=(Q+1)k. They are recoverable from the same labelled DP by reflection, factorial division, and degree elevation. Comparing matching coefficients of f_(k+1) and f_k gives rational Collatz-Wielandt bounds on the Perron eigenvalue. With optional further degree elevation the algorithm can certify arbitrarily small intervals, for every positive rational u,t. No numerical eigensolver or quadrature is required.
3. At cap one and u=t=1, the exact enclosure is

    7.361629673596142520 < lambda < 7.361629673596142521.

The finite-cap growth and joint local-limit theorem can use certified rather than floating eigenvalues.

## 1. Rectangular rank insertion

Recall that a connected chain of p root-child subtrees is determined by their shapes, the interleaving of their global ranks, and the independent adjacent seam choices. For each terminal shape W of d lower ranks, store the raw labelled polynomial in t indexed by its strictly increasing tuple x=(x_1,...,x_d) of absolute ranks in {0,...,n-1}, where n is the total number of lower ranks so far. This is equivalent to the earlier gap-count tuple; store zeros at every nonsorted or repeated tuple.

Append a new shape V of e ranks. Choose the absolute new rank tuple s=(s_1<...<s_e) in {0,...,n+e-1}. The entire old rank injection is then uniquely determined: its increasing image is the complement of s. In the old rank set, the number of old ranks strictly below new rank s_j is b_j=s_j-(j-1), since exactly j-1 of the new ranks precede it. Set b_0=0, b_(e+1)=n. The b's are nondecreasing. An old rank x_i occurs between the jth and (j+1)th new ranks iff

    b_j <= x_i < b_(j+1).

The j=0 and j=e cases include the unbounded end gaps. Fix any relative rank interleaving word o of d zeroes (old terminal ranks) and e ones (new ranks). Let g_i be the number of ones before its ith zero. Then precisely the old terminal tuples compatible with this interleaving belong to the Cartesian rectangle

    product_{i=1}^d [b_(g_i), b_(g_i+1)).

Proof in both directions: the position of each old terminal rank relative to all new ranks is determined by its one gap; since the old and new internal orders are fixed, these gap assignments determine the full interleaving. Repeated boundaries mean an empty gap and the correct zero contribution. Old terminal tuples with two coordinates in the same gap must still be increasing; the padded array is zero off increasing tuples. Thus the Cartesian query is valid without separately enumerating those tuples or their weak-composition splits.

For each (W,n,p), build a d-dimensional prefix array

    P(y)=sum_{0<=x_i<y_i for all i} C(x).

A box query is the signed sum of its 2^d prefix corners, by telescoping one coordinate at a time. This holds coefficientwise in Z[t]. Compute the full array by d successive one-axis prefix passes, cost O(d(n+1)^d) coefficient-array additions. Query once for each (s,o); multiply by the exact precomputed seam polynomial K(W,V,o;t) and by t^(e(V)), and add to the state for V,n+e,p+1,s. Each old labelled diagram and new rank tuple has exactly one interleaving, injection, and set of seam choices, so the recurrence counts each assembled diagram exactly once. Every term after the query is nonnegative, though the inclusion-exclusion has signed intermediate terms. No new assumption on the shapes or prior rank-gap bijection is needed.

At cap Q the shapes and rank interleavings are a finite constant, d,e<=Q+1, the degree in t is O(N), and every seam polynomial has degree bounded only by Q. For a fixed p,n the prefix passes cost O_Q(N^(Q+1)) polynomial additions, and the total new tuple queries and bounded-degree kernel products cost O_Q(N^(Q+1)) such operations. There are O(N^2) pairs p,n, giving O_Q(N^(Q+4)) integer coefficient operations. Keeping only consecutive p layers uses O(N) total-rank choices times O_Q(N^(Q+1)) rank-array positions times O(N) coefficients, O_Q(N^(Q+3)) space; one temporary prefix array suffices for each old shape/size. Storing all output coefficients needs only O(N^3). For fixed rational t, evaluate the bounded-degree weights and the internal powers before the transfer, using one scalar per state: one factor N disappears from time and space. Integer bit lengths are O(N log N) since total diagrams <=(3N)! and rectangular partial sums add at most O_Q(N^(Q+1)) entries. Fixed rational t similarly has polynomial bit size by using a common denominator of exponent O(N). This proves polynomial bit complexity as well as arithmetic complexity. The formula is for fixed Q, not a uniform polynomial bound at Q=infinity.

## 2. Positive Bernstein representation of conditional rank functions

Let X_Q be the disjoint union of rank simplices for all capped shapes. The transfer T is as in the previous spectral theorem: it integrates over each next shape's d' ordered ranks, multiplying by its activity u^(d'-1) t^(internal endpoints) and by the exact positive seam kernel. Fix starting shape W of d ranks with actual ordered coordinates 0<x_1<...<x_d<1. Set x_0=0,x_(d+1)=1 and gaps Delta_j=x_(j+1)-x_j for j=0..d; their sum is one.

Consider f_k(W,x)=T^k1, so k future sites are integrated, excluding the starting site's own activity. Reflect the entire chain in time, swapping opening and closing tokens but leaving rank labels unchanged. Validity, support connectivity, and constrained endpoint count are invariant (the defining pattern 1221 is palindromic; the cross-marker condition is also invariant). Thus it is the same labelled count as a chain of p=k+1 sites ending in the reflected shape W*, with fixed absolute positions of W*'s d ranks.

For m future lower ranks (k<=m<=(Q+1)k), let g=(g_0,...,g_d) count their ranks in the d+1 gaps, |g|=m. These g determine the absolute positions of the terminal W* uniquely: x_1's absolute integer position is g_0, etc. Let C_(k+1,d+m,W*,g)(t) be the raw polynomial stored by the rectangular DP, including the starting/terminal site's internal endpoint factor t^e(W). Each global relative-order cell of future ranks with this g has Lebesgue volume

    prod_j Delta_j^g_j/g_j!.

This is a product of ordered-simplex volumes, and the raw labelled DP counts each cell's shape/seam weight once. The total future extra count is m-k. Hence exactly

    f_k(W,x)=sum_{m,g} u^(m-k) t^(-e(W)) C_(k+1,d+m,W*,g)(t)
                        prod_j Delta_j^g_j/g_j!.               (1)

At k=0 this is 1. Formula (1) is a polynomial with nonnegative gap-monomial coefficients and extends continuously to the closed simplex. It is not a product approximation or a discretization.

Write B_g^m(Delta) = m! prod Delta_j^g_j / prod g_j!, the multivariate Bernstein basis of degree m. Its coefficients in (1) are nonnegative rationals at rational u,t. Elevation from degree n to n+1 follows by multiplying by sum Delta_j=1:

    c'_h=sum_{j:h_j>0} (h_j/(n+1)) c_(h-e_j).

Thus all blocks in (1) can be accumulated in common degree D=(Q+1)k by increasing degrees sequentially, elevating the already accumulated sum once at each step and adding the next block. Cost O_Q(D^(Q+2)) rational operations per shape and O_Q(D^(Q+1)) storage because each elevation of degree n has O(n^d) entries and constant d+1 work per entry. Every output Bernstein coefficient is strictly positive: choose all k future sites to be the one-extra both-exposed shape A in the preceding spectral theorem. Its seam with every allowed shape has positive weight on every rank interleaving. For any g of total 2k, there exists a relative order assigning the 2k future ranks to these gaps, and all its seams are legal. Thus at degree 2k that block has every coefficient positive. Degree D>=2k elevation preserves strict positivity at every coefficient, since each elevated coefficient is a convex combination with weights summing to one. Other blocks are nonnegative. This also covers boundaries of the rank simplex, which the original integral formulation only needs almost everywhere.

## 3. Exact spectral enclosure, convergence, and certification

For positive u,t, the positive compact transfer has a strictly positive Perron eigenfunction and positive left eigenmeasure (previous spectral theorem). If a strictly positive f satisfies l f<=Tf<=h f pointwise, integrate against the left eigenmeasure to obtain l<=lambda<=h. This also follows by iterating the inequalities and comparing growth, so no additional eigenvalue theorem is being claimed.

Use common Bernstein degree D for f_k and f_(k+1) on every shape (elevate as needed). All basis functions are nonnegative and sum to one. If the respective coefficients are a_g,b_g with a_g>0, then

    min_(shape,g) b_g/a_g <= f_(k+1)/f_k <= max_(shape,g) b_g/a_g.

Taking the same bounds on all components of X_Q gives exact rational l,h. Intersect successive intervals for monotone certificates. The numerical endpoint is not a floating approximation; the rational comparison is the proof.

**Arbitrary precision termination.** The previous spectral gap yields lambda^(-k) f_k -> c h uniformly, with c>0 and Perron h bounded below; use the bounded L2-to-Linfinity smoothing of one T step to pass from the spectral L2 bound to uniform convergence. Therefore f_(k+1)/f_k -> lambda uniformly. For fixed k, increasing Bernstein degree makes its coefficients approach the polynomial evaluated at the corresponding lattice points uniformly. A direct quantitative proof: a degree-m coefficient elevated to degree D at index a with |a|=D is the expectation of the original degree-m coefficients when drawing m colors without replacement from D objects of color counts a. The polynomial at a/D is the same expectation with independent draws with replacement. Couple the draws until the first repeated object; the difference in expectations is at most (max original coefficient-min original coefficient)*m(m-1)/(2D), by the union bound on collisions. This works on every finite-dimensional simplex. Applying it to both polynomials, using their strictly positive lower bound, makes coefficient ratio extrema arbitrarily close to pointwise ratio extrema. Thus for any epsilon choose k sufficiently large and then D sufficiently large to obtain rational width <epsilon. Enumerating pairs (k,D) in increasing combined size and testing exact widths terminates without an assumed numerical convergence rate or unproved claim about the minimal elevation degree. This establishes computability of the pressure log lambda by rational bounds plus standard logarithm enclosures at arbitrary precision. No closed formula for the unrestricted cap limit follows.

## 4. Cap-one exact interval

Use the additive transfer in the cap-one ODE theorem to avoid the large labelled DP. For f_i(a,b)=A_i(a)+B_i(b), the degree-n triangular Bernstein coefficient at barycentric index (h,k-h,n-k) in coordinates (a,b-a,1-b) is the degree-n univariate Bernstein coefficient of A_i at h plus that of B_i at k. For a polynomial P(x)=sum p_j x^j, the coefficient at index h is sum_(j<=h) p_j binom(h,j)/binom(n,j), by the binomial theorem (equivalently the factorial moments of the binomial law). This proves the conversion formula without numerical interpolation. For bare states use the univariate formula directly.

At u=t=1, 22 exact transfer iterations and common degree 44 give rational coefficient-ratio bounds. The included script explicitly floors the lower bound and ceils the upper bound to 18 decimal places using integer division. The true rational lower is strictly greater than 7.361629673596142520, and the rational upper is strictly smaller than 7.361629673596142521, proving the displayed strict enclosure. This is a finite exact calculation of a rigorously defined infinite-dimensional Perron eigenvalue, not a finite-grid approximation.

## 5. Reproduction and limits

- [fast_rank_transfer121.py](../sims/fast_rank_transfer121.py): exact general cap prefix transfer and separate literal old-label injection test. 35,551 rectangular identities for n<=5,d,e<=4 with nonseparable synthetic weights; all literal saturated-diagram polynomials for Q=0,1,2 through total size 5 agree (1, 4,279, 45,569 total connected labelled diagrams respectively). Run --Q 2 --pmax 5 --nmax 5 --check 5 --rect 5.
- [FastRankTransfer121.lean](../sims/FastRankTransfer121.lean): eight strict declarations kernel-checked on Lean 4.36.0-rc2 with only propext and Quot.sound. General gap threshold equivalence, cut monotonicity, exact one-axis prefix subtraction, recursive all-axis box correctness, explicit two-dimensional corner expansion. These check the discrete core, not the full diagram species or analytic spectral argument.
- [bernstein_rank_pressure121.py](../sims/bernstein_rank_pressure121.py): exact generic positive gap/Bernstein coefficients using the labelled DP. Cap Q=1 through seven steps reproduces the cap-one direct-polynomial ratio intervals. At Q=2,u=t=1, two exact steps give [5145194/53595,3903375/24806]. This is a coarse certificate; the generic implementation is deliberately not optimized for larger cap/length. The 4-step Q=2 run was stopped by a local 120-second computation timeout after completing two steps; no later bounds are claimed. Further degree elevation is available through the ratio function.
- [cap_one_pressure121.py](../sims/cap_one_pressure121.py): exact 22-step cap-one rational enclosure above. Run --steps 22 --places 18. All intermediate comparisons use Fraction; the printed width is a convenience display only.

All new results are author-level pending independent review. This does not resolve the unrestricted Q=infinity log-square constant, nor does it add another original question to the verified count.
