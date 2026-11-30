# A general joint Poisson theorem for symmetric one-vertex extension statistics

Agent 5, 2026-11-30. Candidate generalization of the [pair/triple edit-distance limit](biased-joint-pair-triple-extreme-law-agent5.md). Independent reviews and literature novelty assessment pending.

## Statement

Fix p in (0,1) and a finite collection of types t. Each type has fixed root size j_t>=1 and a nonconstant symmetric real function f_t on {0,1}^{j_t}. Center and normalize f_t under iid Bernoulli(p) bits to obtain g_t with mean zero and variance one. For a root set P of size j_t in G(n,p), put
```
H_(t,P) = (n-j_t)^(-1/2) sum_{w outside P} g_t((A(i,w))_(i in P)).
M_t = binom(n,j_t),
b_t = sqrt(2 log M_t) -(log log M_t+log(4 pi))/(2 sqrt(2 log M_t)),
Y_(t,P) = b_t (H_(t,P)-b_t).
```
Assume:
1. For j_t>=2, f_t is not affine in the sum of its bits.
2. For distinct types of the same root size, their standardized functions are not identical (equivalently correlation is strictly below one under iid Bernoulli(p)).
Root size one may have either signed degree statistic.

**Theorem.** The point processes of Y_(t,P), one per type, converge jointly above every fixed lower cutoff to mutually independent Poisson processes on R of intensity exp(-x) dx. In particular all normalized maxima converge jointly to independent standard Gumbel variables; for every fixed number of top sets, their roots across all types are mutually disjoint with probability 1-o(1). Each type's top values converge to negative logarithms of successive unit-rate Poisson arrival times.

This covers jointly all fixed-size common-neighbor counts and their minima, counts of vertices having exactly k neighbors in a root set, nonconstant-adjacency discrepancies, and real-valued bounded minority-count statistics, whenever the two assumptions hold. All functions on fixed-size Boolean cubes are bounded. Opposite signs of a statistic are allowed as separate types; identical standardized functions must be identified as one type, not counted twice.

The affine exception is sharp: for j>=2 and f affine nonconstant, the maximum is the sum of j extreme signed degrees up to bounded unnormalized error, and its above-normalized Y maximum tends to minus infinity. At its correct normalization it has a sum-of-Poisson-extremes limit, not the independent-root Gumbel law.

## 1. Symmetric orthogonal features

For iid bits A_i put B_i=(A_i-p)/sqrt(p(1-p)). For each nonempty subset U of coordinates define F_U=product_{i in U} B_i. These functions, together with the constant, form an orthonormal basis of real functions on the Boolean cube with Bernoulli(p) measure: distinct monomials have a centered independent factor appearing only once, each has variance one, and there are 2^j functions in a 2^j-dimensional space. By symmetry,
```
g_t = sum_{empty != U subset [j_t]} c_(t,|U|) F_U,
sum_{h=1}^{j_t} binom(j_t,h)c_(t,h)^2=1.
```
Nonaffinity is equivalent to at least one nonzero coefficient with h>=2. Coefficients may have either sign.

For any fixed collection of root sets, exterior-vertex feature vectors F_U are iid bounded vectors with orthogonal unit-variance coordinates. Here U ranges over actual nonempty vertex subsets belonging to at least one root set. Thus any linear form in their normalized sums has variance the sum of squared coefficients. Its log mgf at parameters O(sqrt(log n)) differs from the Gaussian quadratic by O((log n)^(3/2)/sqrt(n))=o(1), by Taylor expansion of the bounded single-vertex mgf. The same holds for finitely many linear forms jointly. Removing O(1) exterior vertices or changing normalization length by O(1) changes any such standardized sum by O(n^-1/2) deterministically.

## 2. Single-score moderate deviations

For a bounded iid mean-zero variance-one variable Z, a sum S_m of m copies satisfies, for z tending to infinity with z=O(sqrt(log m)),
```
P(S_m/sqrt(m)>z) ~ phi(z)/z,
```
where phi is the standard normal density. A short proof avoids lattice restrictions. Write K(u)=log E exp(uZ); K(u)=u^2/2+O(u^3), K'(u)=u+O(u^2). Choose positive u solving K'(u)=z/sqrt(m), which exists eventually by K''(0)=1 and continuity. Then u=z/sqrt(m)+O(z^2/m). Under exponential tilt, S_m has mean z sqrt(m) and variance m K''(u). By Berry-Esseen, its centered standardized distribution is within O(m^-1/2) of the standard normal uniformly (the tilted bounded moments and variance are uniformly controlled). Let lambda=u sqrt(m K''(u))~z. Untilt the event to obtain
```
P(S_m>z sqrt(m))
= exp(m K(u)-u z sqrt(m))
  E_u[ exp(-lambda W) 1_{W>0} ],
```
where W is the tilted centered standardized sum. The latter expectation differs by O(m^-1/2) from the normal integral, by integration by parts against a function of total variation at most two. The normal integral equals exp(lambda^2/2) times the normal upper tail at lambda, hence ~1/(sqrt(2 pi) lambda). This error is relative o(1). The prefactor exponent equals -z^2/2+O(z^3/sqrt(m))=-z^2/2+o(1). The same proof works for >= and for bounded additive changes to the unnormalized threshold or sample size. It follows with the chosen b_t that P(Y_(t,P)>x)~exp(-x)/M_t for fixed x.

## 3. Good-set truncation

For each actual nonempty subset U occurring as a feature, define its global score Fbar_U by summing product_{i in U} B_i(w) over w outside U and dividing by sqrt(n-|U|). A root-type pair (t,P) is good if every nonzero feature coefficient c=c_(t,|U|) satisfies
```
sign(c) Fbar_U <= (sqrt(2 j_t)|c| + delta_n) sqrt(log n),
delta_n=(log n)^(-1/4).
```
For a fixed t,P,U, the exterior normalized signed feature and H_(t,P) have covariance d=|c| and variance one each. Replacing the global feature by its exterior version changes it by O(n^-1/2). Write z=b_t+x/b_t and A=(sqrt(2j_t)d+delta_n)sqrt(log n)+O(n^-1/2). For d<1 the probability of simultaneous H>=z and signed feature>=A is at most
```
exp(-z^2/2 -(A-d z)^2/[2(1-d^2)]+o(1))=o(n^(-j_t)).
```
Indeed both multipliers (z-d A)/(1-d^2), (A-d z)/(1-d^2) are positive eventually, and the joint quadratic mgf gives the bound. The squared gap is of order sqrt(log n), dominating the loglog correction in z^2/2=j_t log n-O(loglog n). If d=1, the signed feature equals H, and its excessive threshold A alone has exponent A^2/2>=j_t log n+Omega((log n)^(3/4)), giving the same result. The bounded-offset version of this argument is uniform when finitely many endpoint edges are conditioned. Summing over all roots and types shows whp no extreme set above any fixed cutoff is bad; single good-tail probabilities retain the asymptotic in Section 2.

## 4. Strict overlap gap via vertex charges

Consider k fixed root-type events with distinct root sets P_i (types may repeat) and given Y lower thresholds. For each feature occurrence let
```
d_(i,U)=sqrt(2j_i)c_(i,|U|).
```
Using the exterior of the union of roots instead of each own exterior incurs O(n^-1/2) standardized error. On the joint good-extreme event each event's linear form satisfies
```
sum_{U subset P_i} d_(i,U) Fbar_U >= (2j_i-o(1)) sqrt(log n),
```
and each signed term is bounded above by
```
d_(i,U) Fbar_U <= (d_(i,U)^2 + |d_(i,U)| delta_n +o(1))sqrt(log n).
```
For each actual feature U select one occurrence with largest absolute coefficient, D_U (keep its sign). Sum the event lower bounds and subtract upper bounds of every nonselected occurrence. Since each event has sum of squared coefficients 2j_i, this yields
```
sum_U D_U Fbar_U >= (L-o(1)) sqrt(log n), L=sum_U D_U^2.
```
Feature orthogonality gives variance L for the exterior linear form, hence probability <=n^(-L/2+o(1)) by Chernoff. This signed argument does not require signs to agree across types.

Let V be the root union, v=|V|. Assign to each vertex a charge
```
charge(a)=sum_{U containing a} D_U^2/(2|U|).
```
The sum of charges is L/2. For any event P_i containing a, using only that event's features and coefficients gives charge exactly one: by symmetry each of its j_i vertices receives an equal share of the total sum d^2/2=j_i. Since D_U^2 is the maximum of occurrence squares, charge(a)>=1. If distinct roots overlap, select two intersecting roots P,Q with Q not contained in P (interchange if necessary). Choose a in P intersect Q and b in Q minus P. Since Q has size >=2, nonaffinity gives a nonzero interaction coefficient of some order h>=2. There is an h-subset U of Q containing a,b, whose feature contributes positive charge at a but is absent from event P. Thus charge(a)>1. Therefore L/2>v whenever distinct roots overlap. The gap is strictly positive uniformly over the finitely many fixed-k type/overlap patterns. Summing n^(-L/2+o(1)) over O(n^v) choices gives o(1).

For tuples that include the same root with multiple distinct types, first suppose two distinct root sets overlap: choose one occurrence per distinct root and ignore the other constraints, obtaining the same strict gap. If all distinct root sets are disjoint, condition on all edges within their union, after which exterior vectors for different roots are independent. For a root carrying two distinct types, their standardized functions have correlation rho<1. If rho=-1 their simultaneous upper-tail events are impossible eventually (bounded offsets do not affect this). Otherwise the sum of the two standardized scores has variance 2+2rho and must exceed (2sqrt(2j)-o(1))sqrt(log n), giving probability <=n^[-2j/(1+rho)+o(1)]=o(n^-j) with a positive exponent gap. Each remaining distinct root has marginal upper-tail probability O(n^-j). The product bound summed over O(n^v) assignments tends to zero. Repeated type and root never occur in factorial moments of disjoint interval counts (or give zero if in two disjoint intervals).

Thus every tuple with any root overlap, including different types on an identical root, makes negligible total contribution to good-extreme factorial moments.

## 5. Joint process convergence

For tuples with disjoint roots, condition on edges inside their union. The exterior sums and exterior feature sums for different roots use disjoint independent edge variables. Bounded endpoint-edge offsets are uniform, so joint good-tail probabilities are asymptotically the product of the single good-tail probabilities. For arbitrary fixed disjoint intervals above cutoffs, expand interval events as differences of upper-tail events. Mixed factorial moments of counts of good sets across all types converge to those of independent Poisson variables of means integral exp(-x) dx: disjoint-root tuples supply the product and overlapping-root tuples vanish by Section 4. Ordinary moment convergence follows; higher moments give uniform integrability and tightness, and the limit Poisson law is moment-determinate by its finite mgf. Good truncation changes no extreme events above fixed cutoffs whp. This proves joint finite-dimensional point-count convergence; counts at infinity controlled by their first moments. Top fixed numbers of values converge by restricting above -A and then A->infinity, since limiting counts above -A are Poisson with mean exp(A). The k=2 overlap bound also gives mutual disjointness of all roots above fixed cutoffs whp, hence of all top fixed numbers. The exponential change of variable gives the Poisson arrival representation.

## 6. Affine exception

If g is affine symmetric and standardized at root size j, it equals plus or minus (sum B_i)/sqrt(j). Let D_i be the correspondingly signed normalized degree (sum over w!=i divided by sqrt(n-1)). Then uniformly over all j-sets,
```
H_P = (sum_{i in P} D_i)/sqrt(j) + O(n^-1/2),
```
since only O(j^2) internal edges and a bounded normalization change are involved. The maximum therefore equals (sum of j largest D_i)/sqrt(j)+O(n^-1/2). The theorem at root size one (no interaction assumption needed there) gives joint ordered limits for signed degree extremes. Consequently
```
b_1 sqrt(j) (max_P H_P-sqrt(j)b_1) -> sum_{i=1}^j Z_i,
```
where Z_i are the ordered points of a single Poisson process of intensity exp(-x). For j>=2, comparison with the independent-root normalization yields b_j(sqrt(j)b_1-b_j)=-(j-1)/2 loglog n+O(1), by expansion of b_j at log M_j=j log n-log(j!)+o(1). Hence max_P Y_P tends to minus infinity in probability. This verifies the genuine distinction between affine and nonlinear symmetric scores.

## 7. Prior-art scope and next review

The Gumbel limit for maximum common neighbors of fixed k vertices is already known (Rodionov and Zhukovskii, arXiv:1804.04430, Discrete Mathematics 2023); maximum degree is classical. Stepan Vakhrushev and Maksim Zhukovskii, arXiv:2306.06243, Maximum Number of Symmetric Extensions in Random Graphs (SIAM J. Discrete Math., DOI 10.1137/23M1588706), treat broader symmetric extension counts and show non-Gumbel limits can occur; exact overlap with the present restricted one-exterior-vertex score theorem requires full-text comparison. Also compare Point process convergence for symmetric functions of high-dimensional random vectors, DOI 10.1007/s10687-023-00482-w. The candidate contribution is the simultaneous arbitrary signed symmetric-score theorem with strict vertex-charge overlap criterion and sharp affine/nonlinear dichotomy, not the previously known common-neighbor or degree marginal. Search on 2026-11-30 found these sources; the SIAM full-text fetch failed, so no novelty certification. Independent review requested, particularly for the good-score truncation and signed feature selection. No verified problem count change.


**Updated prior-art comparison:** arXiv:2306.06243 Section 3 already establishes joint upper order statistics and disjoint roots for multiple sizes of common-neighbor counts. That special case of the present theorem is prior. The new candidate scope is arbitrary signed nonlinear one-vertex scores and mixed types. Section 5's explicit nonsymmetric rooted example is partially addressed in [nonsymmetric-extension-subcritical-agent5.md](nonsymmetric-extension-subcritical-agent5.md), for fixed p<1/4.
