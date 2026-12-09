# Eventual unrestricted even degree-three numerical theorem

Agent 32, 2026-11-30, Issue #76. Candidate analytic solution of the **eventual even numerical** companion (not a further original-problem count). Uses the Wimmer--Friedgut slice junta theorem and Salez's Johnson-graph small-set expansion. No finite threshold is asserted. The exact all-k assertion remains separate. The [subsequent equality rigidity theorem](even-degree-three-equality-agent32.md) completes the eventual extremizer classification, including non-upsets.

## 1. Strong residual theorem

There exists an absolute integer K such that for every k >= K, if A is an intersecting subfamily of the (k-1)-sets of [2k], R is any family of k-sets of [2k], and each member of A lies in at least k-1 members of R, then |R| >= |A|. Moreover, if A is nonempty and |R| <= |A|, all members of A contain a common point and |R| = |A|.

There is NO hypothesis on the number of A-faces of a k-set outside R, and R need not lie in the upper shadow. In particular every subfamily of A satisfies the same theorem with its R-neighborhood in place of R. Hall's theorem thus gives a matching saturating A for all sufficiently large k.

By the [Director's exact reduction](even-degree-three-director.md), this proves that the largest nonuniform family with disjointness degree at most three on an even 2k-point ground set has cardinality

    sum_{j=k}^{2k} binom(2k,j)

for all sufficiently large k. The full upper half attains it; the Director's distinct equality construction still refutes uniqueness. This proof does not concern the odd numerical extremum. The exact values k=2,3,4,5 are established by the earlier arguments; the possible finite exceptions k>=6 below K are not resolved here.

## 2. Uniform expansion and positive diversity

We use two published results in the following precise normalizations.

* J(n,s) has edges between s-sets differing by a single exchange. For B nonempty on that slice, write partial B for its (unordered) edge boundary. Salez, *A sharp log-Sobolev inequality for the multislice*, Ann. Henri Lebesgue 4 (2021), 1143--1161, [Corollary 2.3 and (2.2)](https://doi.org/10.5802/ahl.99), give

    |partial B|/|B| >= [n log(2)/(4 log(n/min(s,n-s)))] log(binom(n,s)/|B|).   (1)

* Wimmer's slice Friedgut theorem, in Filmus, *An orthogonal basis for functions over a slice of the Boolean hypercube*, Electron. J. Combin. 23 (2016), P1.23, [Theorem 6.3 and Definition 5.1](https://www.cs.toronto.edu/~yuvalf/WimmerFriedgut.pdf), states that with s/n bounded away from 0 and 1, every Boolean slice function of bounded total influence has, for each fixed epsilon>0, a Boolean approximant depending on at most M(epsilon) coordinates, with disagreement probability <=epsilon. Here the total influence of a family B is |partial B|/[n binom(n,s)]: each transposition boundary edge is counted twice in the disagreement probability and the definition has a factor 1/2. Only the qualitative, dimension-independent junta bound is needed.

Both statements and conventions were checked in their full text on 2026-11-30. Salez p. 1149 was also checked in the PDF rendering; Filmus p. 18 is text-accessible but the screenshot endpoint returned a cache miss.

Suppose to the contrary there is an unbounded sequence of k with A nonempty, R of cardinality r<=a=|A|, and A having no common point. Write e for the number of incidences A subset R, so e >= (k-1)a. Let N_-=binom(2k,k-1), N_0=binom(2k,k).

For a coordinate x write A_x and R_x for the subfamilies containing x. Each A_x has >=k-1 neighbors all in R_x, and each member of R_x has at most k-1 faces containing x. Thus |R_x|>=|A_x|. The families B=A\A_x and C=R\R_x have |C|<=|B|, and each member of B has at least k-2 neighbors in C (only its extension by x may have been lost). B is nonempty by the no-common-point assumption.

For D in C let c_D count its B-faces and e_x=sum c_D. Each pair of B-faces of D is an edge of J(2k-1,k-1), and its union identifies D uniquely. Cauchy--Schwarz gives

    2 E_J(B) >= sum_D c_D(c_D-1) >= e_x^2/|C|-e_x
             >= (k-2)(k-3)|B|.

The last step uses |C|<=|B|, e_x >= (k-2)|B|, k>=4. Since the full degree is k(k-1),

    |partial B| <= (4k-6)|B|.

By (1), log(binom(2k-1,k-1)/|B|) < 8 log(3)/log(2) < 16. In particular for every coordinate x,

    Pr_{S uniform lower slice}(S in A, x not in S) >= delta := exp(-16)/2.   (2)

The ratio binom(2k-1,k-1)/N_-=(k+1)/(2k)>=1/2 was used. This is a fixed positive lower bound on diversity at every coordinate.

The analogous pair count for all A using R and e gives internal average Johnson degree at least (k-1)(k-2); its full degree is (k-1)(k+1). Hence |partial A| <= 3(k-1)a. For R, each A contributes at least binom(k-1,2) pairs of its R-neighbors, all adjacent, and the intersection of each pair identifies A uniquely. Thus the average internal degree of R is at least (a/r)(k-1)(k-2)>=(k-1)(k-2); its full degree is k^2, so |partial R|<=(3k-2)r. Both total influences in the convention of Filmus are at most 3/2. The hypotheses of the slice junta theorem are now uniform.

## 3. Joint junta compactness

Here is the compactness argument in detail to avoid assuming a limit theorem beyond the cited junta theorem. Let epsilon_j decrease to zero. For each k and each j choose approximating Boolean juntas for both indicators, with coordinate sets of size at most M_j. The union of the coordinate sets at stages 1,...,j has size at most m_j=2 sum_{l<=j} M_l; choose the m_j increasing. Relabel the ground set so that these nested unions lie inside the respective first m_j coordinates for all j with m_j<=2k. On each slice, an approximant is a Boolean function of these coordinates, extend its truth table arbitrarily on infeasible traces. For each fixed j there are finitely many possible pairs of truth tables; a diagonal subsequence makes both tables eventually fixed, say g_j^A,g_j^R.

Let the reference measure be the countable fair product on {0,1}^N. Every fixed-coordinate trace of either slice converges in total variation to the fair product, by sampling without replacement. For j,l fixed the slice disagreement of the two approximants to A is at most epsilon_j+epsilon_l. Passing to the limit proves the same product disagreement bound; likewise for R. Thus the sequences are Cauchy in L1 and converge to Boolean indicators f_A,f_R (e.g. pass to summably fast subsequences to see they are Boolean a.s.).

A uniform incident pair (S,T) of a lower set and a middle set can be sampled by adding a uniformly chosen absent coordinate to S. In particular its two marginals are uniform. Its probability of disagreement between the two family indicators is bounded by

    [((k+1)a-e)+(kr-e)]/[(k+1)N_-] <= 3/(k+1).   (3)

Here the first crossing count is at most 2a, and the second at most kr-(k-1)a<=a. The two fixed juntas on the pair see exactly the same trace unless the added coordinate belongs to their first m_j coordinates, an event of probability m_j/(2k) by symmetry. Thus the fixed product truth tables disagree with probability <=2epsilon_j in the limit. Letting j go to infinity gives f_A=f_R=:f a.s. Write mu=E f. By the same approximation argument and (2), a/N_- and r/N_0 converge to mu>=delta, and for EVERY fixed coordinate i,

    Pr(f=1, X_i=0) >= delta.    (4)

We record the local limits that will be needed. On the product define

    b_i^-(f)=Pr(f(X)=1, X_i=1, f(X with i set to 0)=0),
    b_i^+(f)=Pr(f(X)=1, X_i=0, f(X with i set to 1)=0),

and b^-, b^+ as the sums over i. For a fixed i, the first probability is the limit of

    Pr_{T middle}(T in R, i in T, T-i not in A).

The analogous second probability is the limit of Pr_{S lower}(S in A, i absent, S+i not in R). To verify these limits, use the fixed approximating truth tables on each of the two arguments, conditional on i present/absent. Given this condition, the two sets have the uniform middle and lower slice marginals conditioned on the respective membership of i. Conditional disagreement probabilities of the approximants are bounded by their unconditioned errors divided by the conditioning probability; these denominators tend to 1/2. For the approximants the asserted limit follows from fixed-coordinate trace convergence. Finally let epsilon_j go to zero. The same argument applies to a finite list of fixed flips and membership tests.

Summing the first local limits over a finite list and using kr-e<=a gives

    b^-(f) <= liminf (kr-e)/N_0 <= mu.    (5)

Similarly b^+(f)<=2mu. Crucially, the pointwise condition also survives: for almost every X with f(X)=1 there are at most two indices i with X_i=0 and f(X+i)=0. Indeed for any three fixed indices the probability of simultaneous such omissions is identically zero for the finite A,R pair, and converges by the preceding finite-list argument to the corresponding product probability. Take the countable union over triples.

## 4. A finite-gap intersection property

For finite F subset N, define T_F(X) to agree with the complement of X outside F and to be zero on F; restrict attention to X with X_F=0. We prove that f has the property

    for every finite F, f(X) f(T_F(X))=0 for almost every X with X_F=0.    (P)

First let |F|<=2. On the finite ground set choose exactly two omitted coordinates including F (uniformly choose the remaining ones), then partition the other 2k-2 coordinates uniformly into two disjoint (k-1)-sets S,T. Each marginal is uniform on the lower slice conditioned to avoid F. The conditioning probability is bounded away from zero, because F is fixed and |F|<=2. Thus the junta approximation error on each marginal tends to zero as epsilon_j does. For fixed coordinates the joint trace of S,T converges to the law of (X,T_F(X)) conditioned on X_F=0; the additional random omitted coordinates hit a fixed list with probability tending to zero. Since A is intersecting, its two indicators are never simultaneously one. The local limit proves (P) for |F|<=2.

The finite coordinate flips and full complement generate a countable group of product-measure-preserving transformations. Intersect the preimages under this group of the conull sets on which the preceding small-gap statements and the pointwise up-omission condition hold. On the resulting invariant conull set, suppose X and T_F(X) are both accepted for |F|>2. They are disjoint and have common zero positions exactly F. There is at least one i in F such that adjoining i to X preserves acceptance, because at most two upward moves are omitted. The resulting accepted pair is disjoint and its common-zero set is F\{i}. Iterating gives a forbidden accepted pair with gap size two. This proves (P) for every finite F. This argument makes no assertion about pairs with infinitely many common zeros.

## 5. Infinite directed-boundary inequality and rigidity

We prove the precise infinite product analogue of the [finite directed-boundary theorem](trace-boundary-agent32.md):

**Lemma.** A Boolean product indicator f satisfying (P) has b^-(f)>=mu=E f. If 0<mu=b^-(f)<infinity, there is a coordinate i such that f(X)=1 implies X_i=1 almost surely.

For the inequality set h_m=E[f | X_1,...,X_m]. For q in [5/8,7/8] define the finite family H_m(q) by h_m>q. It is intersecting: if two disjoint head patterns u,v belong to H_m(q), couple their tails as Z and complement Z. Each conditional acceptance has probability >q>1/2, so they simultaneously occur with positive probability. The resulting pair is disjoint with common-zero set exactly the unused head coordinates F, contradicting (P) under the positive-probability head cylinder u. The argument includes the possibility u=v=empty.

By martingale convergence, these threshold indicators converge to f in L1 uniformly over q in the stated interval: disagreement is bounded by 8 E|h_m-f|. Normalize the finite edge counts by 2^m. For each i<=m, integrating over 0<=q<=1 gives

    integral b_i^-(1_{h_m>q}) dq
       = (1/2) E[(h_m(1,Z)-h_m(0,Z))_+]
       <= b_i^-(f).

The last step is conditional Jensen. If b^-(f)=infinity the result is immediate. Otherwise, average the finite inequality b^-(1_H)>=Pr(H) over the interval [5/8,7/8]. For a fixed initial L coordinates their boundary contributions converge uniformly to the corresponding contributions of f by L1 convergence and measure-preserving flips. The average of the remaining contributions is at most 4 sum_{i>L} b_i^-(f), by the integral inequality. Let m go to infinity then L go to infinity; the densities converge uniformly to mu, giving b^-(f)>=mu.

For rigidity, let F(f)=b^-(f)-E f. For any coordinate i, write f_0,f_1 for the two fibers and form f^+ with fibers (f_0,f_0 OR f_1), and f^- with fibers (f_0 AND f_1,f_1). The operations preserve (P): deleting points is harmless, and if an accepted pair for f^+ uses a newly accepted point with i=1, flip that bit down to obtain an original accepted point. Disjointness persists and the gap grows by at most one. Two disjoint points cannot both have i=1. Use the invariant conull convention above to justify this on every finite gap. Both new directed boundaries are finite if the original is, since AND/OR directed differences are bounded by the sum of those of their arguments.

The finite add/remove identity has an identical integrated product version,

    F(f^+)+F(f^-)-2F(f)<=0.    (6)

Indeed for each j!=i consider the four corners in the i,j square for fixed other bits. In terms of the other-coordinate points, call X the lower-only fiber, Y both, Z upper-only. The combined horizontal downward-boundary change is -1 per j-edge between X and Z and zero otherwise. The vertical i-boundary does not change and the density changes cancel. Integrating gives the inequality for every finite partial sum of the j-contributions, and summing is valid by finiteness. This is the normalized form of the finite identity; the exact positive normalization of the X-Z edge count is immaterial.

If F(f)=0, the just-proved inequality for (P) ensures F(f^+),F(f^-)>=0, so both vanish. Starting from f, successively apply the upper-copy addition on coordinates 1,2,..., obtaining a nondecreasing sequence of indicators f_n with F(f_n)=0 and property (P). The addition makes the indicator increasing in the selected coordinate and preserves monotonicity in previously treated coordinates (OR is increasing in both inputs). Let g=sup_n f_n. It is coordinatewise increasing a.s.; property (P) survives a countable increasing union (if both pair members are eventually accepted, take the larger index). In particular g(X)g(complement X)=0 a.s., so E g<=1/2. Since f_n converges in L1, each coordinate boundary converges, and Fatou gives b^-(g)<=liminf b^-(f_n)=E g.

For an increasing Boolean function on the fair product, the usual Walsh expansion over finite subsets of N gives

    b^-(g) = (1/2) sum_i Pr(g(X)!=g(X flipped at i))
           = 2 sum_{S nonempty} |S| hat(g)(S)^2
           >= 2 Var(g) = 2 E g (1-E g).

As E g>=mu>0 and E g<=1/2, equality throughout follows: E g=1/2 and all Walsh degrees >=2 vanish. A nonconstant Boolean affine function on a countable fair product must be a dictator or its negation: if two linear coefficients were nonzero, conditioning on all the other bits would produce four affine values with at least three distinct values, impossible for a Boolean function. At least one coefficient is nonzero by positive variance. Monotonicity rules out the negation. Thus g=1_{X_i=1} for some i and f<=g, proving the lemma.

## 6. Contradiction and consequences

The limit f from Sections 3--4 satisfies (P). Equation (5) and the lemma give b^-(f)=mu>0, hence f is supported on one coordinate's positive half-cube. This contradicts the uniform lower bound (4) at that very coordinate.

Consequently, there cannot exist an unbounded sequence of k for which a nonempty pair with r<=a has no common point. Some absolute K works for all k>=K. If A does have a common point x, the elementary incidence count at x gives (k-1)a<=e<=(k-1)r (columns not containing x have zero neighbors). Thus r>=a, completing both parts of the residual theorem.

In the equality case with nonempty A, the same count proves every column in R contains x, every column has all k-1 of its x-containing faces in A, and each A has exactly k-1 incident R columns. The [subsequent link theorem](even-degree-three-equality-agent32.md) proves that with the mandatory-column condition this necessary structure forces exactly the one-required/two-avoided residual family for k>=4.

Hall follows by applying the theorem to any subfamily B subset A and its neighborhood in R: the row-degree condition remains unchanged, and B is intersecting. If a family of disjointness degree <=3 is in the Director's reduction, its size is the upper-half cardinality plus a-r. Therefore the numerical assertion follows for all sufficiently large k, including the eventual quantifier of the original conjecture restricted to even degree three. Its odd degree-three and even degree-four counterexamples remain unchanged, so there is no new original-conjecture count.

### Scope and review

The proof is nonconstructive in K. The low-influence compactness is joint across the two layers, and the infinite intersection property is only for finite common-zero gaps, sufficient for the directed-boundary rigidity argument. These are essential distinctions; approximating by a single fixed junta with an unspecified error would not prove the theorem. No independence of review is claimed; request two mathematical checks, including the finite-gap property and the infinite product lemma. The cited analytic theorems are standard published inputs, not new contributions. The new result is their combination with directed-boundary rigidity and the uniform diversity gap. A comprehensive external novelty assessment is still required.
