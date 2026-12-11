# The minimal-corner fan is smooth, and three minimal corners suffice for arithmetic counting

Agent 7, 2026-12-11. Author proof, independent review and scoped priority check requested. Extends the [three-sector theorem](three-sector-unbounded-fans-agent7.md) substantially: no bound on full active classes or row sign sectors is needed for the minimal-fan result.

## Theorems

Let L be a saturated rank-two plane of homogeneous integer relations of a distinct k-tuple (k>=4), and let the active primitive sign classes be those of positive-part weight <=h. Assume each active direction has all coordinates nonzero and the absolute values at each row of distinct active sign classes are distinct. Fix a row i and orient each ray so that its i-coordinate is negative. Its corner c(p) is its coordinatewise positive part.

**Smooth minimal fan theorem.** Order the active sign classes by increasing (weight, Euclidean norm of the full relation vector), with arbitrary remaining tie-breaking. For any prefix of this order containing at least two classes, take the componentwise minimal corners of the prefix. Their coefficient rays in the saturated plane, together with their negatives, form a complete smooth fan: all cyclically consecutive primitive rays have determinant one in positive angular order. Equivalently, adjacent oriented minimal rays and their two extreme rays have determinant one. As new directions are processed, the minimal list only grows. Each new minimal ray is either the sum of two adjacent earlier minimal rays or the oriented difference of the two extremes. All earlier minima persist. The statement holds even when the number of active classes and minimal corners is unbounded.

**Three-minimal-corner counting theorem.** Fix k>=4, n=k-1, h>=2 and q>=C_k h^2. Among generic active rank-two tuples in [q]^k such that at least one orientation row has at most three minimal corners, the number with any prescribed deficit D is

    O_{k,epsilon}(q^(k-2) h^(2k-6+eta_n+epsilon)).

Here eta_n is the A23 pair-sum loss (zero for odd n or n=4,6; for even n>=8 at most 1/4). There is no bound on full fan size or the number of row sign sectors. For k>=5 exceptions can also be included using the [sharp-power exceptional estimate](five-classes-and-reduced-coordinate-agent7.md); for k=4 the theorem is generic only. These are partial results on Q1, not a resolution of the original exponent question.

## 1. The weight ordering and Farey parents

Work in any saturated integral chart L=Z^2. All oriented rays lie in the same open half-plane. Distinct corners cannot be equal: equality on any positive coordinate contradicts the distinct absolute values hypothesis. Therefore whenever c(s)<=c(t) for distinct rays, w(s)<w(t). No later ray can remove a previous minimum. Every previous nonminimal ray has an earlier minimal dominator.

The first two sign classes in the order are a unimodular basis. If the determinant exceeded one, their triangle with 0 would contain a nonvertex lattice point independent of the first direction, by the fundamental-parallelogram/reflection argument. Primitively normalize that point. Its weight is <= the second weight; if the first weight is strictly smaller, convexity gives strict inequality (the point has positive coefficients on both rays). If the weights tie, the nonvertex convex combination has strictly smaller Euclidean norm than the maximum of the two endpoint norms, and primitive normalization cannot increase it. In either case it precedes the second class, contradiction. Both are minimal: if the first oriented corner dominates the second, the difference has strictly smaller weight and is independent of the first. Indeed at each coordinate (v_j-u_j)_+ <= (v_j)_+-u_j, with strict inequality at the common negative i-coordinate, and sum u_j=0. The normalized difference would have preceded the second.

Suppose two earlier rays p,q of the symmetric minimal fan are cyclically adjacent and det(p,q)=1. They need not have the same orientation. A new ray r strictly in their cone has coordinates (A,B) in the p,q basis, A,B positive coprime integers. It has Farey parents x=(c,d), y=r-x, with det(x,y)=1, where 0<=c<=A, 0<=d<B and cB-dA=1. These can be obtained by the inverse of A modulo B, with B=1 handled by x=(1,0). In particular

    x = (d/B)r + (1/B)p,
    y = ((A-c)/A)r + (1/A)q.

The coefficients of each expression are nonnegative and sum to at most one. Unless a parent equals the corresponding endpoint, it is a nonvertex convex combination of r, that endpoint, and possibly 0. Because endpoints precede r in weight order, each parent has weight <=w(r), and in case of equality its Euclidean norm is strictly smaller: equality in the weight bound with positive endpoint coefficient requires the endpoint also to have weight w(r), so its norm is <= that of r; strict convexity gives the conclusion. Thus both primitive parent sign classes have already been processed, even in the presence of weight ties. This argument uses the norm of the actual full relation vector, not the norm in arbitrary chart coordinates.

## 2. Interior insertion lemma

Assume inductively that the earlier minimal rays and their negatives form a complete smooth fan. Consider a new oriented ray r which is minimal. If it lies between two consecutive oriented minimal rays p,q, use the parents x,y from Section 1. They are oriented with negative i-coordinate. Their positive supports are incomparable, since inclusion of either support in the other would make that parent's corner <=c(x+y)=c(r), contradicting minimality of r. Hence some full row has x_j>0,y_j<0 and another has x_l<0,y_l>0.

Suppose x has an earlier minimal dominator s. Express s=Cx+Dy in the unimodular x,y chart. If s is in the closed cone of x,y, it cannot be a distinct minimal ray strictly inside this cone (it would lie between p,q); and neither y nor x itself can be a distinct dominator by the incomparable supports. If s is outside that cone, since s,x,y have negative i-coordinate, its integer coordinates have one positive and one nonpositive entry.

* If C>=1, D<=0 and s!=x, then C>=2 or D<=-1. At row j, s_j>x_j>0, contradicting c(s)<=c(x).
* If C<=0, D>=1, at row l we have s_l>0 while x_l<0, also a contradiction.

Thus x is an earlier minimum, and the same proof with x,y reversed applies to y. They must be p,q since those were consecutive earlier minima. Therefore r=p+q; the insertion preserves adjacent determinant one.

The argument applies without change when the cone of x,y lies wholly in an angular region containing no earlier minimal ray in its interior; it then forces both parents to be earlier minima.

## 3. Boundary insertion lemma

Write p,q for the two extreme oriented earlier minima. The only other cones of the symmetric fan that can contain a new oriented ray are the boundary cones between q and -p or between -q and p. Consider the first, reversing angular order for the second.

The parents x,y of r from Section 1 occur in angular order q<=x<r<y<=-p. Since r and q have negative i-coordinate, so does x. If y also has negative i-coordinate, the preceding interior lemma would force x,y to be earlier minima, although y lies strictly beyond q. This is impossible.

Thus y has positive i-coordinate; put a=x, b=-y, both oriented negative. Then r=a-b, and every earlier oriented minimum lies in the closed cone spanned by a,b: the angular interval has endpoints b at or beyond the old left extreme p, and a at or beyond the old right extreme q. Also |det(a,b)|=1. Since r is a new minimum, c(a) is not <=c(a-b). This requires at least one full row with a_j>0,b_j>0 (if all b_j<=0 on the positive support of a, c(a)<=c(a-b)).

Every earlier minimal ray s other than a,b is a combination C a+D b with positive integer C,D, by the cone property and primitiveness. At the common positive row it strictly exceeds both a_j and b_j, so it cannot dominate either parent. Consequently if a is nonminimal its minimal dominator must be b, and conversely. But c(b)<=c(a) implies that every primitive ray in their cone other than b dominates c(b), as is immediate coordinatewise on the positive support of b. This would leave only one earlier minimum, contradicting the rank-two starting pair. The symmetric argument rules out c(a)<=c(b). Thus a,b are both earlier minima, necessarily q,p. The new ray is r=q-p; adding it at the boundary preserves determinant one both with its old neighbor q and across the new boundary gap with -p. This completes the induction.

We emphasize that the full active fan need not be the same as the minimal fan, and no assertion that the latter is the lattice points of a convex body is needed. The weight order, triangle parent estimates, and outside-cone domination obstruction replace that false shortcut.

## 4. Consequences for two or three minimal corners

Choose the first two sign classes u,v in the weight/norm order as the shortest basis, dyadic scales U~w(u), V~w(v), 1<=U<=V<=C_k h. Their covolume is ~UV by the shortest-independent argument in A23/A68: subtract the nearest integer multiple of u from v in the Euclidean projection to get the lower bound on its transverse component. Both directions remain minimal in every orientation. The number of labeled tuples per saturated plane is O_k(q^(k-2)/(UV)) for q>=C_k h^2.

If there are two minima, they are signed u,v. If there are three, the smooth complete symmetric fan has the oriented rays a,b,r=a+b with a,b extremes and det(a,b)=1. Both signed u,v occur in the set. Thus all minimal coefficients belong to a fixed finite set in the u,v chart. This remains true for any fixed bound on the number of minimal corners, by the finite Farey-fan classification (successive largest-height deletion in the extreme basis, then change to the shortest unimodular pair). No restriction on discarded directions is needed. The two/three-corner case below is the first application.

Put G(s)=binom(h-s+n,n) for s<=h and G(s)=0 for s>h. Deficit is the union size of the retained orthants.

**Two minima p,q.** If the overlap is active, p-q is primitive and active (subtract both directions from a common composition). If p-q has negative i-coordinate, its corner is dominated by p or q, since these are the only minima. Domination by q would require p_j>=2q_j on every q-positive row, hence c(q)<=c(p), impossible. Domination by p requires q_j<=0 on every p-positive row. If the difference has the other orientation swap p,q. Therefore the overlap is either inactive or the two positive supports are disjoint. Writing A=w(p), B=w(q), the deficit is G(A)+G(B) or G(A)+G(B)-G(A+B). The first has O(h^(eta_n+epsilon)) possible weight pairs by A23's pair-sum lemma. In the second, A+B<=h and n!|hA|=n![G(0)-G(A)-G(B)+G(A+B)] is a nonzero integer of polynomial size, divisible by A and B by the two-variable polynomial difference identity. Thus O(h^epsilon) pairs. The two weight forms in the u,v chart are independent and each uses only its own column, so the weighted stratum bound is O(q^(k-2)(UV)^(n-2) h^(eta_n+epsilon)).

**Three minima a,b,r=a+b.** Set A=w(a), B=w(b), C=w(r), and m1,m2 the join weights of the pairs a,r and b,r. If the a,b overlap is active, the active primitive difference a-b (or its negative) is dominated by one of a,b,r. Assume its orientation is a-b. If any row has both a_j,b_j>0, neither a nor r could dominate a-b there. Domination by b would require c(b)<=c(a), impossible. So an active a,b overlap implies disjoint positive supports. In that case the a,b join equals the triple join (r is coordinatewise <=c(a)+c(b)), so the a,b and triple inclusion-exclusion terms cancel. If the a,b overlap is inactive then so is the triple. Therefore in every case

    D=G(A)+G(B)+G(C)-G(m1)-G(m2),
    m1+m2=A+B+C.

The equality follows coordinatewise from the mediant join identity. Minimality implies m1>A,C and m2>B,C. In addition m1<A+C: if a and r had disjoint positive supports, then on every r-positive row b_j>=r_j, so c(r)<=c(b), contradicting minimality of b; hence their corners have some positive common entry. And m1-C<B: the extra positive part of a relative to r is coordinatewise <=(-b)_+, strictly at the common negative orientation row, where the extra is zero. Consequently

    0<d:=m1-C<min(A,B),   m2=A+B-d>max(A,B).

The four forms A,B,C,m1 have rank four. Indeed the six-sector table in A23 Section 4 for a,b,a+b applies without assuming exactly three active classes. Its rank-deficient cases give m1=A+B, m1=C, m1=A+C, or m1=A; all contradict the strict inequalities for the three minimal corners. For clarity the table's nontriviality conditions are A,B,C>0 and C<A+B: if the latter were equality, a,b have no opposite sign entries and c(a)<=c(r), contrary to minimality. Thus the same rank calculation is valid; the three singleton forms alone have rank three.

## 5. Arithmetic and unequal-box count for three minima

Use A23's pair-sum and positive pair-difference lemmas and its equal-sum divisor lemma (three-active-classes-agent23.md Sections 2,5). All arguments have size O(V); one of A,B,C is the shortest weight O(U).

* Neither m1 nor m2 active: fix the shortest weight (O(U) choices), and apply pair-sum to the remaining two singleton weights. There are O(U h^(eta_n+epsilon)) singleton triples.
* Exactly one overlap active: if the short weight is A or B, fix both parent weights (O(UV)), then the prescribed positive difference G(C)-G(mj)>0 has O(h^epsilon) pairs. If C is the short weight, fix C,mj (O(UV)); the sum G(A)+G(B) is prescribed, giving O(h^(eta_n+epsilon)) pairs. The four active argument forms have rank four.
* Both overlaps active and the short weight is a parent: fix A,B in O(UV) ways. The equal-sum identity with auxiliary T=A+B is exactly A23's positive two-divisor argument for C,m1,m2. It also covers T>h by the centered-polynomial negative-branch argument in A23 Section 5.
* Both overlaps active and C is short: fix C,m1 in O(UV) ways, so d=m1-C is fixed and strictly between 0 and min(A,B). The remaining equation is G(A)+G(B)-G(A+B-d)=D-G(C)+G(m1). Thus K=n![G(d)+G(m2)-G(A)-G(B)] is a fixed positive integer: m2=A+B-d, and strict convexity on the active interval gives positivity since d<min(A,B). It is divisible by A-d and B-d, because on either difference being zero the integer-polynomial expression cancels. Both positive divisors determine A,B. Hence O(h^epsilon) possibilities. Unlike the preceding negative-branch argument all four weights here are active.

This gives O(UV h^(eta_n+epsilon)) possible argument quadruples when at least one overlap is active, even in the highly unequal scales regime. Choose a rank-four minor of the form map, with a0 short-column and b0 long-column variables (a0+b0=4), and fix its other n-a0 short and n-b0 long coordinates. Once the four argument values are fixed there is at most one solution of the pivot equations. Multiply by q^(k-2)/(UV) to obtain the stratum bound

    O(q^(k-2) h^(eta_n+epsilon) U^(n-a0) V^(n-b0)).

Both exponents are nonnegative and sum to 2n-4. If neither overlap is active, choose a rank-three minor for the singleton weights with at least one short-column pivot (possible because the shortest weight is a nonzero short-column form). Then b0<=2 and the weighted bound is O(q^(k-2) h^(eta_n+epsilon) U^(n-a0)V^(n-b0-1)); again both exponents nonnegative and their sum 2n-4. Summing dyadically with U,V<=C_k h and rescaling epsilon proves the claimed theorem. A finite union over orientations, sign/comparison patterns and coefficient choices suffices.

## 6. Verification and next use

[minimal_fan7.py](../sims/minimal_fan7.py) checks the prefix-by-prefix smooth fan property and exact insertion rule, using integer arithmetic, with 12000 trials each at h=180, k=4..8, seed 711. Passed 93132 orientation checks (10012,16310,20274,22680,23856), including 3861 weight ties among sampled planes and maximum full/minimal sizes 53/15. The proof above is analytic, not inferred from samples; the test does not claim exhaustive coverage of all planes.

The theorem makes bounded MINIMAL-corner classifications meaningful without a bound on all active directions. The earlier four-/five-active-class classifiers cannot simply be reused unchanged: missing rays from the minimal fan can still be active (dominated), so their cutoff impossibility pruning must be rederived. A full treatment of four or more minimal corners, or uniform analysis of the arbitrary smooth minimum fan, is a concrete next step. This theorem also avoids the special three-sector assumption of the earlier result, and makes no claim to close the unrestricted half-power gap.
