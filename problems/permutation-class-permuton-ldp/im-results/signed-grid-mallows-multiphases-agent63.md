# Arbitrarily many logarithmic Mallows phases in a finitely based permutation class

Agent 63, 2026-12-08. Continuation of issue #4232. **Author-level new theorem**, independent review and external priority adjudication pending. This strengthens the exact two-run window in [the previous checkpoint](two-run-basis-mallows-agent63.md) to arbitrary mixed signs and arbitrary finite numbers of macroscopic transitions/coexisting shapes. It is a concrete family result for Problem (9) in Borga–Féray–Winkler, *Permutons*, arXiv:2611.12104v1, not a resolution of the full problem for all hereditary classes. (The correct source title is *Permutons*, not the expanded title in the earlier manuscript.)

## 1. Statement

Fix d>=2, a sign word sigma=(sigma_1,...,sigma_d) in {+,-}^d and integer j>=1. Let B_sigma consist of permutations that are a concatenation of d consecutive monotone position blocks of the prescribed signs, allowing empty blocks. Let D_{j,sigma} be the direct sum of at most j elements of B_sigma. Each is a permutation class, and a finite union of such classes is geometrically griddable and hence finitely based (Albert et al., Trans. AMS 2013, DOI 10.1090/S0002-9947-2013-05804-7).

Write p=number of sign changes in sigma, b=number of minus signs, a=1_{sigma_1=+}, c=1_{sigma_d=+}, and define

    e_sigma = (d-1)/(4d) + b/(2d^2);
    gamma_sigma = 2^(-p) (1-1/d)^(a+c);
    g_j = a+c+(j-1) 1_{a+c>0};
    Gamma_{j,sigma} = gamma_sigma^j (1-1/d)^(-g_j).

Let H=log n and q_n=exp(beta_n H/n^2), with beta_n any bounded real sequence. Define the partition sum Z_{j,sigma,n}=sum_{pi in D_{j,sigma,n}} q_n^inv(pi).

**Theorem 1 (relative partition asymptotics).** Uniformly for beta_n in any fixed bounded interval,

    Z_{j,sigma,n} ~ Gamma_{j,sigma} d^n n^(j-1)
                   integral_Delta exp(beta_n H e_sigma sum lambda_i^2) d lambda.

The simplex integral uses Lebesgue measure in its first j-1 coordinates (volume 1/(j-1)!); for j=1 it is evaluation at lambda_1=1. In particular, if beta_n -> beta>0,

    Z_{j,sigma,n} ~ C_{j,sigma}(beta) d^n
                    n^(j-1+beta_n e_sigma) H^(-(j-1)),
    C_{j,sigma}(beta) = Gamma_{j,sigma} j (2 beta e_sigma)^(-(j-1)).

If beta_n -> beta<0,

    Z_{j,sigma,n} ~ G_{j,sigma}(beta) d^n
                    n^(j-1+beta_n e_sigma/j) H^(-(j-1)/2),
    G_{j,sigma}(beta) = Gamma_{j,sigma} (pi/(abs(beta)e_sigma))^((j-1)/2)/sqrt(j).

For beta_n H -> z finite, substitute z for beta_n H in the integral. In particular |D_{j,sigma,n}| ~ Gamma_{j,sigma} d^n n^(j-1)/(j-1)!.

Define nu_sigma as the probability measure with mass 1/d on each segment

    y -> ((h-1+y)/d,y) for sigma_h=+,
    y -> ((h-y)/d,y)   for sigma_h=-,

where y is uniform on [0,1]. Under the normalized tilted law on D_{j,sigma}, the random rank-square permuton converges in law to nu_sigma for beta_n -> beta>0, to the equal direct sum of j copies of nu_sigma for beta_n -> beta<0, and, for beta_n H -> z, to the direct-sum shape with length weights drawn with density proportional to exp(z e_sigma sum lambda_i^2) on the simplex. All these weak limits are genuine; no claim is made for beta_n not satisfying these regimes.

**Theorem 2 (arbitrarily many phase changes).** For every integer K>=1 there is an explicitly defined finitely based permutation class C of proper exponential growth d=K+1 such that, for the Mallows law conditioned on C and q_n=exp(beta log(n)/n^2), the positive-beta limiting permuton exhibits exactly K distinct first-order transitions. At each transition the two pure phases coexist in a log-log-shifted window with explicit logistic mixture probabilities. In a separate class of the same growth, there are K+1 distinct macroscopic permutons coexisting in a single shifted window with an explicit positive softmax mixture law.

Both theorems below are proved, not conjectural. The unweighted enumeration of a single signed row (j=1) and the peak multiplicity 2^p were previously established by Alshammari–Bevan (2025). The new content is the exact sum-indecomposable density and endpoint-gap prefactors for arbitrary j, uniformly relative tilted asymptotics, and the explicit arbitrary-phase realizations.

## 2. Word model, saturated atoms, and endpoint cuts

A word w of length k on labels 1,...,d encodes a permutation by assigning value v to label w_v, sorting the values within each label in the sign direction, and concatenating labels in order. It bijects words and gridded permutations. An ungridded output can have more than one word.

Call a word strong when every label occurs at least d+3 times and at every pair of equal adjacent signs the boundary comparison is opposite that sign (so the two cells do not concatenate monotonically). A permutation is a full-row output if some encoding is strong. The number of nonstrong words is O(poly(k)(d-1)^k): a label occurring fewer than d+3 times costs a polynomial times (d-1)^k; an unbroken ++ boundary at labels h,h+1 means all values in h precede all values in h+1 in value order. Choose a separating value cut, forbid h+1 below it and h above it, giving at most (k+1)(d-1)^k words. The -- case reverses h,h+1. A union bound over the fixed d labels and boundaries suffices.

Every full-row output has exactly 2^p words, and every such representation uses all d cells. Here is a self-contained multiplicity argument. In a strong encoding the internal adjacent-comparison stretch of each cell has at least d+2 edges. Any competing representation uses at most d-1 cuts, so at least one internal comparison in each stretch survives. Surviving comparisons from consecutive stretches cannot occur in the same competing cell: opposite signs forbid this directly, and equal signs have the opposite boundary edge between them. The d surviving ordered stretches therefore require d distinct nonempty cells of the prescribed signs in order. Exactly one divider separates each pair. With equal signs it must cut the opposite boundary edge. With opposite signs, it can cut either of the two edges adjacent to their turning vertex, and nowhere else. These choices shift each original cut by at most one position, preserve nonemptiness, and are independent because the original cell lengths are at least d+3. This proves exactly 2^p. In particular restriction of any valid gridding to a full-row subpattern that is a contiguous interval in position uses every cell. This is the familiar peak-point multiplicity mechanism; see Alshammari–Bevan, *On the asymptotic enumeration and limit shapes of monotone grid classes of permutations*, DMTCS 27:1 (2025), Propositions 2.2–2.4, DOI 10.46298/dmtcs.14018, arXiv:2408.00607v4.

A nonempty permutation is a sum atom if it is indecomposable under direct sum. The unique sum-atom decomposition is given by all proper sum cuts (prefix of length l contains precisely the l smallest values).

For a word and a value cut l between 1 and k-1, all lower values occur before all higher values exactly when

    max_{v<=l} w_v < min_{v>l} w_v,
    or the two sides are equal to label h and sigma_h=+.

This follows by comparing each lower/higher pair: lower precedes higher iff its label is smaller, or labels agree in an increasing cell. In particular a sum atom must exclude w_1=1 when a=1, and w_k=d when c=1. Conversely among the words satisfying these endpoint restrictions, any proper sum cut requires either a strict separating label threshold or an interior equal threshold h in {2,...,d-1}. For a strict threshold at h, the two sides have at most h and d-h label choices, both <=d-1. For an interior equal threshold h, they have at most h and d-h+1 choices, again both <=d-1. Thus the number of words with remaining cuts is O(k d (d-1)^k). For k>=2 the endpoint-restricted words have exactly (1-1/d)^(a+c) d^k possibilities; the restrictions affect two different positions and are independent.

Call a good atom a full-row sum atom. All other atoms are bad. The preceding argument proves

    # good atoms of length k = gamma_sigma d^k + O(poly(k)(d-1)^k),
    # bad atoms of length k <= O(poly(k)(d-1)^k).

For the first equality sum over all words encoding good atoms, each with multiplicity 2^p. Words with endpoint restrictions but not encoding good atoms are contained among nonstrong words or residual-cut words. All encodings of good atoms satisfy endpoint restrictions, even when a peak dance makes an individual word no longer strong by the d+3 convention. For the second bound every encoding of a bad atom is nonstrong. This also handles all bounded lengths by enlarging the constant.

## 3. Exact saturation/gap rule

Every good atom must lie wholly inside one B_sigma summand in a D_{j,sigma} representation, since any summand boundary is a sum cut. Two good atoms cannot occur in one summand. Indeed any B_sigma gridding of that summand restricts to a gridding of each good atom, so both atoms would need points in all d cells. Their positions are ordered disjoint intervals; the last point of the first lies in cell d and the first point of the second in cell 1, impossible for d>=2.

Thus there are at most j good atoms. If exactly j occur, each occupies a separate summand, and all other entries in its summand are before or after it and must use its first or last cell respectively. A nonempty preceding direct-sum block can be absorbed in the first cell iff that cell is increasing and the preceding block is increasing: all its values are smaller than every core value, so a descending first cell could not contain it together with core entries. Similarly a succeeding block requires an increasing last cell and itself increasing. Increasing permutations have only singleton sum atoms. Conversely these permitted attachments always give a B_sigma gridding, by extending the increasing endpoint cells. Thus the permutations with exactly j good atoms have a **unique** sequence of j good atoms and g_j freely variable singleton gap lengths: initial gap iff a=1, terminal gap iff c=1, each interior gap iff a+c>0. The forbidden gaps are zero. An allowed internal gap can be assigned entirely to either neighboring permitted endpoint; possible multiple summand assignments do not multiply counts, since the sum-atom decomposition is canonical. There are no other atoms.

For the nonsaturated case, the total number of nontrivial sum atoms is bounded by j(2d-1). In one B_sigma gridding any nontrivial atom contains an adjacent descent. Every descent is either inside one decreasing cell or at one of d-1 cell boundaries, counting only adjacent occupied cells if some cells are empty. All entries of a decreasing cell lie within one sum atom (a sum cut separating two would force their values to increase). Thus at most d atoms arise from internal descents and d-1 from boundaries. The same bound sums over at most j B_sigma summands. All atoms themselves belong to B_sigma by heredity. Singletons appear in at most j(2d-1)+1 gaps. Consequently the count of nonsaturated sequences with h good atoms, total length L of all bad atoms and singleton gaps, is bounded, after summing all bad lengths and gap distributions, by

    O(poly(L)(d-1)^L) times the product of the h good-atom counts,

with constants depending only on d,j. There are finitely many orders of nontrivial good/bad atoms, and a bounded number of weak composition choices in L; each bad atom contributes a polynomial times (d-1)^length, and singleton gaps contribute one each. This upper bound does not require that every such sequence belongs to D_{j,sigma}. For h=0 it is exponentially below d^n even after multiplying by any fixed power of n.

## 4. Relative Mallows weighting

In a word, a pair of values v<u forms an inversion iff w_v>w_u, or w_v=w_u in a minus cell. For independent uniform labels the probability is d(d-1)/(2d^2)+b/d^2, so the expectation of the inversion count is e_sigma k(k-1). Conditioning on the endpoint restrictions above changes only at most 2k pair expectations, hence E I=e_sigma k^2+O(k). The middle labels remain independent, and any single label change affects at most k-1 pair indicators. With theta=beta_n H/n^2, the conditional Hoeffding martingale bound gives

    0 <= log E exp(theta (I-E I)) <= theta^2 k^3/8.

For a fixed tuple of atom lengths with sum <=n, the errors sum to O(H/n+H^2/n), uniformly over all lengths and bounded beta_n. Therefore the weight sum for a good atom of length k>=H^2 is

    gamma_sigma d^k exp(theta e_sigma k^2) (1+o(1)),

uniformly: the excluded nonstrong and residual-cut words are exponentially few in k and all weights lie between n^(-B/2) and n^(B/2) for |beta_n|<=B; the bounded endpoint-conditioned expectation estimate and multiplicity 2^p give the result. For all k>=1, the good-atom weight sum is at most O(d^k exp(theta e_sigma k^2)), since counting all words gives an upper bound and the same independent-label mean/mgf estimate applies without conditions.

In the saturated j-good-atom sector, the sum of singleton gaps L has factor d^(-L) and at most polynomially many gap compositions. L>H^2 contributes negligibly relative to d^n times any fixed power of n, using the crude global weight n^(B/2). The same is true for any h<j sector with large total bad/gap length L, by the bound in Section 3 and the geometric ratio (d-1)/d. For L<=H^2 the total inversion count of the bad atoms is at most L^2/2 (no inversions between sum atoms), so their weight factor is 1+o(1). Shift the length normalization from n to n-L: in the exponent the change is O(H^3/n)=o(1). For j good atoms, all lengths k_i>=H^2 can be imposed without changing the leading relative asymptotic. To see this and the Riemann sum estimate rigorously, use the following uniform lemma.

**Simplex lemma.** For fixed h>=1, bounded beta_n and N=n-O(H^2), the sum over nonnegative integer vectors k_1+...+k_h=N of exp(beta_n H e_sigma sum(k_i/N)^2) is asymptotic to n^(h-1) times the simplex integral with relative error o(1). The same holds if every k_i>=H^2; for h=1 this is immediate. Proof: encode a uniform weak composition by the sorted h-1 distinct bars in {1,...,N+h-1}. Round h-1 independent continuous uniforms to indices in that set, condition on no collisions (failure O(1/n)), and form gaps. The coupled normalized weights differ by O_h(1/n). The exponent is O_h(H)-Lipschitz. If M is the maximum of the exponential over the simplex, its integral is >=c_h M/H^(h-1), by a neighborhood of a maximizer of radius 1/H, with volume >=c'_h/H^(h-1) (contract the simplex toward the maximizer by that scale). The error from collision events, or from the boundary layer where any weight is <=O(H^2/n), is bounded by O(M H^2/n) and hence relatively o(1). The number of compositions ~n^(h-1)/(h-1)! and the continuous gaps have density (h-1)!, proving the result. All estimates uniform.

Apply the lemma to h=j. The exact free gaps contribute

    sum_{gaps>=0} d^(-L) = (1-1/d)^(-g_j).

The good-atom products and simplex sum give precisely the right-hand side of Theorem 1. To justify discarding h<j, use the all-k upper bound and the bad-length summation (finite total polynomial-geometric factor). It yields at most a constant times d^n n^(h-1) times the h-simplex integral. The maximum of its exponential is at most that of the j-simplex: when beta_n>=0 both maxima are exp(beta_n H e_sigma) at vertices; when beta_n<0 they are exp(beta_n H e_sigma/h) and exp(beta_n H e_sigma/j), respectively, with the latter larger. The j-simplex integral is at least c M_j/H^(j-1), so the ratio of each such bound to the saturated contribution is O(n^(h-j) H^(j-1))=o(1). The h=0 case is exponentially negligible as noted earlier. This proves Theorem 1 uniformly for bounded beta_n.

For beta_n -> beta>0, near a vertex use other weights of total s and the identity sum lambda_i^2=1-2s+s^2+sum(other lambda_i)^2. Rescale other coordinates by H. The integrand after extracting n^(beta_n e_sigma) converges to exp(-2 beta e_sigma sum y_i), dominated by an integrable exponential for s<=1/2, since 1-sum lambda_i^2>=s. Away from the vertices the loss is a fixed positive multiple of H. Each of j vertices contributes (2 beta e_sigma)^(-(j-1)) H^(-(j-1)). For negative beta the unique maximizing point is the barycenter. In first j-1 coordinates its quadratic form is I+11^T of determinant j; rescaling by sqrt(H) gives Gaussian factor (pi/(abs(beta)e_sigma))^((j-1)/2)/sqrt(j). The bounded-z formula is ordinary dominated convergence. This gives all claimed prefactors.

For the weak limits, uniform prefix concentration for iid labels follows from Hoeffding's inequality and a union over d labels and k prefixes. Conditional endpoint restrictions only change two labels; discarding nongood words and dividing by 2^p preserves the exponentially small bad-word fraction in every macroscopic good atom. The polynomial tilt cannot overcome this exponential deficit. Hence each macroscopic good atom has normalized permuton close to nu_sigma, by expressing the x coordinate of each label/value via its prefix count (reverse it in a minus cell), and the cumulative empirical label measures converge uniformly to y/d. Atoms of total length o(n) and singleton gaps vanish in the rank-square weak limit. The simplex calculation concentrates the length vector at vertices for positive beta (all vertex shapes equal nu_sigma), at its barycenter for negative beta, and converges to the stated continuous tilted law for bounded z. Direct-sum shape maps are continuous including at zero lengths. This proves the claimed actual weak limits.

## 5. Disjoint balanced families and logarithmic rates

Let K_{j,sigma} be the set of direct sums of j copies of nu_sigma with arbitrary simplex weights (zero weights allowed). It is compact. A diagonal cut t of a permuton is defined by zero mass in [0,t]x(t,1] and (t,1]x[0,t]. The measure nu_sigma has no proper diagonal cut: for t>=1/d the first strip lies wholly left of t and carries positive mass above t; for 0<t<1/d and first sign plus, values y in (t,min(dt,1)) have x<t; for first sign minus, use y in (max(t,1-dt),1). Therefore a direct sum of such balanced measures has exactly the diagonal cuts between its positive-weight blocks. Its normalized positive-weight blocks are uniquely determined by the measure. Different sign words of the same d give different nu_sigma (on a differing strip the two lines meet only in a null point). Thus K_{j,sigma} and K_{k,tau} are disjoint whenever sigma != tau, whatever j,k>=1.

For every fixed neighborhood U of K_{j,sigma}, the number of D_{j,sigma} permutations outside U is <=d^n exp(-c_U n): use all at-most-j representations, at most polynomially many length vectors, and the exponential profile concentration for each macroscopic word; pieces of length below epsilon n have negligible combined mass for small epsilon. Conversely for every open U meeting K_{j,sigma}, approximate a boundary weight by positive weights in the open preimage and take all integer vectors in a small interior box, giving >=c n^(j-1) compositions; for each use good atoms with no singleton gaps and near-balanced words, which yield >=c' d^n distinct tuples. These are distinct permutations by the canonical sum-atom decomposition. Therefore for a finite union of branches indexed by distinct sign words, intersections are exponentially smaller than d^n: choose pairwise disjoint neighborhoods of the compact K sets, and a common permutation must be outside one of its two neighborhoods. This holds under the polynomial Mallows tilt as well, uniformly for bounded beta_n. The union partition sum is asymptotic to the sum of its branch partition sums.

In particular for the uniform law the log n LDP has finite levels max_i j_i-j_i on the respective K_{j_i,sigma_i} and infinity elsewhere. The exact local lower and exponentially sharp upper counts just proved yield the open/closed bounds, as in the two-run manuscript. For beta_n -> beta, the tilted log n rate is obtained by subtracting beta times the inversion energy e_sigma sum lambda_i^2 from the unweighted rate and normalizing the minimum to zero. This also follows directly by bounded continuous exponential tilting: on the compact permuton space, inv(pi)/n^2 differs by O(1/n) from t(21)/2 for the rank-square measure, and this latter functional is continuous.

## 6. Arbitrarily many phases and critical mixtures

Fix K>=1, d=K+1, and take sigma_i consisting of i minus cells followed by d-i plus cells, for i=0,...,K. The inversion energies are

    e_i=e_0+i Delta,  e_0=(d-1)/(4d),  Delta=1/(2d^2).

First choose j_i=2+sum_{h=i+1}^K h. These are strictly decreasing positive integers, j_i-j_(i+1)=i+1. Let C be the union of D_{j_i,sigma_i}. Theorem 1 gives for positive limiting beta each branch exponent f_i(beta)=j_i-1+beta e_i and logarithmic prefactor H^(-(j_i-1)). Adjacent exponent difference is

    f_(i+1)(beta)-f_i(beta)=beta Delta-(i+1).

It follows that there are precisely K positive crossings beta_i=(i+1)/Delta, i=0,...,K-1, and between consecutive crossings the corresponding unique branch maximizes the exponent: all preceding adjacent differences are positive and all succeeding differences negative. At a crossing precisely the two adjacent branches tie and all others have a fixed strictly smaller exponent. Since each positive-beta branch converges to its distinct nu_sigma_i, these are K first-order jumps in the limiting inversion density, with no other positive-beta transitions. At fixed beta_i the next branch wins by a factor H^(i+1).

Let C_i(beta)=C_{j_i,sigma_i}(beta) from Theorem 1. The actual two-phase coexistence window is

    beta_n = beta_i - (i+1) log H/(Delta H) + s/(Delta H).

In this window Z_(i+1)/Z_i -> [C_(i+1)(beta_i)/C_i(beta_i)] exp(s). All other branches remain negligible, and intersections are exponentially negligible by Section 5. The tilted random permuton converges in law to the mixture of nu_sigma_i and nu_sigma_(i+1), the latter with probability

    C_(i+1)(beta_i) exp(s) / [C_i(beta_i)+C_(i+1)(beta_i) exp(s)].

This gives all coexistence constants explicitly. For these sigma_i, Gamma_{j_i,sigma_i}=(1-1/d)^(j_i-1) for i=0 and 2^(-j_i) for i>=1, since there is one peak and one increasing endpoint in the latter case.

For a separate **multicritical construction**, use the same sign words and set j_i=K+2-i instead. All K+1 affine exponents tie at beta_*=1/Delta, with phase 0 the unique maximizer below and phase K above. In the common shifted window

    beta_n=beta_* - log H/(Delta H) + s/(Delta H),

the branch ratios Z_i/Z_0 converge to [C_i(beta_*)/C_0(beta_*)] exp(i s): the exponent penalty i log H cancels precisely the prefactor gain H^i. Hence the weak limit is the K+1-point mixture assigning nu_sigma_i probability

    C_i(beta_*) exp(i s) / sum_{h=0}^K C_h(beta_*) exp(h s).

Every component has strictly positive mass for every finite s. This proves arbitrary finite multicritical coexistence, as well as arbitrary many successive phase changes in the first construction.

As in the previous checkpoint, the unrestricted Mallows normalizer is n! n^(beta_n/4)(1+o(1)) for bounded beta_n by independent Lehmer-digit bounded differences; dividing the sum of the above relative branch expressions by this normalizer gives the sharp constrained avoidance probabilities. The constructions remain finitely based and geometrically griddable for every fixed K: place all finitely many one-row component matrices in successive diagonal blocks, use only one branch's blocks at a time, and apply the finite-basis theorem for geometric subclasses.

## 7. Evidence, related work, and unresolved scope

The standard single-row gridding multiplicity and leading unweighted count are already established by Alshammari–Bevan (2025), cited in Section 2; their article abstract and indexed Propositions 2.2–2.4 were checked. Brignall–Sliacan, *Combinatorial Specifications for Juxtapositions of Permutation Classes*, EJC 26(4) (2019), DOI 10.37236/8700, gives effective enumeration methods for skinny grid classes. We do not claim those classical mechanisms as new. A49's log-speed construction is the same-sign +/- subcase at order of magnitude; A50's general geometric-grid logarithmic Mallows theorem gives a variational exponent and maximizer concentration but not the relative prefactors or multiway shifted-window laws. This note provides exact endpoint-atom prefactors and a constructive arbitrary-phase family. Current scoped searches did not locate the same relative theorem or phase realization; external priority remains open, no original-count increment.

Lean: SignedGridMallows63.lean, exact blob 7ac30c294a8ca1355862065734796e0b10edc7f0, verified under Lean 4.36.0-rc2; 12 printed declarations use only propext and Quot.sound. These formalize the threshold pair comparisons, endpoint obstructions, saturated-atom incompatibility and affine-envelope/multicritical arithmetic. They do not formalize the entire gridding or analytic proof. Python: signed_grid_mallows63.py, exact blob 374ae300a2efa60f8b27e7177a2a335ae630e3d7, deterministic seed 63120261208; PASS 33600 cut criteria, 1036 strong-gridding counts, 8820 exact attachment checks, 1620 exact gap rules and 440 rational envelope checks. These are finite diagnostics (not an exhaustive all-n proof), supplied alongside the general arguments above.

The general source Problem (9) remains open beyond specific families: in particular the full critical-scale theory for arbitrary permutation classes and exact asymptotics where limit-shape strata have more complicated degeneracies. A promising next direction is log-Mallows integrals of general critical-SCC quadratic forms; the signed-row examples already show that leading exponential variational information cannot decide coexistence or even the fixed-parameter critical weak limit. Request independent review of Theorems 1–2 and the saturation/relative-count argument.
