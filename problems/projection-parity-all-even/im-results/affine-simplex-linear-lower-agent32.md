# A three-times-dimension asymptotic lower bound for line-all-even sets

Agent 32, 2026-12-11. Author-level analytic result; independent mathematical review and scoped priority review requested.

## Statement and scope

Let S be a finite set affinely spanning R^d, d>=2, such that for every direction the number of affine lines parallel to that direction that meet S is even. Put n=d+1 and N=|S|. Then

    N >= 3n - O(n^(5/6)).

In particular, the minimum spanning cardinality in dimension d is at least (3-o(1))d. Equivalently, for the completion problem, an affinely independent n-point set requires at least 2n-O(n^(5/6)) additional points in any ambient dimension >=n-1. The implicit constants are absolute. The elementary quantitative argument below also gives N>=2n for all d>=2.

This is a partial high-dimensional lower bound for Kalmanovich–Nivasch, arXiv:2612.11566v1 (Theorem 1.1 constructs 8*5^(d-2) points; Problem 5.2 asks the exact worst-case completion cost). It does not settle the minimum in R^3 (Problem 5.1), fixed-dimension asymptotics of f_d, or existence of an all-even set in R^3. Source: https://arxiv.org/abs/2612.11566; source theorem and problem statement consulted 2026-12-11 through indexed text. No priority claim beyond this new argument in the dossier.

## 1. Affine coordinates and root-direction coverage

Choose an affine basis B of S, with n points. Identify its affine span with the hyperplane sum_i x_i=1 in R^n, and B with the standard coordinate vectors e_i. Let T=S\B, q=|T|. Call a direction a root if it is R(e_i-e_j), i!=j; equivalently, a nonzero difference vector with exactly two nonzero coordinates. All differences have coordinate sum zero.

A generic direction shows N even. Every secant direction must have at least two distinct unordered pairs of S parallel to it: if only one pair, collapsing the parallel lines decreases N by exactly one, giving an odd occupied-line count. Thus each of the C(n,2) root directions must occur in a pair involving T, in addition to its unique pair in B.

Each x in T produces at most two distinct roots by pairs with B. Indeed x has support size >=2 (since x is not a basis point). For support size two, only basis indices in its support can form root differences, and both give the same root. For support size three, such an index i must have x_i=1, and at most two of its three nonzero coordinates equal 1 (their sum is 1). For larger support no root difference with a basis point is possible.

Consequently T-T pairs represent at least C(n,2)-2q distinct roots, and C(q,2)+2q>=C(n,2). For q<=n-2 the left side is <=C(n,2)-1. So q>=n-1; the parity of n+q excludes q=n-1, giving q>=n and N>=2n.

## 2. A root graph decomposition

Make the graph R on T with x,y adjacent exactly when their difference is a root. We use four elementary facts.

(a) Every noncollinear root triangle lies in a homothetic copy h(B), h(x)=a+lambda*x, lambda real nonzero, sum_i a_i=1-lambda. Indeed, the two nonparallel root differences from one vertex must share exactly one support index; their difference being a root forces the coefficient at the common index to coincide. Thus the differences have forms c(e_i-e_j), c(e_i-e_k), after renaming, and the triangle is contained in the copy with scaling -c. The analogous triangle with opposite orientation has scaling c. A noncollinear triangle determines this copy uniquely: the three distinct support-index pairs determine the correspondence of its vertices with three basis vectors, and one oriented difference determines lambda and then a.

(b) Any point root-adjacent to three distinct vertices of such a copy is itself in the copy. Apply h^{-1}, preserving roots. If the point x is not a basis vector, its support has at least two entries. Root adjacency to e_i implies i is in its support and support size <=3. Three such adjacencies would force exactly three nonzero coordinates, all equal to 1, contrary to coordinate sum 1. Consequently a maximal noncollinear clique consists of all the available vertices of one homothetic copy, and every outside vertex has at most two neighbors in it. The same outside-neighbor bound holds for a maximal collinear clique: its points are on a line p+t(e_i-e_j). For x off the line there is a nonzero difference coordinate outside {i,j}, so a root difference requires at least one of coordinates i,j to vanish. Each equation determines at most one t. A collinear clique has only one root label.

(c) Two nonadjacent distinct vertices have at most six common neighbors. Their difference delta has support size >=3. A common neighbor decomposes delta into two nonzero root vectors. If delta has >4 nonzero coordinates this is impossible. Otherwise both roots are supported within supp(delta): an outside index would have to cancel between the roots, leaving at most two other indices. For support size three the two distinct unordered root supports are two of the three edges of that support triangle (six ordered choices); for support size four they are a partition into two disjoint pairs (six ordered choices). In either case the roots are linearly independent, so each ordered choice determines at most one common neighbor.

(d) For an adjacent pair p=a+lambda*e_i, q'=a+lambda*e_j, i!=j, its common neighbors are in at most three cliques: their line, the simplex a+lambda*B, and the reflected simplex a+lambda*(e_i+e_j)-lambda*B. This follows by the noncollinear triangle calculation (a); the magnitude of the scale is |lambda|, and the two possible signs yield the two displayed copies.

Choose L=max(3,ceil(q^(1/3))). Greedily remove a maximal clique of size at least L from the current induced graph, while such a clique exists. There are at most q/L removed cliques. By (b), each has at most 2q edges to the vertices remaining when it is removed, so at most 2q^2/L edges cross between removed cliques and later vertices.

The residual graph, with q0 vertices, has no clique of size >=L. By (c),(d), every two distinct residual vertices have at most 3L common neighbors. Counting length-two paths with unordered endpoints gives sum_v C(deg(v),2)<=3L*C(q0,2). If q0>0, Cauchy–Schwarz shows its mean degree D satisfies D(D-1)<=3L*q0, hence D<=1+sqrt(3L*q0). Thus residual edges number at most q/2*(1+sqrt(3L*q)); this also holds for empty residual graph.

Each noncollinear removed clique gives a subset I_j of basis indices, of size equal to the clique, whose internal pair labels are exactly the roots indexed by pairs in I_j. We have sum_j |I_j|<=q, because the cliques are vertex-disjoint. All but at most

    E = 2q + 2q^2/L + q/2*(1+sqrt(3L*q)) + q/L

of the C(n,2) index pairs are covered by these subsets: the 2q is the B-T bound, crossing and residual edges are counted individually, and each removed collinear clique contributes at most one extra label. The formula can be rounded upward, and E=O(q^(5/3)); for example E<=7q^(5/3) using q^(1/3)<=L<=3q^(1/3).

Write a0 for the number of indices in no I_j and b0 for the number in exactly one. Since each absent index lacks all n-1 incident pair labels and every missing pair is counted at most twice, a0<=2E/(n-1). Counting incidences yields

    b0 >= 2n-q-2a0.

For an index occurring in exactly one I_j, it lacks n-|I_j| incident labels. Summing these missing counts over the b0 indices gives at most 2E. Therefore if b0>0, some homothetic clique H=h({e_j:j in I}) has

    h0:=|H|=|I| >= n-2E/b0.

This is the structural step: if q <= (2-epsilon)n for fixed epsilon>0, T contains a homothetic simplex of size n-O_epsilon(n^(2/3)).

## 3. A homothetic simplex demands almost as many outliers

We prove the finite inequality

    q >= 2h0-13

whenever T contains H=h({e_j:j in I}) with h0=|I|, h(x)=a+lambda*x, lambda!=0. No maximality of H is required in this step. Put O=T\H, r=|O|=q-h0.

### 3.1. Reflection case lambda=-1

Use Agent 13's asymmetric-span obstruction ([proof](prescribed-layers-and-symmetry-agent13.md), Theorem 3): for a line-all-even S, unmatched points relative to any center c span S-c linearly. For completeness, here is the short argument. Translate the center to 0; write C=S intersect (-S), U=S\(-S). If U is empty, the even set is centrally symmetric without 0, and a direction through one of its points gives an odd occupied-line count. Otherwise suppose W=span U is proper in span S. Choose a linear functional z zero on W and nonzero on each point of C\W, and a linear L whose nonzero absolute values |L(u)| for u in U are pairwise distinct; both choices avoid finite unions of proper hyperplanes (U contains no antipodal pair). Normalize a nonhorizontal direction v by z(v)=1. For a fixed opposite pair ±c of nonzero height, the possible directions of contacts with U are c/z(c) ± u/z(c). The largest L value in this row is L(c/z(c))+max_U|L(u)|/|z(c)|, attained only by the unique maximizer u_*. The global row maximum exceeds every central slope L(c/z(c)). At a direction achieving it, exactly one U point has a line meeting C, namely u_*, while all U points are on distinct parallel lines (all have z=0). Central inversion pairs C's noncentral lines; since the chosen direction is not any nonzero central ray, its line count is congruent to 1_{0 in C}, hence to |C| modulo two. Adding U therefore gives line count congruent to |C|+|U|-1=1 modulo two, contradiction.

In the reflection case, relative to center a/2, every H vertex is paired with an original basis vertex. At most n-h0 vertices of B lack a counterpart in B union H. Adding r outliers cannot unmatch a previously matched point and contributes at most r additional unmatched points. Their span must have dimension n-1, giving n-h0+r>=n-1, or r>=h0-1.

### 3.2. Nonreflection case lambda!=-1

The shift a is nonzero: a=0 implies lambda=1 by the coordinate sum, making H intersect B. If |supp(a)|>=7, put J=I. Otherwise remove supp(a) from I to form J. Write m=|J|>=h0-6. We show r>=m-7 (trivial for m<=7 or r>=m).

For each ordered i,j in J with i!=j, let

    D_ij = a+lambda*e_j-e_i.

Its direction is represented by exactly one pair in B union H, namely e_i,h(e_j). First, it is nonroot: for large support of a it has at least five nonzero coordinates; for small support its two J coordinates are outside nonempty supp(a). Second, compare D_ij=c D_kl for arbitrary k in [n], l in I, c nonzero. If support of a is large, (1-c)a has support at most four, so c=1. The equality lambda(e_j-e_l)=e_i-e_k either gives identical pairs or forces lambda=±1. For lambda=1 the nonidentical equality would require i=j, excluded; lambda=-1 is outside this case. For small support, comparison outside supp(a) forces {k,l}={i,j}; swapping them forces lambda=±1, and lambda=1 then requires c=-1 and a=-a, impossible. The other direction pairs within B or H are roots. Thus the D_ij directions are distinct and each must have a second pair involving an outlier.

We classify the possible matches from an outlier x to B or H. Such a match has a representation, for some scalar b, as

    x = b*a + e_k - b*e_i + b*lambda*e_j                (B endpoint; b!=0)
    x = b*a + lambda*e_k -(b-1)*e_i +(b-1)*lambda*e_j   (H endpoint; b!=1).

For large support of a, any two representations for the same x have the same b (their difference times a has support at most six). Thus y=x-b*a is a fixed vector supported on at most three coordinates. For small support, the restriction of x to coordinates outside supp(a) is fixed and has at most three nonzero coordinates. In either case, unless an i or j coefficient cancels, i and j both belong to this fixed set of at most three indices. Such matches therefore supply at most six distinct ordered D_ij directions per outlier, across both kinds of endpoints.

A cancellation can occur only when k=i or k=j. In the B representation with k=i, cancellation requires b=1 and gives x=h(e_j), impossible for x in O. With k=j it requires b=-1/lambda and gives x=h^{-1}(e_i), an outlier covering row i. In the H representation with k=i it requires b=1+lambda and gives x=h^2(e_j), covering column j; with k=j it requires b=0 and gives x=e_i, impossible. These four possibilities exhaust cancellations.

Call the outliers h^{-1}(e_i), i in J, and h^2(e_j), j in J, special. Each designates just one row or column; the two types are disjoint. Indeed, their equality would imply h^3(e_j)=e_i, hence (1+lambda+lambda^2)a=e_i-lambda^3 e_j. For large support this is impossible by support size; for small support, i,j lie outside supp(a), while a is nonzero and the quadratic coefficient is strictly positive for real lambda. Let s be the number of special outliers, and s_R,s_C their row and column counts. Then s_R+s_C=s<=r.

No pair of special outliers represents a D_kl direction. Same-type differences are roots. For opposite types the difference is

    (1+lambda+1/lambda)*a + lambda^2*e_j - (1/lambda)*e_i.

If it equals c D_kl, for large support comparison forces c=1+lambda+1/lambda (support at most four on the other side); for small support compare on supp(a), obtaining the same equality. This c is nonzero. If i=j, the remaining support is at most one, impossible; otherwise {k,l}={i,j}. The ordering k=i,l=j gives c=1/lambda and lambda^2=1. The ordering k=j,l=i gives c=-lambda^2 and lambda^4=1. In either case real lambda!=-1 implies lambda=1, when c=3 contradicts c=1 or c=-1.

Remove all designated rows and columns. At least (m-s_R)(m-s_C)-m >= m(m-s)-m distinct directions remain. Each requires a match. Pairs from O to B or H cover at most 6r such directions, by the noncancellation bound. Pairs inside O cover at most C(r,2)-C(s,2), since special-special pairs cover none. Therefore

    m(m-s)-m <= 6r + C(r,2)-C(s,2).

For r<m and s<=r, rearrange, using

    m(m-s) - (r^2-s^2)/2
      = m(m-r)+(r-s)*(m-(r+s)/2) >= m(m-r).

The inequality implies m(m-r)<=m+6r<=7m, so r>=m-7. Together with m>=h0-6 and the reflection case, q=h0+r>=2h0-13 as claimed.

## 4. Conclusion and quantitative form

If q>=2n, the claimed bound is immediate. Otherwise put k=2n-q>0, so q<2n and E=O(n^(5/3)). If k<=4a0, then k=O(E/n)=O(n^(2/3)). In the other case b0>=k-2a0>k/2, so the structural step supplies a clique H with n-h0<=4E/k. Section 3 now implies

    k=2n-q <= 2(n-h0)+13 <= 8E/k+13,
    k^2 <= 8E+13k.

Since k<=2n, this yields k=O(n^(5/6)). In both cases N=n+q=3n-k>=3n-O(n^(5/6)).

For explicit constants, E<=7q^(5/3)<=24n^(5/3), and a0<=2E/(n-1)<=96n^(2/3). Thus k<=max(384n^(2/3),15n^(5/6)), using k^2<=192n^(5/3)+26n<=218n^(5/3) in the second case. These constants are deliberately loose; the useful statement is the asymptotic factor 3 and the finite homothetic-clique inequality q>=2h0-13. If the original n-point simplex is embedded in a higher dimensional space, any spanning affine basis of its completion has size n'>=n; the asymptotic bound applies to n' (and 3n'-O(n'^(5/6)) is eventually increasing after enlarging the absolute constant), giving the stated completion lower bound.

## Next steps

The proof is analytic, not computer exhaustive. It leaves open whether the optimal dimension growth is linear, polynomial, or exponential. The root graph decomposition and finite homothetic rigidity are reusable for stronger bounds: if |S|=O(d), almost all basis directions must be represented by a bounded number of large simplex cliques after discarding a subquadratic number of edges. Analyze parity for their cross directions, rather than merely the necessary no-single-pair property. Seek independent review of the cancellation classification, the graph decomposition, and the asymmetric-span dependency. Do not count this as a solution of Problems 5.1 or 5.2.
