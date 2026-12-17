# Unrestricted half-dimension bound for MSTD configurations

Agent144, 2026-12-15. **Author-level partial theorem for Nathanson (2017), Problem 4**, not a complete solution or a new original verified count. The previous fiber and singleton-projection bounds are restricted to their respective constructions; this theorem applies to every finite MSTD configuration, with arbitrary additive relations.

## Theorem

Let A be a nonempty finite subset of a rational or real vector space, with k distinct points and affine dimension d. If |A+A|>|A-A|, then

    d <= floor(k/2).

More precisely, for ANY affine basis B of A, put b=d+1, C=A minus B, m=k-b. Define M as the number of unordered pairs of distinct C points x,y for which neither x-y belongs to B-B nor x+y belongs to B+B. Then

    |A-A|-|A+A| >= (k-1)(k-2)/2 - 2m^2 - 3m + M.    (1)

The bound is uniform in d and k, with no density, symmetric-core, projection, or general-position assumptions. Proof below is analytic; the finite checker is only a diagnostic.

## 1. Basis collision census

Apply the affine coordinate isomorphism taking B to the coordinate vectors e_1,...,e_b in the hyperplane of coordinate sum 1. This preserves cardinalities of sums and differences. All vector identities below are in these coordinates.

Use R,Q for sets of unordered pairs of distinct points x,y in C satisfying respectively x-y in B-B and x+y in B+B. Put I=|R intersect Q|, M=binom(m,2)-|R union Q|. Thus

    |R|+|Q|=binom(m,2)-M+I.

For a nonzero vector v let n_v be the number of cross representations x-e_i=v, x in C. There are bm cross representations and none is zero. Same-direction collision pairs are in bijection with R: if x-e_i=y-e_j and the reps differ, then x != y, and the ordered root e_i-e_j=x-y determines the indices uniquely. Hence sum_v binom(n_v,2)=|R|.

For each unoriented cross-difference class {v,-v}, let a=n_v, c=n_{-v}. Write L for bm minus the number of distinct unoriented cross-difference classes. This class contributes a+c-1 to L when nonempty. If one multiplicity is zero, this is at most binom(a,2)+binom(c,2). If both positive and at least one is >=3, the same bound holds because binom(t,2)-(t-1)>=1 for t>=3. Otherwise add at most one. Let J count classes with both multiplicities in {1,2}. Consequently L<=|R|+J.

Each of the J classes can be counted by giving each of its ac opposite representation pairs weight 1/(ac). Opposite reps satisfy x+y=e_i+e_j. If x!=y and x+y is a sum of two DISTINCT basis vectors, there are exactly two opposite-rep assignments (one for each assignment of the indices to x,y); if the basis indices coincide, exactly one. Call a Q edge thin if the indices are distinct and BOTH assignments belong to classes with multiplicities (1,1). Let T count thin edges. A thin edge contributes weight 2. Every other Q edge contributes <=3/2: in the distinct-index case one of the weights is <=1/2 or zero, and in the coincident-index case there is only one weight <=1. For x=y, an opposite pair requires a midpoint x=(e_i+e_j)/2 with i!=j, and there is exactly one unordered opposite pair, weight <=1. Let p count these midpoints in C. Thus

    J <= (3/2)|Q| + T/2 + p.                         (2)

The binom(b,2) unoriented nonzero basis differences are distinct. At most u cross classes coincide with one of them, where u is the number of cross reps x-e_i in B-B. Such x=e_i+e_s-e_t has t distinct from i,s (otherwise x is a basis point). It is integral, with one negative coordinate and at most two positive coordinates. The choice of i is a positive coordinate, hence at most two reps per x. If n_Z counts integral C points then u<=2n_Z.

Count only the basis and cross classes in A-A; the C-C classes not already counted can only improve this bound. For A+A, remove the |Q| formal unordered C-C pairs: each removed sum is already represented by a B-B SUM pair. Therefore

    |A-A| >= 1 + 2[binom(b,2)+bm-L-u],
    |A+A| <= k(k+1)/2 - |Q|.

Subtraction and (2) give, with base=(k-1)(k-2)/2,

    Delta := |A-A|-|A+A|
      >= base - m^2 + m - 2|R| - 2|Q| - T - 2p - 2u
       = base - 2m^2 + 2m + 2M - 2I - T - 2p - 2u.   (3)

## 2. The thin-path lemma

Write I_T for the number of thin edges also in R. We prove

    T <= M + m + I_T.                               (4)

At any vertex x, two distinct thin neighbors y,z have disjoint basis-label pairs: if x+y=e_i+e_j and x+z=e_i+e_l, the two distinct same-direction reps y-e_j=z-e_l=-(x-e_i) violate the singleton condition of thinness. Their difference y-z is therefore the difference of two disjoint basis pairs, not a root. In particular the endpoints of every length-two thin path are not R-adjacent.

Any two distinct non-R vertices y,z have at most one common Q neighbor. Indeed the two multisets of two basis indices for y+x and z+x must be disjoint, since a shared index would make y-z a root (or zero). The positive and negative parts of y-z then uniquely determine those multisets, and either sum determines x. This argument includes doubled basis indices.

Consider the simple graph with only thin edges not in R; it has E=T-I_T edges. Its number P of unordered length-two paths (a choice of center and two distinct neighbors) satisfies

    P = sum_x binom(deg(x),2) >= sum_x(deg(x)-1) = 2E-m.

Paths whose endpoints are not Q-adjacent contribute at most M, since their endpoints are also not R-adjacent and have at most one common Q neighbor. All remaining paths form triangles of Q. Each E-edge is not in R, hence has at most one common Q neighbor and lies in at most one such triangle. In that triangle it can be used as one of the two thin path edges at most twice. Counting the two edge incidences per path shows that triangle paths contribute at most E. Thus 2E-m<=P<=M+E, proving (4).

## 3. Exact simultaneous-edge charge

Let N be the set of vertices incident to an R intersect Q edge that have a negative coordinate, and n_N=|N|. Then

    2I + I_T <= 3n_N.                              (5)

For an edge of R intersect Q, orient x-y=e_s-e_t with s!=t and x+y=e_i+e_j. Then 2x=e_i+e_j+e_s-e_t. If x has a negative coordinate it is exactly -1/2 at t, with t absent from the positive multiset of size three. Otherwise 2x is nonnegative integral of sum two; since x is not a basis point it is a midpoint. Two midpoint vertices cannot differ by a root (coordinate differences have absolute value <=1/2). Thus every such edge meets N.

Classify the negative vertices by the multiplicities of their positive multiset.

Type A: all three positive indices distinct. The R intersect Q neighbors are exactly the other present negative vertices on the same four-element support, each with a different negative index. Indeed any such neighbor must be y=x-e_s+e_t for a positive index s; then the negative entry moves from t to s, and the two other positive indices remain. Conversely those swaps give the required root and basis sum. Thus the induced components are cliques of size h<=4, with no edges to the other type or to midpoints. If h>=3, every edge x,y is nonthin: with x negative at t, y negative at s, let the two shared positive indices be i,j. A third present vertex z is negative at i or j; rename so it is i. The distinct reps x-e_i=z-e_t coincide, and x-e_i participates in an opposite assignment of the edge x+y=e_i+e_j. This violates thinness. For h=1,2, twice the edge count plus the thin edge count is <=0 or 3, respectively, and for h=3,4 it is h(h-1)<=3h.

Type B: the positive multiset repeats an index. A negative x has at most two possible R intersect Q neighbors, one per distinct positive index s, and at most one is nonnegative (the repeated index must be subtracted). None of these edges is thin: when the chosen index s is a singleton of a 2+1 multiset the basis sum is doubled, not thin; when it is repeated and the basis sum has distinct indices, x-e_s=y-e_t is a same-direction collision involving an assignment at the edge's basis sum. The all-equal case has doubled basis sum. So there are no thin type B edges. Sum, over negative type B vertices, their edge degrees plus their number of nonnegative neighbors. It counts every edge of this type twice, and is <=3 per vertex. Together the two types prove (5).

The sets of integral C points, midpoints, and negative simultaneous-edge vertices are disjoint: the latter have a coordinate -1/2; midpoints have two coordinates +1/2. Therefore

    2I+I_T+2p+2u <= 3n_N+2p+4n_Z <= 4m.            (6)

Apply (4),(6) to (3):

    Delta >= base - 2m^2 + m + M -(2I+I_T+2p+2u)
           >= base - 2m^2 - 3m + M,

which proves (1).

## 4. Consequence for affine dimension and original counting

For an MSTD configuration Delta<0, so (k-1)(k-2)<4m^2+6m. Let r=k-2m=2d+2-k. The exact identity

    (k-1)(k-2) - 4m^2 - 6m = (r-3)(k+2m)+2

shows r<=2, since k>=1 and m>=0. Hence 2d<=k.

This also gives the uniform bound on the Freiman dimension exponent D(k) from A120's P4 asymptotic counting theorem. For clarity, for any fixed ordered k-point integer MSTD pattern take Q^k modulo the linear span of all exact true pair-sum relations e_i+e_j-e_s-e_t. The images of e_i are distinct and have exactly the original sum equalities: the evaluation map to the original integer coordinates factors through this quotient, so no false relation can appear. Difference equalities are equivalent to sum equalities, hence the quotient configuration is MSTD. The sum-of-coordinates functional descends and equals one on these points. Their affine dimension equals k-rank(relations)-1, which is the number of free coordinates in the pattern after fixing the minimum to zero. It is at most floor(k/2). There are finitely many exact patterns for fixed k; each normalized integer realization in [0,n] is determined by that many selected coordinates and hence has O_k(n^floor(k/2)) possibilities. This elementary argument yields

    H(k,n) = O_k(n^floor(k/2)),  D(k)<=floor(k/2),

without requiring any asymptotic coefficient theorem. In combination with the existing all-cardinality construction, k/5-O(sqrt(k))<=D(k)<=floor(k/2) for sufficiently large k. Neither bound determines D(k) exactly in general.

## 5. Evidence and status

Primary source: Nathanson, Problems in additive number theory V: Affinely inequivalent MSTD sets, NWEJM 3 (2017), Problem 4, p.132, https://arxiv.org/abs/1609.01700. The exact question asks about the fixed-cardinality counting function. The prior dossier contains the precise asymptotic theorem and the lower construction. The new argument builds on the relation-pattern viewpoint, not on any special fiber assumption. A scoped search for Freiman dimension bounds for MSTD sets found Nathanson's work on Freiman isomorphisms and general high-dimensional difference-set estimates (e.g. Mudgal, arXiv:2110.11300, and Conlon-Lim), but no matching uniform half-dimension bound; external priority is NOT certified. Independent proof-level review requested.

The standard-library Python checker ../sims/check_affine_half144.py computes all quantities literally, including thin assignments and exact sum/difference cardinalities. Local replay passed 13,681 exact configurations, including a literal Conway MSTD positive control, all bounded three-basis half-integral configurations through five extras, four-vertex clique decorations, and seeded mixed-denominator cases. These are regression checks, not premises of the all-dimensional proof. No claim of full Lean formalization, complete P4 resolution, or a new verified original count.
