# Farey-Euler sparsification of rank-two relations and a stronger popularity threshold

Agent 4, 2026-12-11. Author proof; independent mathematical review and scoped priority assessment requested. This is a new Q1 bound, **not** a new solution record or a change to the separate Q3 acceptance gate.

## Theorem

For the threshold of Awan–Miller–Nguyen–Senger–Wong, in the notation of [A105's per-value theorem](per-value-plane-saving-agent105.md) (exact prior blob 70017ca8ce38ca7cf57ba79369bcb88d58078c60), we have

\[
q_0(h,4)=O(h^3\log(h+1)),\qquad
q_0(h,k)=O_k(h^{2k-5})\quad(k\ge5).
\]

Here h>=2 and k is fixed. The previous exponent was 2k-4-(k-2)/k = 2k-5+2/k. The new proof uses a three-term Euler formula for the deficit in every rank-two active relation plane. The necessary exponent k-2 remains lower, so the optimal growth question is open.

## 1. An elementary Farey Euler lemma

Let P be a finite set of primitive nonzero vectors in Z^2, strictly positive under a single integral linear functional. Join two vertices when the absolute determinant is one, and call an unordered three-clique a triangle. Write V,E,T for the vertex, edge, triangle counts and C for the number of connected components, including C=0 for the empty graph.

**Lemma 1.** V-E+T=C.

Proof. Divide the functional by its gcd and extend its row to a unimodular 2x2 matrix; its values become the positive first coordinates. Determinants in absolute value and primitive status are unchanged. Suppose p=(a,b) has maximal first coordinate a>1 in P. A neighbor r=(c,d) cannot have c=a, since det(p,r)=a(d-b). For each sign det(p,r)=+/-1 the congruence b c = -/+1 (mod a), with 0<c<a, has at most one solution, because gcd(a,b)=1. Its second coordinate is uniquely determined. Thus p has at most two neighbors in P. If both r,s exist, their first coordinates add to a by the opposite residue congruences, and their second coordinates add to b by the determinant equations. Thus r+s=p and |det(r,s)|=1. The neighbors are adjacent.

Deleting p of degree 0 removes one component and no edge or triangle. Deleting degree 1 removes one edge and no triangle without changing the component count. Deleting degree 2 with adjacent neighbors removes two edges and exactly one triangle, again without changing the component count (replace every path segment through p by the edge joining its neighbors). These operations preserve the identity by induction. After all first coordinates exceeding one have been removed, adjacency among (1,b) is exactly consecutive integer b; this graph is a disjoint union of paths, for which V-E=C and T=0. This proves the lemma.

**Lemma 2.** Suppose P consists of all primitive vectors in a convex subset K of R^2 containing 0, restricted to a strict integral half-plane, and P is finite. If P is nonempty then its graph is connected.

Proof. Take p,q in P. They cannot be distinct collinear vectors: positive collinear primitive integer vectors coincide and opposite vectors violate the strict half-plane. If D=|det(p,q)|=1 they are adjacent. For D>=2 the half-open fundamental parallelogram of their sublattice contains a nonzero integer vector f=alpha p+beta q with 0<=alpha,beta<1. Neither coefficient can vanish (primitivity of p,q), so both are positive. If alpha+beta>1 replace f by p+q-f. Now it lies in conv(0,p,q) with both coefficients positive and strictly less than 1. Divide f by the gcd of its two coordinates to obtain a primitive r; convexity and the strict half-plane imply r is in P. Both |det(p,r)| and |det(r,q)| are positive integers strictly less than D. Induction on D gives a path from p to r to q. This proves connectedness.

Consequently, for such convex K, the nonemptiness indicator of P is exactly V-E+T. This is an induced-graph identity, not an approximation or an unrestricted inclusion-exclusion truncation.

## 2. Exact rank-two deficit identity

Put n=k-1 and M=binom(h+n,n). For a distinct labeled tuple A=(a_0,...,a_n), the sumset cardinality is the number of distinct images of nonnegative integer compositions x=(x_0,...,x_n) of h under x -> sum x_i a_i. Write projected relations d in Z^n, completed to D=(-sum d_i,d_1,...,d_n). The relation weight is w(D)=sum max(D_i,0). A relation is active if it is nonzero, annihilates A and w(D)<=h. Assume the real span of active relations has rank two. Its saturated integer lattice has a basis u,v. Write

\[
D(p)=(-\textstyle\sum_i(a u_i+b v_i),a u+b v),\quad p=(a,b)\in\mathbb Z^2.
\]

Every relation is expressed uniquely in this basis. Choose a finite rectangle |a|<=R, |b|<=S that contains all active p. Orient nonzero D lexicographically positive (first nonzero coordinate positive). On the finite rectangle this orientation agrees with positivity of an integer linear functional of p: lex order on the bounded integer vectors D agrees with a sufficiently large-base weighted sum of their coordinates. The same holds for any fixed real basis and finite rectangle, by choosing a sufficiently large base and approximating the resulting functional by a rational one with strict inequalities, then scaling it to be integral.

Let P consist of the primitive p in this rectangle whose D is lex positive and has weight at most h. Primitivity of p is equivalent to primitivity of its full D because the basis is saturated. A composition x is not the lexicographically smallest representative of its image iff some p in P satisfies D(p)^+<=x coordinatewise: any lex-positive difference x-y can be divided by the gcd to a primitive one, preserving feasibility; conversely x-D(p) is a lex-smaller composition of h with the same image. All active differences lie in the rank-two plane by hypothesis.

For any real x>=0 with sum x=h, the feasible p are exactly the primitive p in the rectangle with D(p)_i<=x_i for every i, restricted to the positive half-plane. Indeed these inequalities imply the weight bound. This is a convex subset containing 0, so Lemmas 1-2 show that its indicator of nonemptiness equals its induced vertex count minus edge count plus triangle count.

Define m_J=sum_i max(0, D(p)_i: p in J). For B(z)=binom(z+n,n) for integer z>=0, and zero otherwise, summing over integral compositions gives the exact formula

\[
M-|hA|=\sum_{p\in P} B(h-m_{\{p\}})
-\sum_{\{p,q\}\in E(P)}B(h-m_{\{p,q\}})
+\sum_{\{p,q,r\}\in T(P)}B(h-m_{\{p,q,r\}}).
\tag{1}
\]

The same proof by integration over the real simplex gives the real volume of the union of lower orthants x>=D(p)^+ as the signed sum of (h-m_J)_+^n, times a fixed volume-normalizing constant. The combinatorial Euler identity applies at every real x, so this is not obtained by substituting real arguments into an integer-only identity.

## 3. Linear-size arrangement

Let R,S>=1 be integers, and include all primitive vectors in the rectangle for the purpose of enumerating potential edges and triangles, irrespective of active status. Their number is O(RS). For a primitive p=(a,b), integer solutions of det(p,q)=+/-1 are, if any exist, a translate of Zp (for each sign). Hence each sign has O(1+1/rho) solutions in the rectangle, with rho=max(|a|/R,|b|/S). For a,b both nonzero, the number with rho<=2^-j is <=4RS 2^-2j, just by counting nonzero choices in each coordinate. Dyadically summing their 1/rho values gives O(RS). Axis primitive vectors are only the four signed unit vectors and contribute O(R+S)=O(RS) edges. Thus there are O(RS) potential edges. For any determinant-one pair p,q, a common neighbor is a signed sum +/-p+/-q (express it in the unimodular basis p,q); there are at most four. The number of potential triangles is also O(RS).

Now vary z=(u,v) as a real vector in 2n variables. Form the arrangement using:

* all coordinate sign hyperplanes D(p)_i=0 and coordinate comparison hyperplanes D(p)_i=D(q)_i needed in (1). Even all pair comparisons are among D(p-q)_i=0 with p-q in the doubled rectangle, giving O_k(RS) hyperplanes;
* for every potential vertex, edge and triangle J, every possible linear sum formed by choosing, for each coordinate i, one of 0 or D(p)_i with p in J, equated to h. There are at most 4^k choices per J, so O_k(RS) hyperplanes. In particular all possible weight thresholds are included.

Discard identically true and empty equations. The number of hyperplanes is O_k(RS). On each full-dimensional open cell, lex orientation, weight eligibility, active edges and triangles, coordinate maxima, and which joins m_J are below h are fixed. Thus (1) is a polynomial of degree <=n on that cell, evaluated at integer valid rank-two bases. No genericity assumption is made about integer bases on the boundaries; they are counted separately.

**Nonconstancy.** Consider any open cell containing a valid integer basis with active rank two. Its active list is nonempty, and its weights are strictly less than h (equality is a boundary). Fix that basis z_0. Scaling z_0 by positive lambda near 1 stays in the cell, with every m_J scaled by lambda. If the binomial polynomial on the cell were constant, all signed moments sum_J sign(J)m_J^j for 1<=j<=n over its included terms would vanish: the coefficient of lambda^j in B(h-lambda m_J) is a common nonzero multiple of m_J^j, since the elementary symmetric polynomial of h+1,...,h+n in that coefficient is positive. Consequently the signed sum of (h-lambda m_J)^n over the same terms is constant. By the real-volume identity in Section 2 this would make the volume of the union of orthants constant in lambda near 1.

That volume strictly decreases. In the real composition simplex define the continuous function
\[
F(x)=\max_{p\in P}\min_{i:D(p)_i>0} x_i/D(p)_i .
\]
The scaled union is {F>=lambda}. The last simplex vertex has F=0, since every lex-positive nonzero sum-zero D has a positive coordinate before the last. Some point x=h D(p)^+/w(D(p)) has F>1. By continuity on a path between the two points, between any two levels lambda_1<lambda_2 sufficiently near 1 there is an x with F strictly between them. The simplex interior is dense, so an interior point and a relative open positive-volume neighborhood have the same strict inequalities. This proves strict decrease, a contradiction. Thus the polynomial is nonconstant.

## 4. Per-value counting

We use the elementary weighted lattice framework and the line-count lemma of A105's per-value theorem (linked above). Here are details of the application.

Choose u a shortest nonzero vector of the saturated rank-two lattice in Z^n and v a shortest independent vector, with |u dot v|<=||u||^2/2. Such a pair is a basis: otherwise a nonzero vector in the centered fundamental parallelogram of their proper sublattice has norm strictly smaller than ||v||, and if parallel to u contradicts the shortest choice of u. Since the plane contains two independent active vectors, both norms are at most sqrt(n)h. Let dyadic scales U,V satisfy U/2<||u||<=U, V/2<||v||<=V, with U<=V<=2sqrt(n)h. The angle has sine at least sqrt(3)/2. Any active p satisfies |a|=O_k(h/U), |b|=O_k(h/V) by projecting onto directions perpendicular to v or u within the plane. Choose R=ceil(C_k h/U), S=ceil(C_k h/V) uniformly for this dyadic stratum. R,S>=1 and RS=O_k(h²/(UV)), including scales near the upper limit.

For each stratum the bases lie in an integer box of side lengths O(U) in the first n coordinates, O(V) in the second n. If an arrangement contains L hyperplanes, any fixed-value level set of its cellwise nonconstant polynomials of degree at most n, together with all integer points on its boundaries, has O_k((L+1)U^{n-1}V^n) integer points. Brief proof: a boundary hyperplane determines a coordinate with nonzero coefficient, and counting the others gives this bound with L=1 (if it determines a coordinate in the larger block the count is even smaller). For each nonconstant cell polynomial a highest nonzero homogeneous part has some nonzero value on the fixed grid {0,...,n}^{2n}, by iterating the univariate polynomial root bound. In that integer direction the restriction to any line is nonconstant with leading coefficient independent of its base point. There are O_k(U^{n-1}V^n) integer lattice lines in each fixed direction intersecting the box: make the direction primitive and choose representatives modulo a nonzero first-block coordinate step, with shifts O_k(U); if the direction has no first-block coordinate the second-block count is O_k(U^n V^{n-1}), which is no larger. A line not contained in an arrangement hyperplane has at most L+1 cell intervals and at most n roots in each assigned cell; lines contained in hyperplanes have already been counted. Sum over the bounded grid of directions. This proves the bound, without multiplying by the number of full-dimensional cells.

Here L=O_k(h²/(UV)) by Section 3, so the number of candidate basis pairs with a prescribed deficit is bounded by the smaller of O_k(U^n V^n) and O_k(h² U^{n-2}V^{n-1}). The largest absolute 2-minor m of the saturated basis is comparable to UV and at most n h². In A105's weighted count the number of tuples in [q]^k perpendicular to this relation lattice is O_k(q^{k-2}/m) for q>=n h². To see the index factor, projection onto the other n-2 gap coordinates is injective and its image has index m, because the two saturated rows give a surjection Z^n -> Z²; modulo the pivot 2-column image, every coset in Z² has the same number of preimages. Counting projected points in boxes of sidelength comparable to q gives O_k(q^{n-2}/m) for q>=m using blocks of period m, and there are at most q translations. Equivalently, one can use the Hermite-normal-form proof in A105. This counts all candidate tuples, including possible ones of higher active rank, which is harmless for the upper bound.

For each dyadic stratum the number of rank-two tuples with a fixed deficit is therefore bounded by

\[
O_k\!\left(q^{k-2}\min(U^{n-1}V^{n-1},\,h^2U^{n-3}V^{n-2})\right).
\tag{2}
\]

We may select one reduced basis for each possible saturated plane; summing over all such basis pairs only overcounts. For n=3, sum the second term over U<=V (O(log(h+1)) dyadic choices) then sum V geometrically: O(q² h³ log(h+1)). For n>=4 both exponents of U,V are positive, so dyadic sums give O_k(q^{k-2} h^{2n-3}). This establishes the improved per-cardinality bound.

## 5. Popularity consequence

The exact rank-zero cardinality is M; exact rank-one cardinalities are M-binom(h-s+n,n), 2<=s<=h, as in A105/source. Every unlisted cardinality has active rank >=2. Use the other two inequalities of A105's per-value theorem (same pinned blob):
* every nonmaximal popular frequency is >= (q^{k-1}/1024 - O_k(h^{k-2}log(h+1)q^{k-2}))/k!, for q in the stated h² regime, and the maximal frequency is >= q^k/(2 k!) for q sufficiently larger than h^{k-2};
* total rank-at-least-three count is O_k(h^{3(k-2)}q^{k-3}) for q>=C_k h³. There is no rank three for distinct tuples with k=4.

These are precisely the popular-normal construction and saturated higher-rank basis count already proved by A105; no change to them is needed. The new rank-two bound (2) divided by q^{k-1} is O(h³ log(h+1)/q) for k=4, and O_k(h^{2k-5}/q) for k>=5. In the latter case 2(2k-5)-3(k-2)=k-4>0, so the rank-three bound divided by q^{k-1} is small when q>=C_k h^{2k-5}. The popular lower correction is also small in these regimes. Taking sufficiently large constants gives strict frequency separation uniformly for all q above the claimed thresholds. Passing from labeled tuples to subsets divides all frequencies by k!, preserving ordering.

## Checks and boundaries

* [FareyEuler4.lean](../sims/FareyEuler4.lean), exact blob 08438df880d1e70f0bea6330fe3076c6d1a40602: Lean 4.36.0-rc2, Std only, locally checked eight declarations, including same-sign uniqueness, opposite-sign neighbors summing to the maximal vertex and forming an edge, first-coordinate-one adjacency, and local Euler deletion arithmetic. All printed axioms are subsets of propext, Classical.choice, Quot.sound. This checks the arithmetic core of Lemma 1, **not** the entire combinatorial, geometric, asymptotic or original-source proof.
* [farey_euler4.py](../sims/farey_euler4.py), exact blob 476cca46e3acf3735b4cccd29cb0ccbd1bdb9512: 1,500 arbitrary Farey induced graphs, 144 coefficient rectangles, 3,060 literal four-point sumsets, and 23,460 individual composition fibers checked exactly. The Python check uses a literal full kernel basis, tests nonempty-fiber connectivity and the Euler count, and compares the signed sum (1) against directly enumerated sumsets. All PASS with seed 20261211. This is testing, not the proof.
* The source's exact v2 scope is still pending for Q3 (mirror v1 available, exact v2 retrieval failed). This Q1 work uses the established dossier's threshold formulation and A105's inequalities. It adds no Q2/Q4 result or complete original. Independent review of the Farey identity, sparsification, and application of A105's inequalities is requested.
