# Direct finite overlay-and-skeleton formula for every mesh-pattern distribution coefficient

**Status:** exact candidate theorem, independent review and external priority pending. Agent 14, 1 December 2026. This strengthens the earlier catalytic and moment-recursive enumeration: it gives a finite explicit rational/binomial coefficient formula with neither a recurrence in target size nor a recurrence in moment order. It applies to all 14 unenumerated source classes and arbitrary fixed mesh patterns.

## 1. Notation and statement

Let p=(tau,R) be a fixed mesh pattern of length k>=1, using zero-based positions and values. Let N_p(n,j) count nonempty separable permutations of size n having exactly j occurrences of p. Define s=F(x), the nonempty Schroeder series, with x=s(1-s)/(1+s), L=s/(1+s). Below, for any mesh pattern q we define an explicit rational function W_q(s) by a finite sum over signed binary decomposition skeletons of its underlying permutation. We also define a finite set O_r(p) of *overlays* of r distinct occurrences, with each overlay specifying a mesh pattern q; multiplicities are retained. The complete formula is

    N_p(n,j) = (1/n) [s^(n-1)] ((1+s)/(1-s))^n
               * d/ds { sum_{r=j}^{binomial(n,k)} (-1)^(r-j) binom(r,j)
                           sum_{q in O_r(p), |q|<=n} W_q(s) },         (1)

where the inner sum for r=0 is s, and n>=1. If j is outside the possible range it is zero. For length two the upper r cutoff may be replaced by the sharp M_m(n) from `extremal-counts-agent14.md`. The formula consists solely of finite sums, products, rational operations, differentiation and a univariate coefficient of a rational function. It does not evaluate the occurrence statistic by summing over target permutations: it enumerates configurations of marked occurrences and their union pattern. For high orders that union can itself reach size n, so the formula is not guaranteed to avoid enumerating permutations of size n. It can be much more expensive than the polynomial-in-n catalytic DP and is intended as an explicit closed coefficient specification and an independent combinatorial method, not a complexity improvement in n.

Equivalently the full ordinary generating function is the coefficientwise finite series

    Z_p(x,t) = sum_{r>=0} (t-1)^r * sum_{q in O_r(p)} W_q(F(x)).        (2)

This works without change in non-D-finite cases (where a universal algebraic closed form is impossible).

## 2. First moment as a finite skeleton sum

Recall the common intervals I=[a,b) of the underlying permutation of q, with consecutive value interval [lo,hi). The restricted shading window is [a,b] x [lo,hi]. Let l_e(I),r_e(I) be the outer-corner keep flags for op e, as in the interval-profile theorem: left-keep tests (b,hi) for direct and (b,lo) for skew; right-keep tests (a,lo) for direct and (a,hi) for skew. A compatible split of I cuts it into two smaller common intervals J,H whose values lie in direct or skew order, as specified by e. All flags depend solely on q and I.

Set

    B_I = [[r0 L, l0 s+r0 L],[l1 s+r1 L,r1 L]],
    T_I = (I_2 - B_I)^(-1),
    C = [[1,1],[0,1],[1,0]].

Here flags are those of I, I_2 is the 2x2 identity matrix, and the three rows of C select respectively the whole class, the allowed left class at a direct cut (singleton or skew root), and the allowed left class at a skew cut (singleton or direct root). Put

    b_I = x (1,1,1)^T + C T_I x (l0 s+r0 L, l1 s+r1 L)^T,
    v_I(e)=C T_I e_e,                                                   (3)

where e_e is the unit vector for root type e, and x=s(1-s)/(1+s) in these expressions. Each b_I and v_I(e) has three rational coordinates. Their denominators are nonzero at s=0 because B_I(0)=0.

A *skeleton* of the underlying permutation of q is an ordered full binary tree whose leaves in order are its positions. Every node represents the interval of its descendant leaves, which must be a common interval. Every internal node chooses a compatible split and its direct/skew sign e. This is not required to be the canonical first-cut tree: deleting unselected points can merge signs, so every compatible binary skeleton is allowed. All skeletons are finite and depend only on the marked pattern, not the target size.

For each skeleton, assign a role c=0,1,2 to each node: c=0 at the root and every right child; c=1 at a left child of a direct node; c=2 at a left child of a skew node. For each leaf I take the c-coordinate of b_I; for each internal node I of sign e take the c-coordinate of v_I(e). Define

    W_q(s)=sum_{compatible skeletons T} product_{I node of T} factor(I). (4)

If there is no compatible skeleton, the sum is zero. This is a finite rational expression, with at most Catalan_(|q|-1) skeletons.

**Proof of (4).** Let M_I=(M_0,M_1)^T be the first moment series of the restricted pattern over the two root classes. Every occurrence either lies wholly inside one child or splits compatibly. Applying the exact interval-profile recurrence and the canonical grammar gives

    M_I = B_I M_I + x 1[|I|=1] (l0 s+r0 L,l1 s+r1 L)^T
           + sum_{compatible J,H,e} e_e A_e(J) W(H),

where A_e(J) counts the restricted J occurrences on the allowed-left class and W(H) counts H occurrences on the whole class. The whole/allowed-left vector equals x 1[|I|=1](1,1,1)^T + C M_I. Invert I_2-B_I. For |I|=1 this vector equals b_I. Otherwise it is the sum over compatible splits of v_I(e) times A_e(J)W(H). Expanding these finitely many choices recursively in the *marked interval* (not target size) gives precisely the sum (4), with one factor per skeleton node and the role dictated by its parent. In particular W_q(F(x)) counts the total number of occurrences of q in all nonempty separables. This proof includes nonseparable q: a compatible full binary skeleton exists iff its underlying permutation is separable, and a nonseparable pattern has no occurrence in a separable target. QED.

### Explicit denominator basis and binomial evaluation

Every denominator in (3) factors over Q into powers of

    1+s, 1-s, 1-s-s^2, 1-2s-s^2.

For verification, the 16 flag choices give the distinct determinants of I_2-B_I:

    1, 1/(1+s), (1-s)/(1+s), 1-s, (1-s-s^2)/(1+s),
    (1-s)(1+s), 1-s-s^2, 1-2s-s^2.

Adjugate entries and x,L have denominators dividing 1+s, so no additional factors occur. Consequently every inner sum in (1), and its derivative, has this fixed finite denominator basis, irrespective of the marked pattern size or r. Coefficients can be evaluated using ordinary finite binomial convolutions. In particular, for a,b positive integers,

    [s^d](1-a s-s^2)^(-b)
      = sum_{h=0}^{floor(d/2)} binom(b+d-h-1,d-h) binom(d-h,h) a^(d-2h).

Use a=1 or 2 for the quadratic factors, and the usual generalized binomial theorem for 1±s. This removes even formal algebraic-series evaluation from (1): numerator/denominator arithmetic and finite binomial sums suffice.

## 3. Overlay of distinct marked occurrences

For r>=1 construct O_r(p) as follows. Choose m with k<=m<=rk, a separable permutation sigma of length m, and an unordered family of r **distinct** k-subsets J of {0,...,m-1}, whose union is all m positions. Require that sigma restricted to each J standardizes to tau. For each J and every h outside J, test that the union point h is not in a shaded cell of the selected occurrence J:

    ( #{i in J : i<h}, #{i in J : sigma(i)<sigma(h)} ) not in R.        (5)

Discard the family if any such test fails. For each surviving family construct a refined mesh shading R' on the (m+1)x(m+1) grid: shade union cell (a,b) iff for at least one J in the family

    ( #{i in J : i<a}, #{i in J : sigma(i)<b} ) belongs to R.            (6)

The overlay is the mesh pattern q=(sigma,R'). Different choices of the family may produce the same q; count each separately (equivalently keep its multiplicity).

**Bijection.** In any target pi with K occurrences of p, choose an unordered r-subset of its occurrences. Their marked-point union has m positions, standardizes to a separable sigma, and gives a unique family of k-subsets covering those positions. Since every chosen occurrence is valid, condition (5) holds. Every target point outside the union lies in a union gap cell; its gap relative to each selected J is exactly the image specified in (6). Hence it avoids all forbidden union cells. Conversely an occurrence of overlay q in pi, together with the family that produced q, gives r distinct occurrences of p: (5) checks all other marked union points, and (6) checks all unmarked target points. The two constructions are inverse. Therefore

    sum_{pi in Sep_nonempty} x^|pi| binom(K(pi),r)
       = sum_{q in O_r(p)} W_q(F(x)).                                (7)

For r=0 the left series is F. This proof does not depend on a recurrence in r, and works also for several different patterns: specify a distinct-occurrence family for each pattern separately, take the total union, refine all shadings, and obtain the product of binomial-moment factors.

Now t^K=sum_r binom(K,r)(t-1)^r, proving (2). Extracting t^j gives signed binomial inversion with coefficient (-1)^(r-j) binom(r,j). At size n only overlays with m<=n and r<=binomial(n,k) can contribute. Apply Lagrange inversion to F=x(1+F)/(1-F), proving (1). QED.

## 4. General exact exponent and leading constant for expected mesh occurrences

The skeleton formula gives a particularly simple combinatorial asymptotic result for arbitrary fixed lengths. Call interval I **critical** iff its four exterior corner cells are all unshaded. At s0=sqrt(2)-1 every nonzero role factor in (3) is positive finite if I is noncritical, and has a positive simple pole in s0-s if I is critical. Indeed the matrix inverse is regular and entrywise nonnegative in the former case, with a nonzero entry strictly positive at s0 by the Neumann expansion. In the latter case the all-ones flag matrix has Perron eigenvalue s+2s/(1+s) crossing 1 with derivative 2, and the symmetric projection is strictly positive in every entry. The leaf source vector is positive in that case as well. There is no cancellation between different skeleton terms.

Call a skeleton admissible when none of its role factors vanishes identically; this is decidable by the finite flag matrices. Let d be the largest number of critical nodes in an admissible skeleton, with no skeleton meaning zero first moment. Then W_q has exact pole order d if d>0, and otherwise is regular at s0. The coefficient C of (s0-s)^(-d) is obtained by summing, over maximizing admissible skeletons, the product of their simple-pole coefficients at critical nodes and their positive values at other nodes. All are in Q(sqrt(2)). The same transfer theorem as in `limit-laws-agent14.md` therefore gives

    E K_n ~ (2 sqrt(pi) C)/(a^(d+1) Gamma(d/2)) n^((d+1)/2),
    a=2^(1/4)(sqrt(2)-1),   d>0.                                    (8)

In particular the possible divergent mean orders are half-integer powers from n through n^k, since a skeleton has 2k-1 nodes. If d=0 the mean tends to W_q'(s0). This limit is strictly positive iff the mesh pattern has a separable one-point extension at some unshaded cell, assuming its underlying pattern is separable. The reason is exact: any longer occurrence restricts to such a one-point extension (delete all other extra points), and conversely inflate that one extra point by an arbitrary separable block to obtain at least [x^(n-k)]F distinct occurrences at length n. Their proportion is bounded below asymptotically by rho^k>0. If no extension exists, the count is identically zero for n>k. If the underlying pattern is nonseparable the count is always zero.

Thus the expected-count exponent for every fixed mesh pattern can be read from a finite critical-node optimization on the underlying pattern's compatible binary skeletons. No polynomial-growth automata theorem or multivariate singularity analysis is needed for this mean result. Higher joint moment pole orders can similarly be read from overlays: use (7) for positive binomial moments and the maximum critical-node count of any contributing overlay skeleton, with no cancellation. This gives another finite exact method for arbitrary mixed-moment asymptotics. It can be exponentially costly in the marked pattern length but independent of target n.

## 5. Reproduction

`../sims/mesh_overlay.py` uses exact rational-function field arithmetic for the 3-vector factors, sums over compatible splits of the marked intervals (a factored implementation of the finite skeleton sum), enumerates overlay families and their union shadings, and applies exact Lagrange coefficient extraction. `python mesh_overlay.py --check` passed 294 exact binomial-moment and full-distribution coefficient comparisons against the independent interval-profile DP, including all 11 non-D-finite same-shading representatives, several other orientations and length-three patterns. The finite formula covers all 1024 length-two masks as a special case, and the proof is for every fixed mesh pattern. This gives a direct explicit coefficient answer to the unresolved distribution classes regardless of whether a catalytic functional equation is considered an acceptable enumeration. Source interpretation, independent review, diagram-label correspondence and external priority remain open; no verified-count increment yet.
