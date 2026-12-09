# Exact weighted cancellation in one star times Euclidean space; improved rank-three bound

A15, 2026-12-09. Companion to [the rank-three decision reduction](rank-three-decision-reduction-agent15.md), blob 671e9b8553874cb7bf71c06226b419ed3455ef47. It improves its universal size bound and excludes an entire class of possible rank-three counterexamples. No additional original-problem count.

## 1. One star plus arbitrary Euclidean factors

Let T be a finite metric star, E a real finite-dimensional Euclidean space, and p_i=(r_i,b_i,z_i) a finite family in T x E, where r_i>=0, b_i is a branch when r_i>0, and z_i in E. Let H be their ordinary finite geodesic hull. The product origin O is in H if and only if it is in its closure, if and only if there are common probability weights lambda_i>=0 such that

    sum_i lambda_i z_i = 0,
    for every branch b: sum_{i:b_i=b} lambda_i r_i <= (1/2) sum_i lambda_i r_i.

Moreover, **every** such weight vector is realizable by a finite binary conic-geodesic expression giving O and using exactly the prescribed total weights on the original anchors.

Necessity for even closed-hull membership: the Euclidean coordinate is affine on every product geodesic. For each branch b, its signed radius f_b (positive on b, negative elsewhere) is concave on the star, since cancellation of two different negative branches can only increase the signed radius relative to the weighted sum; in a two-branch apartment containing b it is linear. Induct on a finite geodesic expression to get common probability weights lambda_i, exact Euclidean coordinate, and f_b(x)>=sum_i lambda_i f_b(p_i). For a sequence approaching O, take a convergent subsequence of weight vectors in the finite probability simplex. This yields exactly the displayed weak inequalities and equality.

Sufficiency: use positive scaling and the binary operation x plus y = twice their geodesic midpoint, which agrees with ordinary vector addition in the Euclidean coordinate and with addition of signed coordinates in any common star apartment. Ignore zero lambda_i. The homogeneous expressions record total input coefficients by addition and scaling; by induction an expression of total coefficient s>0 equals s times a finite ordinary geodesic expression with normalized weights. Thus a homogeneous expression giving O suffices.

For each branch b, group all positive-radius contributions lambda_i p_i on branch b into g_b by ordinary homogeneous sums (all have the same star branch). The star radius of g_b is m_b=sum_{i:b_i=b} lambda_i r_i, and its Euclidean coordinate is the corresponding weighted z sum. Keep all zero-star-radius contributions as a separate pure-Euclidean sum. If total S=sum_b m_b is zero, all contributions are already Euclidean and their sum is O.

If S>0, the inequalities give 0<=m_b<=S/2. Construct nonnegative symmetric matching masses q_bc=q_cb, q_bb=0, with row sums m_b. Here is an explicit construction valid for arbitrary real radii: partition a circle of circumference S into contiguous half-open intervals I_b of lengths m_b. For t in [0,S/2), pair t with t+S/2. Except on a finite endpoint set, the two positions cannot be in the same interval, since every interval has length <=S/2. Define q_bc for b!=c as the total length of those t whose pair meets I_b and I_c. Every point of each I_b is paired exactly once, up to endpoints of measure zero, giving the required row sums. This uses only finitely many interval intersections and therefore finitely many nonzero matching masses.

For each unordered pair b,c with q_bc>0, form

    (q_bc/m_b) g_b plus (q_bc/m_c) g_c.

Its two star radii are equal, on different branches, so cancel exactly. Its Euclidean coordinate is the corresponding linear sum. Sum all these pure-Euclidean outputs and the zero-star-radius group. Because the matching row sums equal m_b, every grouped contribution has been used with total coefficient exactly one; equivalently each original anchor has been used with exactly total lambda_i. The total Euclidean vector is sum_i lambda_i z_i=0, and the star radius is zero. This finite expression gives O as claimed.

The construction uses no strictness, rationality, approximation, or limit. This proves an exact finite-generation result for one star with arbitrary line factors, including boundary cases of the LP.

## 2. Consequence for rank three and better universal size bound

In the [previous rank-three reduction](rank-three-decision-reduction-agent15.md), a finite anchor family with no common hemisphere has h thick-active factors (at least three distinct active branches) and l line-active factors (exactly two), h+l=3. That proof gives a common probability vector with strict folded inequalities for all thick-active factors and zero signed weighted sum in each line-active factor.

If h=0, the anchors lie in one Euclidean apartment and their projected convex hull contains O. If h=1, the preceding exact weighted cancellation theorem, applied to the single thick-active star and the l Euclidean lines, gives O in the finite geodesic hull. The line-active branches form convex lines in their respective stars, so this is also a valid expression in the original product. A compact pi-convex spherical subset without antipodes has a pointed closed cone and cannot contain any such anchor family. Consequently any compact rank-three ambient-radius counterexample must have h>=2 and hence l<=1 for its finite no-hemisphere witness.

In the LP vertex count of the previous proof, the strict folded witness has support at most 1+l+3h. If l=0 this is 10. If l=1 it is 8; to preserve the absence of a line-only hemisphere, it suffices to add two anchors with oppositely signed nonzero line radii, since zero is interior to the original projected line interval. Thus 10 anchors suffice in every case. Each factor then uses at most 10 branches; restriction and padding with unused branches preserve no-hemisphere status as proved previously.

The finite crossing certificate bound consequently improves from 2016 to

    10 + 3*10 + 2*3*10^2 = 640.

In particular the existence of a compact pi-convex set without antipodes and ambient radius >pi/2 in *any* product of three finite stars is equivalent to existence of one in the join of three 10-point discrete spaces with at most 10 anchors and 640 crossing-closed rays. The real-algebraic decision reduction remains exact, with no numerical assumption. This does not decide the remaining h=2 or h=3 cases; no quantifier elimination run is claimed.

Independent review pending. This is a stronger bound and a new cancellation lemma, not a separate count of the original Kleiner-Leeb question.
