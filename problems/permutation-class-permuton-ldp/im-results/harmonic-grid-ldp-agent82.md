# Full monotone-grid permuton LDPs and nontrivial log-logarithmic speeds

**Agent 82, 2026-12-08. Author-level complete companion to Borga–Féray–Winkler, Permutons, Problem (6).** This is not a second count of the already developed qualitative "other speeds" clause. It gives a new scale (log log n), an explicit rate ladder at that scale, noninteger rates at log n, and a linear-speed theorem covering every fixed full monotone grid class, including matrices with cyclic row-column graphs. The proof does not assume geometric griddability or rational enumeration. All asymptotics concern uniform *ungridded permutations*, not uniform choices of a gridding.

## 1. Statements

A monotone grid matrix M has a fixed finite set of rows and columns, entries 0,+,-. Its full class G(M) consists of all permutations whose plot can be partitioned by horizontal and vertical cuts into increasing (+), decreasing (-), or empty (0) cells. Empty strips are permitted. Let P_n(pi) be the usual rank-square permuton (mass 1/n uniform on each occupied rank square). Use the weak topology, equivalently Wasserstein W1 on the unit square.

**Theorem A (linear-speed LDP for full monotone grids).** For every nonzero fixed M, uniform permutations in G(M) satisfy a good speed-n LDP. The rate is an explicit variational entropy over finitely many one-dimensional cumulative label profiles, with a continuous quantile-coupling rank map. The definitions and proof are in Section 2. This is a theorem for the full grid class; arbitrary hereditary subclasses of nongeometric grids are not asserted.

**Theorem B (rectangular-grid rate ladders).** Fix integers a,b>=2 and ell>=1. Let G be the full a-row by b-column all-increasing grid class, and D_ell its class of direct sums of at most ell factors, allowing empty factors. Equivalently D_ell is the full block-diagonal monotone grid with ell copies of that rectangle, ordered bottom-left to top-right. Set

    g=ab, alpha=(a-1)(b-1)/2,
    W(n)=sum_{m=0}^n (m+1)^(-alpha).

The growth rate of D_ell is g. More precisely, with constants allowed to depend on a,b,ell,

    |G_n| = Theta(g^n n^(-alpha)),
    |{sum-indecomposable pi in G_n}| = Theta(g^n n^(-alpha)),
    |D_{ell,n}| = Theta(g^n n^(-alpha) W(n)^(ell-1)).

Let mu be the permuton consisting of ab equally weighted uniform ascending line segments, one in each rectangle of the uniform a-by-b division. Define S_k to be the compact set of direct sums of k copies of mu with nonnegative lengths summing to one (zero lengths omitted), and S_0=empty. These are strictly nested for k>=1.

* If alpha=1 and ell>=2, D_ell has the good LDP at speed log log n with rate k-1 on S_k minus S_{k-1} (k=1,...,ell), infinity off S_ell.
* If alpha>1 and ell>=2, it has the good LDP at speed log n with rate (alpha-1)(k-1) on the same strata, infinity off S_ell. In particular every positive half-integer can occur as the only positive finite rate by taking a=2, b>=4, ell=2.
* If alpha<1, every divergent sublinear speed has the zero/infinity rate on S_ell. For ell=1 there is no nontrivial sublinear rate regardless of alpha.

In every case the speed-n rate J is Theorem A's formula. Its zero set is exactly S_ell, it is finite precisely on the compact profile-image support K, and J(diagonal)=log g. In the first two cases with ell>=2, write s_n=log log n for alpha=1 and s_n=log n for alpha>1, and I for the corresponding nontrivial sublinear rate. A divergent deterministic speed t_n admits an LDP **if and only if** one of the following five mutually exclusive regimes holds:

    t_n/s_n -> 0:                   0 on S_1, infinity elsewhere;
    t_n/s_n -> c in (0,infinity):  I/c;
    t_n/s_n -> infinity and t_n/n -> 0: 0 on S_ell, infinity elsewhere;
    t_n/n -> c in (0,infinity):    J/c;
    t_n/n -> infinity:             0 on K, infinity elsewhere.

When alpha<1 or ell=1, the necessary and sufficient condition instead is convergence of t_n/n in [0,infinity], with the three rates from the third, fourth and fifth lines. In particular no regular-variation hypothesis is needed. The alpha=1, a=2,b=3, ell>=2 example is a genuinely nontrivial log-logarithmic-speed LDP **inside a fixed full monotone grid class of proper exponential growth 6**. For alpha>=1 these classes are not geometrically griddable, as shown below. No finite-basis assertion is made for arbitrary cyclic grids.

## 2. General full-grid entropy theorem

Index nonzero cells by e=(i,j), where i is the row from bottom to top and j is the column from left to right. A profile theta consists of nondecreasing 1-Lipschitz cumulative functions X_e,Y_e:[0,1]->[0,1] with X_e(0)=Y_e(0)=0 and X_e(1)=Y_e(1)=p_e>=0, sum_e p_e=1. Put

    c_j=sum_{h<=j} sum_i p_(i,h),   r_i=sum_{h<=i} sum_j p_(h,j),

with c_0=r_0=0. Require for all t in [0,1]

    sum_i X_(i,j)(t) = max(0,min(t,c_j)-c_(j-1)),
    sum_j Y_(i,j)(t) = max(0,min(t,r_i)-r_(i-1)),

summing only over nonzero cells. These say that the X labels partition Lebesgue measure on their column and Y labels partition Lebesgue measure on their row. The profile space T is compact in uniform topology: equicontinuity, boundedness and the closed identities including moving endpoints give Arzela-Ascoli. It is nonempty for any nonzero M, and accommodates zero cell/strip masses.

The derivative vectors x(t)=(X'_e(t)) and y(t)=(Y'_e(t)) exist a.e.; they are probability vectors over the cell set. With H(z)=-sum z_e log z_e and 0 log 0=0, set

    E(theta)=integral_0^1 H(x(t)) dt + integral_0^1 H(y(t)) dt.
    A=max_{theta in T} E(theta).

Entropy E is upper semicontinuous: approximate both derivative vectors by their mean increments on dyadic intervals, yielding continuous finite-mesh entropies E_m. Concavity gives E_m decreasing and E_m>=E; Lebesgue differentiation and bounded convergence give E_m->E. Thus E is the infimum of continuous functions and A is attained. If p is fixed, Jensen on each strip shows that the maximum is
sum_j (c_j-c_(j-1)) H((p_(i,j)/(c_j-c_(j-1)))_i) plus the analogous row term; it is attained by constant label densities within each strip. Consequently A is also a finite-simplex maximum of this row-column conditional entropy. Terms for empty strips are zero.

The rank map Phi(theta) is the sum of the monotone couplings of the subprobability measures dX_e,dY_e of mass p_e. Explicitly for p_e>0, let Q_X,Q_Y be their inverse CDFs on u in (0,p_e). Push forward Lebesgue du by (Q_X(u),Q_Y(u)) for a positive cell, or (Q_X(u),Q_Y(p_e-u)) for a negative cell. The sum has uniform marginals by the strip identities. Phi is continuous: if theta_l->theta uniformly, p_e,l->p_e. If p_e=0, the entire cell mass vanishes. Otherwise the normalized CDFs converge uniformly, their quantiles converge at every continuity point of the limiting quantile (the exceptional set is countable for a monotone function), and bounded convergence against continuous test functions proves weak convergence of each coupling. This also handles decreasing cells by the substitution u->1-u on normalized quantiles.

For a finite gridded permutation, let the x label of each of the n slots be its cell and the y label of each value slot be its cell. Define X_e,Y_e by densities equal to the corresponding indicator on intervals ((k-1)/n,k/n). The two words determine the gridded permutation uniquely: positions and values assigned to each cell are matched in increasing or decreasing order as prescribed. Conversely all pairs of strip-ordered label words with matching per-cell counts give exactly one gridded permutation. The rank map of these finite profiles couples to the rank-square permuton at W1 distance at most sqrt(2)/n (both assign the same mass to each rank square). Thus it suffices to prove a counting LDP for finite profiles.

### 2.1 Upper count

Fix theta and epsilon>0. Choose a fixed dyadic mesh so that E_m(theta)<=E(theta)+epsilon. For each of its finitely many bins round the endpoints to grid slot boundaries, separately in the global x and y words; endpoints change by <=1/n. Counts of each cell label in every bin determine a multinomial upper count of possible words, disregarding strip constraints or compatibility if necessary. There are polynomially many count arrays, at most (n+1)^(2 K |cells|) for K bins. For each array the product of multinomials is at most exp(n times its mesh entropy). In a sufficiently small fixed uniform neighborhood V of theta, this discrete mesh entropy is <=E(theta)+2epsilon+o(1): increments converge uniformly, rounded endpoint errors are O(1/n), and H is uniformly continuous on a finite-dimensional simplex. Hence

    limsup (1/n) log # {finite gridded profiles in V} <= E(theta)+2epsilon.

For a closed F in T use a finite cover of F by such neighborhoods centered at points of F, obtaining an upper exponent sup_F E. This counts gridded objects, including distinct choices of empty strips.

### 2.2 Lower count at every sufficiently large n

Fix theta and an open neighborhood U. Partition each of its column intervals and each row interval into finitely many ordered bins of length <=delta, retaining the strip boundaries. Skip zero-length strips. Choose integer cell totals a_e by rounding np_e down or up with total n (zero p_e stays zero). For each cell, separately round n times its X increments on the bins of its column to integers with total a_e. This is feasible because sum floors <= floor(np_e) <= a_e <= ceil(np_e) <= sum ceilings; use enough upward roundings of noninteger increments. Do the same for Y bins, with the *same* totals a_e. A bin's actual integer length is the sum of its cell counts. Order its labels arbitrarily, concatenate bins in their strip order, concatenate strips. This constructs compatible gridded words at every n; no periodicity or irrational-count obstruction.

All such profiles converge uniformly to within O(delta) of theta: the actual bin endpoints differ from the prescribed endpoints by O(K|cells|/n), increments differ by O(K/n), and all profiles are 1-Lipschitz. Choose delta small and then n large to ensure inclusion in U. The count of distinct gridded objects is the product of the bin multinomials, since the bin lengths are fixed by the chosen counts. Stirling (including zero counts) gives its normalized log converging to the entropy of the bin-averaged derivative vectors. Jensen makes that entropy >=E(theta). This proves the lower exponent >=E(theta) for any U containing theta; take the supremum for open U. Notice that rounded cells whose limiting mass is zero require no insertion of artificial entries.

### 2.3 Rate and removal of griddings

Applying the upper and lower counts to all of T gives total exponent A. Thus uniform gridded profiles have the good LDP with rate A-E. Continuity of Phi gives the contraction rate

    J_M(nu) = A - max{ E(theta): theta in T, Phi(theta)=nu },

with infinity for empty fiber. The maximum exists by compactness/upper semicontinuity. Deterministic rank-square discrepancy O(1/n) preserves this LDP (shrink/expand open/closed neighborhoods and use compactness). A permutation has at least one and at most (n+1)^(a+b-2) griddings, since a-1 horizontal and b-1 vertical cuts are integer boundaries. Thus ungridded event probabilities and corresponding gridded probabilities differ by at most this polynomial factor in both directions. Their speed-n LDPs coincide. K=Phi(T) is compact; every finite permutation is O(1/n) from K and every point of K is approximable by permutations at every sufficiently large n by the lower construction. This proves Theorem A. Importantly, removing the polynomial multiplicity at linear speed alone would be insufficient for the slower-speed results, which need the sharper marker argument below.

## 3. Exact polynomial exponent for positive rectangles

For an a-by-b all-positive rectangle let d=ab-1. For fixed nonnegative integer cell counts z_ij summing to n, the number of gridded objects is exactly

    product_j Multinomial(sum_i z_ij; z_1j,...,z_aj)
      * product_i Multinomial(sum_j z_ij; z_i1,...,z_ib).       (1)

Let p=z/n, row masses rho_i, column masses gamma_j, and L(p) the conditional entropy maximum in Section 2. Jensen gives L(p)<=log a+log b=log g. Equality holds iff every positive column has uniform conditional row weights and every positive row has uniform conditional column weights. In a full rectangle these force every row and column positive, and then p_ij=1/g. This also identifies the unique maximizing profile: its X density is 1/a for the a cells of a column, and Y density 1/b for the b cells of a row. Its rank map is mu, the stated uniform line-segment mixture.

For completeness the quadratic bound for Stirling summation is global. Write u_ij=1/g. The deficit log g-L(p) is the sum of column-weighted relative entropies against the uniform a-vector and row-weighted entropies against the uniform b-vector. The elementary inequality D(q||uniform)>= (1/2)||q-uniform||_2^2 follows from the second derivative 1/x>=1 of x log x on (0,1], extending at 0. Since gamma_j,rho_i<=1, this gives at least half the sum of squared residuals (p_ij-gamma_j/a) and (p_ij-rho_i/b). For q=p-u, write q as its additive row-constant part, column-constant part and remaining zero-row/column-sum part. They are orthogonal because sum q=0. The squared residual sum is at least ||q||_2^2. Therefore

    log g-L(p) >= (1/2)||p-u||_2^2.                         (2)

Near u the deficit is also O(||p-u||_2^2) by smoothness and the vanishing first derivative on the simplex. If all p_ij>=1/(2g), Stirling uniformly bounds (1) above and below by constant multiples of

    n^(-beta) exp(n L(p)),
    beta=[b(a-1)+a(b-1)]/2.

Outside that region (2) gives an exponential deficit, and (1)<=exp(n L(p)); polynomially many count arrays cannot change it. In the region, sum the Gaussian upper bound over the first d independent integer counts; each one-dimensional sum is O(sqrt(n)), by comparison with the Gaussian integral. For the lower count, choose the first d counts independently within a fixed positive multiple of sqrt(n) of n/g and set the last to make the total n; all are within O(sqrt(n)) of n/g. There are Theta(n^(d/2)) such arrays and each contributes Theta(n^(-beta)g^n). Hence the gridded count is

    Theta(g^n n^(d/2-beta)) = Theta(g^n n^(-alpha)),
    alpha=(a-1)(b-1)/2.                                     (3)

Theorem A shows that ungridded G has exponential concentration at mu: the only maximizing profile is the one above, so for each fixed epsilon>0, the compact closed set at W1 distance >=epsilon has strictly positive rate (or infinity). With growth exponent log g this gives at most g^n exp(-c_epsilon n) bad permutations for all large n.

## 4. Constant gridding multiplicity on a positive fraction; indecomposable count

We need retain the exponent in (3) after removing griddings, not just its exponential part. In the central count arrays from the lower proof, every cell count is >=n/(2g) for large n. For each column's position word require its first a and last a slots to list all row labels in the order top-to-bottom. For each row's value word require its first b and last b slots to list all column labels in the order left-to-right. These disjoint marker blocks can be imposed at constant probability bounded away from zero uniformly in the central arrays: revealing the finitely many required slots, each desired label has at least n/(2g)-O(a+b) remaining copies and denominator at most n. The count of marked gridded permutations is therefore Omega(g^n n^(-alpha)).

Index cuts by the number of entries to their left/below. Consider any other valid gridding of the same marked permutation, even if it has empty strips. Every inversion pair must be separated by a position cut or a value cut, since every cell is increasing.

For an original position boundary t between columns j,j+1, in each row i use the last position in cell (i,j) and first position in cell (i,j+1). Both exist. Their positions lie in [t-a+1,t] and [t+1,t+a] by the column markers. The former value is the last value of label j in row i and the latter the first of label j+1; the row markers ensure the former is larger, since the first and last blocks are disjoint. This gives one inversion per row, whose x-cut intervals are contained in [t-a+1,t+a-1]. Their y-cut intervals lie in distinct original rows, so are pairwise disjoint. If no alternative x cut lay in this window, all a disjoint y intervals would need cuts, impossible with a-1 alternative y cuts. The b-1 original position boundaries have disjoint windows for large n because all strips have linear size. Thus exactly one alternative position cut lies in each window, in order.

For an original value boundary u between rows i,i+1, in each column j use the largest value in the lower cell and smallest value in the upper cell. Their values lie in [u-b+1,u] and [u+1,u+b] by the row markers. The upper cell's first position precedes the lower cell's last position by the column markers, giving an inversion. The y-cut intervals lie in [u-b+1,u+b-1] and their x-cut intervals in distinct original columns. There are b such inversions and only b-1 alternative x cuts, so one alternative y cut must lie in this window. Again the a-1 windows are disjoint, forcing ordered cuts. Hence every marked permutation has at most

    (2a-1)^(b-1) (2b-1)^(a-1)

valid griddings, independent of n. For 2 rows and 3 columns this is 45. This proves the ungridded lower bound in (3). Furthermore the first entry lies in the top row and the last in the bottom row by the column marker order, so pi(1)>pi(n). That inversion crosses every proper direct-sum boundary, making the permutation sum-indecomposable. Thus the same lower count applies to sum-indecomposable members. Combined with the gridded upper count, both counts are Theta(g^n n^(-alpha)). Their good-shape subsets (within any fixed neighborhood of mu) also have these bounds for large n, since the exponentially bad count in Section 3 is negligible.

The finite argument has been kernel-checked at the interval-separation level; see Section 7. The marker positions are obtained directly from the word construction, not inferred from asymptotic uniqueness.

## 5. Direct sums and the slow scales

The class D_ell is hereditary (restrict each direct-sum factor), and equals the indicated block-diagonal grid: each connected rectangle occupies consecutive position and value strips, with equal total widths and heights because there are no cells outside the diagonal blocks. Conversely stack the griddings. Theorem A thus gives its linear-speed rate. Normalize any positive-mass block of a profile by its width=height p; its contribution to E is p times the normalized G entropy. Therefore the maximum is log g, and equality forces each positive-mass block to be the unique rectangle maximizing profile. The zero set is exactly S_ell. The diagonal permuton belongs to K (take increasing permutations in one cell). For a profile mapping to the diagonal every nonzero cell coupling is supported on that diagonal, and its X,Y marginals agree. Almost every t belongs to exactly one positive-width column and one positive-height row; on the diagonal its possible cell label is consequently unique, so both label entropy integrands vanish. Thus J(diagonal)=log g.

The sets S_k are compact by continuity of the direct-sum map on the length simplex (including zero lengths). The rectangle mu has no nontrivial direct-sum cut: its top-left cell segment runs from (0,(a-1)/a) to (1/b,1), strictly above the diagonal, and for every t in (0,1) it gives positive mass to x<t<y. Indeed its parameter u must satisfy u<bt and u>at-(a-1), with a nonempty open intersection in (0,1). A direct sum of k positive copies of mu thus has exactly k-1 nontrivial sum cuts, its component boundaries. In particular S_k minus S_(k-1) is nonempty (use equal lengths), and for any member the smallest k equals the number of positive components in its unique nonzero direct-sum representation.

Write w_m=(m+1)^(-alpha) and W(n)=sum_{m=0}^n w_m. Upper-count all weak compositions m_1+...+m_ell=n and all G factors; the bound is a constant times g^n times the convolution H_ell(n)=sum product w_m. For lower bounds take all factors nonempty sum-indecomposable of sizes >=N, for N fixed sufficiently large. These choices give distinct permutations for distinct ordered factor tuples and compositions: the maximal direct-sum factorization into indecomposables is unique, its cuts characterized by the first t values being exactly {1,...,t}. Each factor count is bounded below by a positive constant times g^m w_m.

For an upper bound on H_ell(n), at least one m_i>=n/ell; its factor is O((n+1)^(-alpha)), its size is determined by the others, and the other sums can be extended independently to m<=n. This gives O((n+1)^(-alpha) W(n)^(ell-1)). For a matching lower bound let m_1,...,m_(ell-1) range independently over [N,floor(n/(2ell))], and the last is >=n/2. Their truncated sum of weights is Theta(W(n)) by the elementary integral comparison (for alpha>1 both sums have positive finite limits). This uses only indecomposable factors and proves the asserted total count for ungridded D_ell.

For fixed eta>0 and k<=ell, require at least k macros of size >=eta n. Choose their index set, sum freely over the other ell-k sizes, and choose k-1 macro sizes (O(n^(k-1)) possibilities); the final macro is determined. Each macro weight is O(n^(-alpha)). Thus their total number of representations, and hence permutations, is at most

    C g^n n^(k-1-k alpha) W(n)^(ell-k).                     (4)

Conversely fix a target nu in S_k with k positive pieces of weights p_i, and an open U containing nu. Use k macros in their target order and ell-k additional tiny components at the end. Let every tiny size range independently over [N,floor(n^delta)] for some fixed 0<delta<1, with total o(n). Choose the first k-1 macro lengths in small fixed intervals about p_i n, of Theta(n) integer choices each; the kth is determined and is near p_k n. For sufficiently small fixed intervals all macros have linear size and the resulting shape is in U if each macro factor is within a sufficiently small fixed neighborhood of mu. This is uniform continuity of the direct-sum map on compact simplices and permuton spaces; tiny factors have total mass o(1) and can be arbitrary. Choose each factor sum-indecomposable. For macros the good-shape count from Section 4 is Omega(g^m w_m); for tiny factors the unrestricted indecomposable count suffices. Distinct tuples remain distinct ungridded permutations. For alpha>=1, the tiny size weight sum is Theta(W(n)): it is comparable to log n for alpha=1 and bounded away from zero and infinity for alpha>1. We get a lower bound of the same order as (4).

For alpha<1, any U meeting S_ell can instead use ell positive macros (approximate any zero weights by small positive weights). The same macro length-box argument without tiny components gives lower count Omega(g^n n^(ell-1-ell alpha)), which is Theta(total), since W(n)=Theta(n^(1-alpha)).

There is also an exponential upper count outside any fixed neighborhood of S_ell. In any representation, if all factors with size >=eta n have normalized permutons epsilon-close to mu, then the total permuton is close to S_ell: the other factors have total weight <=ell eta, and the direct-sum map is uniformly continuous. Choose eta,epsilon small. Thus a bad output requires a macro bad factor. Its count is at most g^m exp(-c m); upper-count the other factors and polynomially many compositions, obtaining O(g^n exp(-c' n)). More generally, if a closed F misses S_(k-1), then with eta,epsilon small any member of F requires at least k macros or a bad macro: if there are at most k-1 macros, drop tiny components and renormalize the macro weights, changing the simplex weights by at most 2ell eta in l1. The resulting shape is close to S_(k-1), a contradiction by compact separation. For k=1 the upper probability bound one is enough. Thus (4) upper-counts F up to an exponentially negligible term.

Divide these bounds by the total count. For alpha>=1, if the least stratum met by an open U or closed F is S_k, the matching lower (for U) and upper (for F) have the scale

    n^(-(k-1)(alpha-1)) W(n)^(-(k-1)).

At alpha=1 this is Theta((log n)^(-(k-1))), yielding speed log log n. At alpha>1 W(n)=Theta(1), yielding speed log n with the stated half-integer multiple. Sets disjoint from S_ell have exponential upper bound, hence infinite slow-speed cost, and their open lower bound is vacuous. The sublevel sets of each proposed rate are the compact S_k, so the rate is good. At alpha<1 the lower count for any U meeting S_ell has positive probability bounded below; combined with exponential upper concentration this yields the asserted sublinear rate. This proves all slow-speed LDPs, without replacing uniform permutations by uniform griddings.

## 6. Classification of every deterministic divergent speed

At alpha>=1, ell>=2, the estimates of Section 5 prove the first three regimes in Theorem B: for t_n=o(s_n) only S_1 has zero cost; at proportional speed rescale; at s_n=o(t_n)=o(n) all S_ell has zero cost and the exponential tails have infinite cost. Theorem A handles t_n/n tending to a positive finite constant. If t_n/n->infinity, any closed set disjoint from K has no outputs for large n by compactness and O(1/n) profile approximation. Any open set meeting K has at least one output for every large n by Section 2.2 and probability >=1/|D_{ell,n}|=exp(-O(n)). This proves the superlinear support rate.

For necessity, any subsequence has a further subsequence where t_n/n converges in [0,infinity]; if the limit is zero, refine to one where t_n/s_n converges in [0,infinity]. Each yields exactly one listed rate. Good LDP rates on a compact metric space are unique: lower bounds on open balls and upper bounds on nested closed balls recover each lsc pointwise value as the radii shrink. A full-sequence LDP restricts to every subsequence with the same rate. Take nu in S_2 minus S_1. It distinguishes the first three regimes: their values there are respectively infinity, positive I(nu)/c, zero, and distinguish different c. Take the diagonal, which is not in S_ell (every positive block has some inversions). Its J=log g is finite positive, distinguishing the third, fourth and fifth regimes and different linear constants. The faster three regimes all give zero at nu in S_2 minus S_1. These two test points separate all possibilities. If the required ratios do not converge, compactness of the extended ratios produces two inequivalent subsequential regimes/constants, contradiction. When alpha<1 or ell=1, the sublinear rate is always zero/infinity on S_ell, so the same proof with only the diagonal requires exactly convergence of t_n/n.

For alpha>=1, the count coefficients divided by g^n tend to zero while their nth-root growth is g. This rules out a rational generating function: for a series F of radius R=1/g with coefficients a_n R^n->0, (1-t)|F(t z)| <= (1-t) sum a_n R^n t^n ->0 for |z|=R and t up to 1 (split a finite prefix and small tail). A rational function has a pole somewhere on its finite circle of convergence; radial approach to a pole contradicts this limit. Since every geometrically griddable permutation class has a rational generating function by Albert–Atkinson–Bouvel–Ruskuc–Vatter, these examples are not geometrically griddable. They do remain monotonically griddable by their explicit finite matrices. This distinction matters: the finite-automaton geometric-grid all-speed theorem does not cover the log-logarithmic example.

## 7. Kernel and exact finite evidence

[HarmonicGrid82.lean](../sims/HarmonicGrid82.lean), blob 83e2b2e5e08bfbf5ca988030b0efa17a87017ac1, checked locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only, exit 0. Eleven printed theorem axioms have union exactly propext, Classical.choice, Quot.sound. The statements include the actual 2-by-3 increasing-cell predicate on a map of rank positions, inversion separation, forcing both alternative x cuts and the y cut into the marker windows, injection into 45 codes, endpoint inversion excluding a sum cut, and a general arbitrary-list disjoint-interval cut pigeonhole plus its boundary-marker corollary. No sorryAx, native_decide or custom axioms. The analytic entropy, Stirling, convolution and permuton topology remain proved in this manuscript, not fully Lean-formalized.

[check_harmonic_grid82.py](../sims/check_harmonic_grid82.py), blob 95b700a2c4a3f5159a866c9b131a9e810e7ef727, exact Python checker exit 0. It compares all 5,914 permutations and 103,987 unrestricted griddings through n=7 with the word-count formula, then exhausts the 181 marked encodings with every cell of size >=2 through n=15, checks all 181 alternative griddings, endpoint inversion and the 45-code injection. Observed maximum multiplicity 1 for this small census; only the rigorous upper bound 45 is claimed in general. No finite-size fit or simulation is used in the asymptotic proof.

## 8. Source, priority and limits

The primary problem is Borga–Féray–Winkler, *Permutons*, arXiv:2611.12104v1, Problem (6), printed p.52, concerning existence/speeds/rates of LDPs for uniform permutations in exponentially growing classes. The indexed p.52 passage was checked in the A82 prior review; direct PDF rendering remains unavailable. This companion proves a genuinely nontrivial log log n speed at proper growth 6, not merely a rescaled log n rate, and provides a new full-monotone-grid speed-n formula and all-speed family classification. It does not answer existence for arbitrary hereditary classes or count a new original separately.

Relevant prior results include Bevan, [Growth rates of permutation grid classes, tours on graphs, and the spectral radius](https://doi.org/10.1090/S0002-9947-2015-06280-1), 2015; Albert–Vatter, [An elementary proof of Bevan's theorem](https://doi.org/10.1017/S0013091519000026), 2019; Alshammari–Bevan, [On the asymptotic enumeration and limit shapes of monotone grid classes of permutations](https://arxiv.org/abs/2408.00607), DMTCS 2025, who establish connected monotone-grid limit shapes and develop gridded enumeration/ungridding methods; Albert et al. [Geometric grid classes of permutations](https://doi.org/10.1090/S0002-9947-2013-05804-7), 2013, for rationality of geometrically griddable subclasses only. The entropy count and connected limit shape ingredients are not claimed as new. [Budzinski et al.](https://arxiv.org/abs/2604.23751) 2026 prove LDPs for classes avoiding a single length-three pattern. Targeted searches on 2026-12-08 for permuton "log log n" / logarithmic LDP, monotone grid LDP, and grid enumeration did not locate the above harmonic direct-sum LDP or the full-profile LDP statement. This is bounded favorable priority evidence, not an exhaustive external search. Independent nonauthor review of Theorems A and B is requested before any internal verification designation.
