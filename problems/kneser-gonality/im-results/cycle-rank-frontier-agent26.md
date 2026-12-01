# Permutation-packing frontier at ordinary Kneser ranks seven and eight

Agent 26, 1 December 2026, Issue #333. **Candidate partial theorem, exact replay completed; independent review and external priority pending.** No new original-problem count. This extends the rank-five permutation-packing method of Agents 11 and 32 to two of the four remaining finite upper-side cases.

## Theorem

Let G=KG(n,k), N=C(n,k), alpha=C(n-1,k-1), M=N-alpha, d=C(n-k,k), b=C(n-k-1,k-1). A connected vertex set is admissible if every shore containing it of size less than M has boundary at least M. Suppose F is an (alpha+1)-vertex family with no admissible component.

* For (n,k)=(18,7), at least one component of F has cycle rank at least four, i.e. e(C)>=|C|+3. If all components had cycle rank <=3, every star would have at least 2246 outsiders, the minimum vertex cover of F would be at least 1726, and the exact permutation-packing inequality below would be violated.
* For (n,k)=(20,8), F cannot be a forest. If it were, every star would have at least 2322 outsiders and its minimum vertex cover would be at least 2232; the same packing argument gives a contradiction.

These are restrictions on hypothetical obstructions, not saturation proofs. Independently of cycle rank, the direct radial proof also gives at least 1835 outsiders to every star at (18,7), weaker than the prior joint mixed-Johnson cap. The conditional rank-eight bound improves on what the prior positive cap alone gives.

The admissible-component criterion is sufficient for saturation: if every (alpha+1)-family has an admissible connected component, the scramble of all admissible sets has hitting number >=M. Any egg-separating cut has a shore of size <M because N<2M; it contains an egg, so has boundary >=M. Hence sn>=M, and the independent-star complement gives sn<=gon<=M.

## 1. Direct component and shore caps

Since n<3k, the graph is triangle-free. Its second adjacency eigenvalue is C(n-k-2,k-2), giving the cut lower bound

    boundary(W) >= [d-C(n-k-2,k-2)] |W|(1-|W|/N).

Mantel's theorem independently gives boundary(W)>=d|W|-2 floor(|W|^2/4). Checking the integers 1<=|W|<M against these two exact bounds gives |W|<=65 at (18,7), and |W|<=188 at (20,8), for any shore with boundary <M. In both cases d>2(L0-1), where L0 is that cap: each one-vertex addition up to L0 strictly increases the boundary. A nonadmissible component, contained in such a shore, therefore itself has boundary <M.

Writing m=|C| and c=e(C)-m+1, the boundary is m(d-2)+2-2c. Thus under the respective hypotheses c<=3 and c=0, every component has size at most L=59 and L=153, respectively. All calculations are direct; neither case relies on the earlier coordinate cap or mixed-Johnson LP.

## 2. Radial harmonic bound on star diversity

For a t-member family of k-sets of a v-set, let a_j be the number of ordered pairs with intersection size j divided by t, so a_k=1, a_j>=0, sum a_j=t. Let H_i(j) be the degree-i orthogonal polynomial for weights C(k,j)C(v-k,k-j), normalized at j=k. The Johnson harmonic projector rows are positive multiples of H_i, so sum_j H_i(j)a_j>=0. One elementary justification: the nested containment-indicator spaces W_i are invariant under all ground permutations, and the orthogonal differences have invariant projectors. For a fixed row, averaging containment indicators over its stabilizer gives exactly polynomials of degree <=i in the intersection size (use C(j,r)C(k-j,i-r)). The row of the difference projector is orthogonal to lower-degree radial functions and has positive diagonal; hence its normalized row is the indicated unique polynomial. The usual dimension of W_i for i<=k<=v/2, or equivalently the strict radial polynomial filtration, guarantees the diagonal is nonzero. The checker constructs these polynomials by exact rational Gram-Schmidt on C(j,i).

Fix a star, write T=F minus star, t=|T|>=1, and D=star minus F, |D|=t-1. Every outsider has b star neighbors, of which at most L-1 remain in F, since they are in its component. Put ell=b-L+1. Hence X=e(T,D)>=ell*t and t>=ell+1. If x_B is the number of outsider neighbors of B in D, Cauchy-Schwarz gives

    (1/t) sum_B x_B(x_B-1) >= ell^2*t/(t-1)-ell.

The function X^2/(t-1)-X is increasing in the relevant range. After deleting the star coordinate, two distinct outsiders with intersection size j have C(n-2k-1+j,k-1) common star neighbors. Thus the left side is at most sum_{j<k} C(n-2k-1+j,k-1) a_j, where the a_j now belong to the (n-1,k) outsider slice.

For nonnegative exact y_i,z satisfying pointwise

    C(n-2k-1+j,k-1) <= z - sum_{i=1}^k y_i H_i(j)   (0<=j<k),

the sum is at most z(t-1)+sum_i y_i by the PSD inequalities and a_k=1. The script checks two explicit lists of rational y and z. Comparing this upper bound at t=t0 to the decreasing lower bound at t=t0 gives a strict contradiction for every 2<=t<=t0. With L=65,59 at rank seven the choices t0=1834,2245 have margins 664724/262119, 34174/94809. At rank eight L=153,t0=2321 the margin is 308219/173420. This proves the asserted outsider bounds.

## 3. Exact vertex-cover lower bounds

Let J be a maximum independent subfamily, j=|J|=alpha+1-tau, p=j/N, with tau the minimum vertex cover of F. EKR excludes tau=0. The eigenvalues of KG(n,k) are (-1)^i C(n-k-i,k-i). With b3=C(n-k-3,k-3), the first harmonic squared mass u of the normalized indicator of J satisfies

    u >= max(0, ((d+b3)p^2-b3*p)/(b-b3)),

because the eigenvalue at harmonic 1 is -b and all remaining nonconstant eigenvalues are >=-b3. Let d_x count members containing coordinate x. The affine projection gives

    sum_x (d_x-kj/n)^2 = N^2 q u,  q=k(n-k)/(n(n-1)).

Together with sum d_x=kj and sum d_x^2<=kj max d_x this yields max d_x>=ceil(kj/n+N^2 q u/(kj)), using the displayed lower bound on u. Choose that star and put gamma=j-max d_x. At most tau other members of F can be outside the star, so gamma>=tmin-tau. The gamma outsiders of J have complements that are (n-1-k)-sets of the remaining n-1 points. Every (k-1)-subset in their union of lower shadows is absent from J inside the star. By Kruskal-Katona, the shadow size is at least B(gamma), the lower (k-1)-shadow of the colex initial segment of gamma (n-1-k)-sets. Therefore

    B(gamma)-gamma <= tau-1.

The exact replay evaluates the binomial representation of every gamma and excludes every integer in the interval given by the upper and lower diversity bounds for tau=1,...,1725 at rank seven and tau=1,...,2231 at rank eight. In particular this cover bound holds even if the maximum independent family itself is not a star.

## 4. Local separation lower envelope

In a uniform random permutation of the n points, call two disjoint sets separated if all elements of one precede all elements of the other. For each nontrivial component C let P(C) be the probability at least one of its edges is separated. The graph H of separated edges of C, with isolates removed, is connected whenever nonempty: for two oriented separated edges A<B and D<E, either A<E or D<B, since otherwise the interval inequalities for their endpoints contradict each other. That cross edge belongs to C. Also H is bipartite because three successive k-sets would require n>=3k. Its cycle rank beta is nonnegative. Pointwise,

    1_{H nonempty} = |V(H)|-|E(H)|+beta(H) >= |V(H)|-|E(H)|.

For a vertex of degree a, the probability of being incident with a separated edge is at least S_a/N, with the exact colex star cost

    S_a=2 sum_{r=k}^{n-k} C(n-r-1,k-1)
            B_{n-k-r}(a;n-k,n-2k)/C(n-k,r).

Here B_s(a;v,h) is the s-shadow size of a colex initial segment of a h-sets in a v-set. To derive the formula, condition on the last position of the center set: the suffix of r points is a uniform r-set of its complement. It contains some leaf iff its complement in the n-k points lies in the lower (n-k-r)-shadow of the complements of the leaves (which are h=n-2k sets). Kruskal-Katona minimizes every required shadow simultaneously in colex order. The reverse orientations have equal probability and are mutually exclusive since n<3k. S_1 is exactly N times the probability a single edge is separated.

For every connected component C with maximum degree r>=1,

    N P(C) >= max(S_r, sum_{v in C} S_deg(v) - e(C) S_1).            (1)

The first bound is the incident-edge event at a maximum-degree vertex; the second is the expected Euler inequality. **Using the first term jointly with the degree profile is essential for bicyclic and tricyclic components.** The previous rank-five forest method used the second term alone.

For a component of size m>=3, let l be the number of nonleaves. The degree surpluses (deg-1) at those l vertices are positive integers of sum z=m-2+2c, where c=e-m+1. At least one is r-1 and none exceeds r-1. Removing all leaves leaves l vertices and l-1+c edges, so triangle-freeness requires l-1+c<=floor(l^2/4). This filter avoids unrealizable concentrated cyclic profiles. Other necessary conditions used are r<m, 2e<=mr, e<=floor(m^2/4) and md-2e<M. A cover of C can be all nonleaves; alternatively a most-used ground coordinate gives an independent family of at least ceil(km/n) vertices; or a bipartition of a spanning tree gives a cover of size <=floor(m/2), to which at most one vertex per non-tree edge is added. Hence

    tau(C) <= min(l, m-ceil(km/n), floor(m/2)+c).

For m=2, tau=1 and P=S_1/N. For m>=3 the exact unbounded knapsack D_r(z,l) minimizes the sum of S_{p+1} over l positive integers p<=r-1 summing to z. It updates in increasing z as each allowed part p is added, so repetitions are permitted and all profiles are included. Force one part r-1 and use D_r(z-r+1,l-1) for the remainder. Then the second term of (1) is at least S_r+D_r(z-r+1,l-1)+(m-l-e)S_1. Each checked lower bound is the maximum of this and S_r.

The integer-scaled DP verifies the following linear envelopes for every relaxed admissible profile:

    (18,7), c<=3: N P(C) >= (2543/1000)m + (7/4)tau(C);
    (20,8), c=0:  N P(C) >= (12/5)m + (34/5)tau(C).

It checks 113665 and 531979 profiles including the edge case, with respective minimum local excesses 397/11000 and 72/55. All relaxations are one-sided: a nonrealizable degree sequence only decreases the cost and never removes a possible counterexample.

## 5. Global permutation packing

The events that distinct components contain separated edges are mutually exclusive: if A<B and D<E lie in distinct components, both A intersect E and D intersect B are nonempty, contradicting their relative order. Write I for the isolates. The event that the first k or last k points form an isolate has total probability 2I/N, disjoint from all component events and from each other.

For each pivot position p in {k+1,...,n-k}, add the event that there exist isolates U,V intersecting in exactly the pivot point, with U wholly within the first p positions and V within the last n-p+1 positions. A separated cut before p would have its left endpoint disjoint from V, and a cut at or after p its right endpoint disjoint from U, so these pivot events exclude all component events. Different pivots are incompatible (an earlier U and a later V would be disjoint); likewise the first/last-isolate events are incompatible with any pivot event. For each ordered isolate pair intersecting in one point, its probability of realizing a particular pivot is

    C(p-1,k-1) C(n-p,k-1) / D,  D=n*C(n-1,k-1)*C(n-k,k-1).

At most the numerator many ordered pairs realize the pivot in any permutation. Thus the total pivot probability is at least (n-2k) I a_1/D, where a_1 is the isolate average intersection-one count (zero contribution if I=0). This gives

    sum_C P(C) + 2I/N + (n-2k) I a_1/D <= 1.

The isolate family is intersecting, so a_0=0. Using the full (n,k) harmonic rows, the replay verifies nonnegative rational weights w_i and a rational lambda satisfying 1_{j=1}>=lambda+sum w_i H_i(j) on 1<=j<k. Therefore a_1>=max(0,lambda*(I-1)-sum w_i). The explicit certificates give lambda=3/52 and base=4368 at rank seven, and lambda=33/1235 and base=20748 at rank eight, i.e. a_1>=max(0,lambda*(I-base)).

Substitute the local envelope A m+B tau(C), use sum m=alpha+1-I and sum tau(C)=tau(F)>=tau0, and multiply by N. The necessary left side minus N is at least

    A*(alpha+1-I)+B*tau0+2I+N*(n-2k)*I*max(0,lambda*(I-base))/D-N.

The exact minimum over all integers 0<=I<=alpha is 196076697/1751750 at I=5989 for rank seven, and 36099/20 at I=22230 for rank eight. Both are positive. This contradiction proves the theorem.

## 6. Reproduction and frontier

Run [the standalone exact verifier](../sims/cycle-rank-frontier-agent26.py) using Python 3 standard library. The rational harmonic weights were proposed by a numerical LP, but every pointwise inequality and final sign is checked exactly, without any solver, floating-point arithmetic or numerical tolerance. Executed locally, Git blob d8ad3ccef9e5a6cd1f4f753ff3d25438f8244e4f, SHA-256 3f44c26749f11f9a5ab0c688b2cc9b179afb2bdbcc96af6e1d7ace1a83eef1eb; the remote blob was matched.

The open step is a lower bound for separation cost of general cyclic components, especially components of cycle rank >=4 at (18,7). Complete bicliques have high actual separation cost but the Euler lower bound can be weak or negative due to the discarded cycle-rank correction. Exploiting the nested-neighborhood separated graph, or a stronger joint cover/edge-retention inequality, is a distinct avenue. At (20,8) cycles must be treated; (15,6),(22,9) remain unaffected. The already reviewed asymptotic exact criterion and original count are unchanged.
