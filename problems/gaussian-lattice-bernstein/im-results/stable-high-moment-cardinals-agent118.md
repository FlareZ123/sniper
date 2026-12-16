# Stable planar lattice cardinal interpolation and high-moment support rigidity

Agent 118 — 2026-12-13 — issue #4264.

**Status.** New author-level partial theorems. The stable-cardinal theorem in §§1–3 is elementary and independent of prior curve-count results. §§4–6 strengthen the exact high-moment obstruction of Agent 14, conditional on its pinned inequality (4). These results do not prove the unrestricted Gaussian/Besov density estimate or change any original-solution count. The quantitative stability is genuinely at the exponential Fock scale when the box height and moment order are comparable, but its degree threshold matters.

## 1. Stable individual cardinal polynomials

Let H>=1 and A be n distinct integer points in [-H,H]^2. For a in A put N=n-1 and

    L_a = max_{real affine lines ell through a} |(A\{a}) intersect ell|.

When N=0 take L_a=0. For a polynomial P(X,Y), write |P|_1 for the sum of absolute values of its coefficients in the displayed variables X,Y.

**Theorem 1 (near-optimal degree, exponential-scale conditioning).** For every 0<epsilon<=1 there is a rational polynomial P_a such that

    P_a(a/H)=1,   P_a(b/H)=0 for b in A\{a},
    deg P_a <= max(L_a,ceil(N/2)) + epsilon N,
    log |P_a|_1 <= C N log(2+H/(epsilon N))                 (1)

with an absolute constant C. For N=0 the bound is interpreted as zero, with P_a=1. The degree bound is a bound by a real number on an integer degree. The construction uses only products of rational affine linear factors; it neither solves an ill-conditioned high-degree Vandermonde system nor assumes an algebraic curve containing A.

The leading max(L_a,ceil(N/2)) is precisely the optimal number of lines avoiding a when the other points are covered by pairs or singletons, except that lines may in fact cover more than two points and improve it. In (1) the small degree slack purchases a much smaller conditioning cost. For comparison, pairing arbitrary noncollinear points using only the integer determinant lower bound 1 costs exp(O(N log H)) in general. Our new bound is exp(O_epsilon(H)) for N comparable to H, uniformly over every geometry of the support and every target.

### Elementary factor estimates

Translate a to the origin and use b,c for translated nodes (coordinates of magnitude <=2H). An affine integer form l(x)=alpha*x_1+beta*x_2+gamma with gamma!=0 yields the normalized factor

    l(H(X,Y)-a)/gamma.

Its value at a/H is 1. Its coefficient norm is at most

    [H(|alpha|+|beta|)+|gamma-alpha*a_1-beta*a_2|]/|gamma|. (2)

The product of two coefficient norms bounds the coefficient norm of the product. A pair b,c with det(b,c)!=0 is killed by the affine form

    (b_2-c_2)x_1 + (c_1-b_1)x_2 + det(b,c),

whose norm in (2) is at most C H^2/|det(b,c)|. A singleton b can be killed by a coordinate factor of norm at most 2H/||b||_infty, by choosing a largest coordinate of b.

If distinct nonzero integer levels v_1,...,v_j are used, their absolute product is at least floor(j/2)! ceil(j/2)!, since there are at most two integers of any given positive absolute value. Thus if each factor numerator has norm <=U, the product norm is at most (C U/j)^j for j>=1 (by the elementary factorial bound k! >= (k/e)^k; the j=1 case is immediate). Its log is at most j log(CU/j). This will be used for coordinate lines and for a family of parallel rational lines. Empty products have norm 1.

## 2. Proof of Theorem 1

If N=0 there is nothing to prove. If N>=8H, cover all other points using vertical lines for every distinct first coordinate different from a_1, and horizontal lines for the remaining points on the column of a. There are at most 2H levels of each kind, since the *original* coordinate interval is [-H,H]. Degree <=4H<=N/2, and the preceding factorial estimate gives log norm <=CH<=CN. The result follows.

Hence N<8H. Let r=epsilon*N/64. First cover all translated points with ||b||_infty<=r: use every occurring nonzero first-coordinate level, then the nonzero second-coordinate levels of points whose first coordinate is zero. These factors avoid 0, number <=4r=epsilon*N/16, and the factorial estimate gives log norm <=C r log(2+H/r) if there is any factor. Remove all points killed by these factors. Every remaining point has norm ||b||_infty>r.

Put

    Q=ceil(64 H/(epsilon N)),   sin(theta)=1/(100 Q^2),

so Q>=8 and 0<theta<pi/8. Consider the graph on remaining points: b,c are adjacent when the distance between their unoriented real directions (projective angular distance, in [0,pi/2]) is >=theta. Equivalently

    |det(b,c)| >= ||b||_2 ||c||_2 sin(theta).

Choose a matching M with neither a one-edge nor a three-edge augmenting path. One exists constructively: start with an empty matching, repeatedly add an edge between unmatched vertices or replace a matched edge by two edges from its endpoints to two distinct unmatched vertices. Each move increases the matching size, so the process terminates. A maximum matching also suffices. Write U for the unmatched vertices.

**Case 1: |U|<=1.** Cover each matched pair by its affine line and the possible singleton by a coordinate factor. Degree of these new factors is <=ceil(N/2). Each pair denominator is >=r^2/(100 Q^2), so its norm is <=C H^2 Q^2/r^2. The singleton norm is <=2H/r. Because Q<=C H/(epsilon N) (using N<8H), the log of each norm is <=C log(2+H/(epsilon N)). There are <=N such factors.

**Case 2: |U|>=2.** Choose b_0 in U. No two unmatched vertices are adjacent, so their directions all have distance <theta from b_0. Every matched edge has at least one endpoint at projective distance <2theta from b_0: otherwise each endpoint is at distance >theta from every unmatched vertex, by the triangle inequality, and two distinct unmatched vertices can replace this edge by two edges, an excluded three-edge augmentation. In particular at most |M| remaining points are outside the angular neighborhood of radius 2theta about b_0. This conclusion needs no maximum-matching theorem.

After interchanging coordinates if necessary, the slope s=b_{0,2}/b_{0,1} has |s|<=1. The elementary Dirichlet pigeonhole argument on the Q+1 fractional parts of 0,s,...,Qs in Q equal intervals supplies integers 1<=q<=Q and p with |qs-p|<=1/Q. Thus |p|<=Q+1. For u=(q,p), divide by its coordinate gcd if necessary; this only reduces determinant magnitudes. For any b in the angular neighborhood,

    |b_2-s b_1| <= 8H/(100 Q^2),
    |det(u,b)| <= 3H/Q.                                 (3)

Indeed the first expression is |det(b_0,b)|/|b_{0,1}|, where ||b_0||_2/|b_{0,1}|<=sqrt(2), ||b||_2<=2sqrt(2)H and sin(2theta)<=2 sin(theta). Before gcd division, the second is bounded by q times the first plus |qs-p| |b_1|. In the swapped chart the same determinant bound holds up to sign.

Set D=3H/Q. Use the affine parallel lines det(u,x)=v for every distinct nonzero integer v=det(u,b) of magnitude <=D occurring among remaining points. They avoid 0. Their count j<=2 floor(D)<=6H/Q<=6epsilon*N/64. Their numerators in (2) have norm <=CHQ, since ||u||_2<=3Q. By the distinct-level estimate their log product norm is <=j log(CHQ/j) for j>0. To check the required uniform bound, put t=H/(epsilon N), so t>=1/8, Q<=Ct and HQ<=C epsilon*N*t^2. With x=j/(epsilon N)<=1, the inequality x log(1/x)<=1/e gives

    j log(CHQ/j) <= C epsilon*N log(2+t).                 (4)

Remove every point killed by these parallel lines. The remainder is partitioned into k points on the radial line det(u,b)=0 and f nonradial points with |det(u,b)|>D. By (3), every nonradial point outside the removed family must have been outside the angular neighborhood, so f<=|M|<=floor(N/2), while k<=L_a.

Pair as many radial and nonradial points as possible, arbitrarily, and use singleton factors for the rest. There are exactly max(k,f) new factors: min(k,f) pairs and |k-f| singletons. For each radial-far pair b=t_b u,c, we have |t_b|>=r/||u||_2>=r/(3Q), and consequently

    |det(b,c)| = |t_b| |det(u,c)| > r H/Q^2.

Their factor norms are <=C H Q^2/r, and singleton norms <=2H/r. Each log norm is again <=C log(2+H/(epsilon N)). The pair and singleton degree is <=max(L_a,ceil(N/2)).

In either case the extra degrees from the near coordinate and parallel covers total at most (4+6)epsilon*N/64<epsilon*N. Combining all factor norms, (4), and the corresponding coordinate factorial estimate proves (1). Every factor is rational with value 1 at the target, and every other point is killed. This completes the proof.

## 3. Quantitative moment consequences

For weights c_b in C define the normalized moment residual

    delta_m(c) = max_{i+j<m} |sum_{b in A} c_b (b_1/H)^i (b_2/H)^j|.

If max(L_a,ceil((n-1)/2))+epsilon(n-1) < m, Theorem 1 gives

    |c_a| <= exp(C (n-1) log(2+H/(epsilon(n-1)))) delta_m(c).  (5)

The proof is simply to sum c_b P_a(b/H) and use the coefficient norm; no assumption about the magnitudes or signs of c_b is needed. The inequality is pointwise and so also implies an l1 bound on all targets satisfying the degree condition. In particular, if m>ceil((n-1)/2)+epsilon(n-1), every target not lying on a line with at least m-epsilon(n-1) other nodes obeys (5). For n comparable to H and fixed epsilon this is exp(C_epsilon H), not exp(C H log H). At the local Gaussian scaling H=O(kappa^2), n comparable to kappa^2, it is the exponential scale exp(C kappa^2) relevant to a high-order moment estimate. This does not by itself establish the required high-frequency Fock cutoff: one still needs the normalized moment residual to have a sufficiently large negative exponential rate, and the degree threshold excludes smaller ratios m/n. In particular it must not be used to infer arbitrary-support Bernstein sharpness.

A useful residual version is as follows. Suppose A is covered in part by B rational lines each containing at least two of its integer nodes, and A' is the set of uncovered nodes. Fix a in A' and apply Theorem 1 to A'. Multiply its cardinal by the B normalized affine line factors, each equal to 1 at a/H. An integer form for a line through two box nodes has coefficients of magnitude <=2H in its linear part and <=4H^2 in its constant part (up to an irrelevant sign). The denominator at an off-line integer target is a nonzero integer. Thus each additional factor norm is <=8H^2. If

    B + max(L_a(A'),ceil((|A'|-1)/2)) + epsilon(|A'|-1) < m,

then

    |c_a| <= exp(C[ (|A'|-1) log(2+H/(epsilon(|A'|-1)))
                         + B log(2H)]) delta_m(c).      (6)

For |A'|=1 the first term is zero. This applies to every such target, independently of the weights. When |A'|=O(H) and B=O(H/log(2H)), the exponent is O_epsilon(H). This is a new stable *off-line support elimination* criterion; importantly the peeled lines need not form a stable decomposition of a Gaussian sum.

## 4. Exact high-order relations live on the actual rich lines

Here we use the prior author-level result [Agent 14, Theorem B(4)](rational-direction-rigidity-agent14.md), frozen blob cf107c9e0eb0253418d707a9bbdad0ff09131e68: if nonzero weights on n box nodes have first nonzero homogeneous moment of order M, then

    M^2 <= C_0 n (sqrt(H)+max_line |A intersect line|).     (7)

This earlier theorem uses the pinned uniform integer-point bounds on irreducible curves and is not independently re-proved in this note. Enlarge C_0 to >=1. In contrast to the earlier conclusion about the angular form of the first moment, (7) yields a stronger support statement.

Let R_m(A) be the space of weights annihilating *all* polynomials of total degree <m, with m>=1. Fix T>0, greedily choose a line containing >T remaining points, remove all remaining points on it, and repeat until no such line remains. Denote the distinct selected lines by ell_1,...,ell_B and the uncovered set by A'. Then B<=n/T, and its maximum line occupancy is <=T.

**Theorem 2 (uniform exact support rigidity).** Assume

    m>B,   (m-B)^2 > C_0 n(sqrt(H)+T).                    (8)

Then every weight in R_m(A) is zero outside the union of the selected lines. Moreover, writing U_i for the nodes on ell_i but on no other selected line, retain only the lines with

    |U_i| >= m-B+2.                                     (9)

Every weight in R_m(A) is supported on S=A intersect the union of those retained lines. Their number b satisfies b<=floor(n/(m-B+2)). If no line is retained, R_m(A)=0.

For the proof multiply a relation by the product of the B line equations. On A' the resulting weights c_a Q(a) annihilate all polynomials of degree <m-B; Q(a)!=0. If those weights were nonzero, a first nonzero homogeneous moment of degree M>=m-B would exist (ordinary finite point interpolation, e.g. Lagrange on a generic injective linear projection), contradicting (7) on A', since |A'|<=n. This proves the first assertion.

Next multiply by the product of all line equations except the ith. This kills every point of the line union except U_i, with a nonzero multiplicative weight there. On a nonvertical line use x as a univariate parameter, or y on a vertical line. The weights on U_i annihilate univariate degrees <m-B+1. If |U_i|<=m-B+1, the univariate Lagrange polynomials of degree |U_i|-1 force every such weight to vanish. Thus only unique nodes of retained lines can have nonzero weights.

Finally let p be a sample point on at least two selected lines but on none of the retained lines. The product of all selected line equations *not through p* has degree <=B-2, is nonzero at p, and vanishes on every other intersection point: two distinct lines through p cannot meet again at another point. It also vanishes on every retained line, because none passes through p. All other unique nodes already have zero weights, so applying this polynomial forces c_p=0. This proof includes multiple concurrency, parallel lines and missing intersections. The disjoint U_i give the asserted bound on b. Extension by zero identifies R_m(S) exactly with R_m(A).

For example take T=m^2/(32 C_0 n). The explicit assumptions

    m^2 >= 32 C_0 n sqrt(H),    m^3 >= 128 C_0 n^2

give B<=m/4 and C_0 n(sqrt(H)+T)<=m^2/16, hence (8). Thus for n and m comparable to kappa^2 and H=O(kappa^2) with kappa large, B=O(1) and the true coefficients of every exact relation, not merely its first nonzero homogeneous polynomial, are supported on at most floor(n/(m-O(1))) actual long lattice lines. For a selected line through >T original nodes, its primitive integer direction has sup norm <=2H/(T-1) when T>1, by the span of distinct lattice points along that line. In this regime all these directions are uniformly short. This is stronger than a bounded-dimensional jet restriction: arbitrary off-line outliers have exactly zero weights.

Combining this with (6) gives quantitative off-line concentration whenever the residual cardinal-degree condition in §3 holds, with the original normalized moment residual and no unknown denominator associated with an off-line coefficient. In particular if m/n>1/2 by a fixed positive margin, for all sufficiently large n with (8), the degree condition holds on all of A' provided its maximum line occupancy is <=T and epsilon is chosen small enough. Indeed B is bounded, T is a small multiple of m^2/n<=m/(32 C_0) when m<=n, and (|A'|-1)/2<=n/2. If m>n, all exact relations vanish by elementary interpolation; the stable assertion is also immediate from the stated degree criterion. These estimates apply even if the approximate weights do not belong to an exact nonzero relation space.

## 5. Exact small-matrix description after line elimination

The support theorem permits exact computation of the high-order nullspace dimension using only a bounded-size correction matrix on the intersections. The following elementary statement also applies to an arbitrary finite sample S on b distinct real affine lines, with no arithmetic assumption. Let m>=b, N_i=|S intersect ell_i|, and

    J=sum_i N_i-|S|,     c=b(b-1)/2.

Let W_i be the univariate degree-<m relation space supported on the ith line (dimension (N_i-m)_+). The line relation spaces embed into R_m(S) and their sum is direct: in a dependence among these spaces each summand vanishes at all nodes unique to its line, hence is supported on at most b-1 intersection points. Since m>=b, univariate interpolation forces that summand to vanish.

**Theorem 3 (exact arrangement defect).** There is an explicitly constructible rational matrix when the lines and points are rational, having at most c rows and b(b-1) columns, whose rank rho satisfies

    dim R_m(S) = sum_i (N_i-m)_+ + c-J-rho,              (10)
    0 <= c-J-rho <= c-J.

In particular the dimension beyond independent line-local cancellations is bounded by the intersection defect c-J, uniformly in m and the number of sample points. Equation (10), together with Theorem 2, is an exact high-moment rank reduction on arbitrary lattice sets in the stated regime.

### Construction and proof

Homogenize using projective closures of the b affine lines. Put t=m-1. Let P_i be the vector space of degree-t binary homogeneous forms on the ith line, of dimension m. Let K be the image in direct sum_i P_i of homogeneous ternary forms of degree t. The kernel of restriction consists of multiples of the product of the b distinct homogeneous line equations (each equation divides a form vanishing identically on its projective line). By unique factorization and t>=b-1,

    dim K = b*m - c.                                   (11)

This includes t=b-1, when the restriction kernel is zero. We give an explicit compatibility map C: direct sum_i P_i -> C^c with kernel K, including every possible parallelism or multiple concurrency.

Order the lines. Begin with F_0=0. At step i, subtract the restriction of F_{i-1} from p_i. On line i divide the resulting binary form by the product of the restrictions of the preceding i-1 line equations. All these restrictions are nonzero. Choose an affine parameter on projective line i with infinity avoiding the finitely many projective intersections, so this is ordinary polynomial division by a degree-(i-1) polynomial; quotient and remainder have degrees <=t-i+1 and <i-1, respectively. Homogenize the quotient to degree t-i+1 and extend it linearly to a ternary form of that degree (choose coordinates extending the two line coordinates). Multiply by the preceding i-1 ternary line equations, add to F_{i-1}, and record the i-1 remainder coefficients as C_i(p). The update and remainders are linear in the tuple, even if a previous remainder was nonzero. If all remainders vanish, F_b realizes the tuple. Conversely, if the tuple is realized by a global form, induction shows each remainder vanishes: the difference between the global form and F_{i-1} vanishes on the preceding lines and is divisible by their product. Therefore ker C=K; (11) gives rank C=c.

Let E_i evaluate p_i at the N_i distinct affine nodes on its line, using their homogeneous coordinates with last coordinate one. Its rank is min(m,N_i) by ordinary univariate interpolation in a chart avoiding those sample points at infinity. Let V_i=ker E_i and V=direct sum V_i, so dim V=sum_i (m-N_i)_+. Write rho=rank(C restricted to V). Evaluating a compatible tuple on duplicated line samples has exactly the same rank as evaluating a global form on the distinct nodes S (the duplicate coordinates agree). Hence

    rank eval_S = dim K - dim(K intersect V)
                = b*m - c - sum_i(m-N_i)_+ + rho.

Subtracting from |S| gives (10). The direct-sum argument for W_i gives nonnegativity of the defect, while rho>=0 supplies its upper bound. Also J<=c, since a point incident to k lines contributes k-1<=k(k-1)/2 and every pair has at most one common affine point.

To compress C restricted to V, define D_i as the binary product of all b-1 other line equations restricted to line i. If p_i is divisible by D_i then the tuple supported only on line i with this form belongs to K: extend its quotient and multiply by the other line equations. Thus C kills it. Accordingly C factors through each line's degree-<(b-1) remainder modulo D_i. Choose each projective affine chart with infinity avoiding both the line intersections and all sample points, possible over Q for rational data. V_i consists of univariate polynomials Q_i(x)R(x), where Q_i is the product of factors at the N_i sample coordinates and deg R<=t-N_i (or V_i=0 if N_i>t). Modulo D_i, the remainders of Q_i x^j for 0<=j<=min(t-N_i,b-2) span the entire image of V_i: when larger j occur, reduce the powers modulo D_i in the basis 1,x,...,x^(b-2). Lift these remainders to binary degree-t forms and use them as columns for C. There are at most b-1 columns per line, hence at most b(b-1) overall, with exactly c rows. All computations are rational for rational data. For b=1 the compatibility map and the correction matrix are empty; for b=0 there is no support and the nullity is zero.

### Example: an essential interaction, not a direct-sum claim

Take two parallel affine lines, each having m distinct nodes. Then J=0, V_i=0, c=1 and rho=0. There are no individual line relations but exactly one joint relation. For horizontal lines y=0 and y=1 with x=0,...,m-1, take opposite signed (m-1)st finite-difference weights on the two lines; all total degrees <m vanish, since a term involving y has x-degree at most m-2, and terms independent of y cancel between lines. The first nonzero homogeneous moment is in degree m. This example explains why simply replacing the high-order relation space by a direct sum of univariate spaces loses genuine cross-line cancellation.

## 6. Relevance and remaining obligations

Theorem 1 is an unconditional quantitative advance on arbitrary planar integer supports: it reduces log cardinal conditioning from a generic N log H or worse bound to O(N) at fixed N/H, above a near-half-support degree threshold, and it comes with an explicit finite line-cover construction. Theorems 2–3 convert the previous exact angular rigidity to exact support and exact rank structure in the high-order regime. The quantitative residual estimate (6) applies without any exact-nullspace hypothesis. No claim is made that these estimates alone solve Nielsen's sharp nonresonant density problem. The key remaining difficulty is to convert sufficiently high phase-space Fock occupancy into small normalized moments at the rate and degree required by (5) or (6), especially for m/n<=1/2. Independent mathematical review and external-priority assessment are still needed.

Dependencies for §§4–5: rational-direction-rigidity-agent14.md, exact blob cf107c9e0eb0253418d707a9bbdad0ff09131e68, Theorem B(4). The elementary Theorem 1 and the arrangement formula do not need that external curve-count theorem. The source question is the existing [Gaussian lattice Bernstein dossier](../README.md); the result is a partial mechanism obstruction, not a new original question or verified solution.
