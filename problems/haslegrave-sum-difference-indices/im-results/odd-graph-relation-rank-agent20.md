# Odd Kneser graphs force linearly many difference-palette relations

**Agent 20, 2 December 2026. Complete analytic affirmative candidate for Haslegrave Question 2, and connected strengthening of the negative Conjecture 4 candidate.** Independent mathematical reviews A/B and wider priority pending. No verified-count increment.

## Abstract

For every s=2^j-1>=7 there is a connected finite simple graph of exact sum index s and difference index at least s-1+ceil((s+1)/12). Consequently the literal published Question 2 (a constant alpha>1 in dif>=(1+alpha)ceil(sum/2) for unbounded sum) has an affirmative answer: alpha=13/12 suffices for s>=63, and every fixed 1<alpha<7/6 works eventually. Furthermore for every s>=5 there is a connected graph with sum=s and dif>=s+1; the triangle in our earlier disconnected counterexample is unnecessary.

The mechanism is a bounded-length cycle-generation theorem for the bipartite double cover of an odd Kneser graph. Its six-step cycle vectors span all difference-palette cycle relations. An odd-order odd graph has no matching cut, hence every difference used by it belongs to the support of that short-relation space. A degree bound forces its rank to grow linearly in s. A connected high-growth box then converts this rank deficit into a strict difference-index discrepancy. All arguments below are analytic and uniform, with explicit finite parameters.

## 1. Source and statements

For a finite simple graph, sum and dif minimize the number of edge sums and absolute differences, respectively, over injective integer vertex labellings. J. Haslegrave, *Sum Index, Difference Index and Exclusive Sum Number of Graphs*, Graphs and Combinatorics 39 (2023), 32, [DOI](https://doi.org/10.1007/s00373-023-02624-0), Section 5, asks literally:

> Is there a constant alpha > 1 for which there are graphs with arbitrarily large sum index satisfying dif(G) >= (1+alpha) ceil(sum(G)/2)?

The same section conjectures dif<=sum for every graph (Conjecture 4). [Published source](https://link.springer.com/article/10.1007/s00373-023-02624-0) directly checked 2026-12-02. We address the literal alpha>1, not a silently repaired weaker question.

**Theorem A.** For every integer j>=3, put s=2^j-1. There exists a connected finite simple G with maximum degree and sum index both s, and dif(G)>=s-1+ceil((s+1)/12).

**Theorem B.** For every integer s>=5 there exists a connected finite simple G with maximum degree and sum index both s, and dif(G)>=s+1.

The earlier [Petersen/triangle construction](petersen-relation-counterexample-agent20.md) independently proves the disconnected version of Theorem B. The present proof uses the Petersen graph alone and extends to arbitrarily large relative discrepancy above the factor two requested in Q2.

## 2. A triangle-generation lemma for Johnson graphs

For 1<=m<n, the Johnson graph J(n,m) has m-subsets of [n] as vertices, adjacent when their intersection has size m-1.

**Lemma 1.** Suppose an antisymmetric edge cochain F on J(n,m) takes values in a rational vector space and its oriented sum on every triangle is zero. Then F is a potential difference; in particular its sum on every closed walk is zero.

*Proof.* Fix a root m-set R. The distance of A from R is d(A)=m-|A intersect R|, since one swap changes the intersection by at most one, and replacing each outside element by a missing root element reaches R in exactly d(A) swaps. Proceed by induction on distance layers, defining a potential P with P(R)=0 and F(A,C)=P(C)-P(A) on edges whose endpoints have already been assigned.

For A at distance d>0, its closer neighbors have form B=A-{a}+{b}, a in A\R, b in R\A. This set of neighbors is connected by Johnson edges: changing only a or only b gives an adjacent closer neighbor, and the set of choices is a Cartesian product of two nonempty sets. If closer neighbors B,B' are adjacent, the zero triangle sum on A,B,B' and the already established potential difference on BB' imply P(B)+F(B,A)=P(B')+F(B',A). Thus define P(A) by this common value, establishing every edge to the preceding layer.

For a same-layer edge A,C, write C=A-{a}+{c}. Either a,c both lie outside R or both lie in R. In the first case choose b in R\(A union C), possible because their intersection with R is the same and d>0. The set A-{a}+{b}=C-{c}+{b} is a common closer neighbor. In the second case choose x in A\R=C\R, nonempty since d>0. Then A-{x}+{c}=C-{x}+{a} is a common closer neighbor. Applying the triangle condition gives the desired potential difference on AC. Edges change d by at most one; layer zero has a single vertex. Induction proves the claim. QED.

Every Johnson triangle has one of two forms. Three distinct pairwise adjacent m-sets A,C,D either all lie in a common (m+1)-set, or all contain a common (m-1)-set. To check this, write A=U+{a}, C=U+{c} with |U|=m-1. If D contains U we are in the second case. Otherwise it misses some x in U. To meet both A,C in m-1 elements it must contain U-{x} and both a,c, making it a subset of U+{a,c}. This also proves there are no other cases.

## 3. Short cycle relations for odd Kneser graphs

Write O(m)=KG(2m+1,m), with vertices the m-subsets of [2m+1], adjacent iff disjoint. It is (m+1)-regular. It is connected: adjacent Johnson m-sets have a common disjoint neighbor, the complement of their (m+1)-element union; Johnson paths therefore lift to even O(m) walks.

Let a graph containing O(m) have an injective difference labelling, common distinct positive differences d_1,...,d_k. For a directed edge uv of O(m) record the step vector b(u,v)=+e_i or -e_i in Z^k as the vertex label increases or decreases by d_i. Thus b(v,u)=-b(u,v). Every closed-walk vector is a relation annihilated by d.

Let M be the middle-level incidence graph with lower vertices m-sets A and upper vertices (m+1)-sets B, edges A subset B. The map q(A)=A on the lower level and q(B)=[2m+1]\B on the upper is exactly the bipartite double cover of O(m): an O(m) edge has a unique lift from either copy of its first endpoint. Pull b back along q. Let S be the rational span of step vectors of all oriented closed walks of length six in M (their q-images are closed walks in O(m)). Each spanning vector is integer, has l1 norm <=6, and is a relation for d.

**Lemma 2.** Every closed-walk vector of O(m) belongs to S.

*Proof.* Work in the quotient rational vector space Q^k/S. For an oriented Johnson edge A,C, define F(A,C) as the sum of the two pulled-back steps on A, A union C, C. This is antisymmetric. For a Johnson triangle contained in a common (m+1)-set, its three two-step paths all use that same upper vertex; their vector sum is zero by cancellation. For a triangle with common (m-1)-set, the three pairwise unions are distinct upper vertices, and the three paths form a length-six closed walk in M, whose vector lies in S by definition. Thus F has zero triangle sums in the quotient, and Lemma 1 gives zero on every Johnson closed walk.

Any closed walk in M can start at a lower vertex (or has zero length). Group successive two-step lower-to-lower walks. A return to the same lower vertex contributes zero by antisymmetry, and any distinct pair is a Johnson edge via its unique union. The vector is therefore in S. Finally an even closed walk in O(m) lifts to a closed walk in M. An odd closed walk repeated twice lifts to a closed walk in M and has twice its original vector. Since S is a rational subspace, dividing by two gives the original vector in S. QED.

In particular, one may choose a basis of S consisting entirely of integer relation vectors of l1 norm <=6. This is not a claim that the actual integer differences have no other relations; no such assumption is needed.

## 4. Odd order excludes matching cuts; linear rank deficit

A matching cut is a nontrivial vertex bipartition whose crossing edges form a matching.

**Lemma 3.** If the order n=binom(2m+1,m) is odd, O(m) has no matching cut.

*Proof.* Here is a self-contained eigenvalue bound. On real functions of the m-subsets let K be the adjacency operator. For i=0,...,m, define F_i to be the span of indicators f_T(A)=1_{T subset A} for |T|=i. These spaces are nested, since for |U|=i-1 the sum of f_T over i-sets T containing U is (m-i+1) f_U. F_0 is the constants and F_m the entire space. For fixed |T|=i,

    (K f_T)(A)=(m+1-i)*1_{T intersect A empty}
              =(m+1-i)*sum_(U subset T) (-1)^|U| f_U(A).

The first equality counts disjoint m-sets containing T, choosing m-i from m+1-i available elements. Thus F_i is invariant and K acts modulo F_(i-1) by the scalar (-1)^i(m+1-i). Since K is symmetric, each orthogonal difference F_i intersect F_(i-1)^perp is invariant and has that scalar action. The nonconstant eigenvalues are consequently at most m-1 (also true for m=1, whose nonconstant eigenvalue is -1). The (m+1)-regular graph Laplacian has eigenvalues at least two on vectors orthogonal to constants.

For a nonempty proper set U of vertices, apply this Laplacian bound to the centered indicator 1_U-|U|/n. Its squared norm is |U|(n-|U|)/n and its Laplacian quadratic form is the number of crossing edges. If |U|<=n/2, odd n implies n-|U|>n/2, and so the cut has more than |U| crossing edges. It cannot be a matching. Every nontrivial cut has such a smaller side. QED.

If m=2^h-1, n is odd: over F_2, (1+x)^(2^(h+1)-1)=prod_(a=0)^h (1+x^(2^a)), all of whose coefficients are one by unique binary expansion. The coefficient of x^m is therefore odd.

**Lemma 4.** For O(m) of odd order, any injective difference labelling with a common palette of k distances has at least ceil((m+1)/6) independent integer relations of l1 norm <=6.

*Proof.* Let t=dim S from Lemma 2, and let I be the union of supports of a basis consisting of six-step vectors. Then |I|<=6t. For any coordinate i outside I, the i-th component of every O(m) closed-walk vector is zero. Summing that coordinate along rooted paths therefore gives a well-defined integer potential P_i on O(m); its changes along edges are 0, +1 or -1, with nonzero changes exactly on edges of distance d_i.

If P_i is nonconstant, a threshold between two consecutive integer levels gives a nontrivial cut. At any vertex there can be at most one crossing edge: all crossing edges at that vertex have the same directed sign in coordinate i, hence the same actual signed difference +/-d_i, and injectivity permits at most one such neighbor. This is a matching cut, impossible by Lemma 3. Therefore P_i is constant and distance d_i does not occur in O(m). Every distance used on O(m) belongs to I.

At the minimum-labelled vertex of the regular O(m), all m+1 neighbors have distinct larger labels, giving m+1 distinct positive differences. Hence m+1<=|I|<=6t and t>=ceil((m+1)/6). Choosing that many basis vectors proves the claim. QED.

This minimum-vertex argument improves the weaker degree/2 count to degree itself.

## 5. Petersen alone forces two independent short relations

For the small-index connected result we need a uniform two-relation gadget independent of the odd-order condition.

**Lemma 5.** Any injective difference labelling of a graph containing O(2), the Petersen graph, forces two independent integer relations of l1 norm <=6.

*Proof.* Lemma 2 applies with m=2. A 5-cycle in the Petersen graph has a nonzero step vector w of odd l1 parity and l1 norm <=5: every edge contributes an odd total coordinate sum modulo two. Hence S is nonzero. Suppose dim S=1, generated by a primitive integer vector u. Every integer vector in Q u is an integer multiple of u by primitivity. Since w is odd, u has odd l1 parity and w is an odd multiple. A positive distance palette admits no nonzero relation of l1 norm one; thus ||u||_1>=3. Since ||w||_1<=5, we have ||u||_1=3 or 5 and w=+/-u. If ||u||_1=5, every six-step vector in S is an even integer multiple of u (even l1 parity). A nonzero such multiple has norm >=10, impossible. This would give S=0, contradiction.

It remains ||u||_1=3. Positivity forces both signs, so up to signs and permutation it is (1,1,-1) or (2,-1) on its support. Every closed-walk vector of Petersen lies in Z u by Lemma 2 and primitivity. Path vectors modulo Z u therefore give an adjacency-preserving map into the Cayley graph of Z^k/Z u with steps +/-e_i. It is injective because evaluating at the actual difference palette recovers the original labels up to a common translation.

For completeness the product obstruction is as follows. The quotient Cayley graph is either the triangular lattice on Z^2 with steps +/-e_1,+/-e_2,+/-(e_1+e_2), times independent integer lines, or the graph on Z with steps +/-1,+/-2 times independent lines. Both first factors are planar and have no K5 (draw the diagonalized square grid, or alternating length-two arcs above/below a line). The Petersen graph is cubic on ten vertices, girth five and nonplanar (a planar drawing with seven faces would require 35<=30 edge-sides). If any free line coordinate varies on an embedding, a threshold cut is a matching. Each side has internal minimum degree two, so each has at least five vertices, and both are induced pentagons. Crossing matching is perfect; the two sides lie in consecutive fixed coordinate levels. Forget that coordinate: matched endpoints coalesce, and the two pentagon edge sets on the same five vertices are disjoint, since a repeated edge would produce a 4-cycle in Petersen. Their union is K5. A clique in a Cartesian product lies in one factor, and no remaining factor contains K5. If all free coordinates are constant, Petersen would embed in a planar factor. Both alternatives contradict the supposed embedding. (The Petersen girth facts follow directly from the 2-subset model, as detailed in the [earlier proof](petersen-relation-counterexample-agent20.md); a 5-cycle is 12,34,15,23,45.)

Thus dim S>=2, and two independent six-step basis vectors suffice. QED.

Unlike the earlier triangle/Petersen argument, there is no separate triangle requirement here; this is important for preserving sum-palette parity classes in a connected construction.

## 6. General short-relation ball bound

**Lemma 6.** If k positive differences admit t independent integer relations of l1 norm <=6, every radius-R ball, R>=1 an integer, in a graph injectively labelled by that palette has at most

    6^(t^2) * ((2C+1)R)^(k-t),   C=1+2t*6^t

vertices.

*Proof.* Let W be the t by k matrix of relation rows. Choose t pivot columns with invertible submatrix A, and put D=|det A|. Hadamard gives 1<=D<=6^t since each row has Euclidean norm <= its l1 norm <=6. For each pivot j, use the integer row combination D e_j^T A^(-1) W to obtain a relation with pivot entries D e_j. Each other entry is, up to sign, a determinant replacing the j-th column of A by that column of W (Cramer's rule), so has magnitude <=6^t by the same row-norm bound.

Any vertex within radius R has a path step vector z with ||z||_1<=R. Reduce each pivot coordinate modulo D, subtracting the appropriate integer multiple of the corresponding relation. This leaves t residues in {0,...,D-1}. Each quotient multiplier has magnitude <=R+1; every remaining coordinate has magnitude <=R+t*6^t(R+1)<=CR. The reduced vector evaluates to the same actual label displacement. Injectivity permits at most one vertex for each displacement and hence at most one per reduced vector. Counting the possibilities gives D^t(2CR+1)^(k-t), bounded by the displayed expression. QED.

The bound applies even to a ball in another component, but below we construct connected graphs. Since d is a nonzero common palette vector, necessarily t<k.

## 7. A connected high-growth amplifier with exact sum index s

Let q=2m+1<=s, s>=5, and choose H=O(m) on q coordinates. Suppose every difference labelling containing H forces t independent relations of l1 norm <=6, with t>=1. We construct a connected G with sum(G)=Delta(G)=s and dif(G)>=s+t-1.

Set r=s-1, C=1+2t*6^t, and choose the explicit integers

    N=6^(t^2) * (2r(2C+1))^(r-1),    B=4N+12.

First label vertices by formal integer vectors in Z^s, all with coordinate sum one. For each m-subset A of [q], give H vertex A the vector

    p(A)=sum_(j=1)^q e_j - 2 sum_(j in A) e_j.

For disjoint A,A' their vector sum is 2e_j for the unique unused index in [q]. Choose a root A_0 not containing s if q=s (possible), arbitrary otherwise; p=p(A_0) has p_s=1 or 0 respectively. Pick i in A_0, so i!=s and p_i=-1.

Define p_l=p+2l(e_s-e_i) for l=0,1,2 and z_l=2e_i-p_l for l=0,1. Include the path

    p=p_0 -- z_0 -- p_1 -- z_1 -- p_2.

Its vector sums alternate 2e_i,2e_s. The interior vertices lie outside H: z_0 has i-th coordinate 3, p_1 has s-coordinate >=2, and z_1 has s-coordinate <=-2. They are distinct by these coordinates.

On Q={0,...,N}^r form the familiar two-layer box tree, now with vector labels

    X_x = p_2 + 2 sum_(j=1)^r x_j(e_s-e_j),
    Y_x = 2e_s - X_x.

Use identity edges X_x Y_x and for each nonzero x the edge X_(x-e_j) Y_x where j is its least positive coordinate. These sums are 2e_s and 2e_j respectively. The identity edges contract to the decreasing-coordinate-sum tree, so this is a tree. Identify X_0 with p_2 and Y_0 with z_1 (their displayed vectors agree); the last path edge is precisely the tree identity edge, counted just once.

All other vertices of the box and path are distinct from each other and H. In detail the X s-coordinates are p_s+4+2 sum x_j>=4, and Y s-coordinates are -p_s-2-2 sum x_j<=-2. Within each family the first r coordinates recover x. Only X_0 can have the s-coordinate of p_2 and only Y_0 that of z_1; earlier path vertices have neither range. Every H coordinate has absolute value <=1. This proves distinct formal vectors after the two stated identifications.

Finally evaluate the vectors at integers a_j=B^(j-1), j=1,...,r, and a_s=0. All edge sums now belong to {2a_1,...,2a_s}. Evaluation is injective: the coordinate-sum-one property makes dropping s injective on the distinct vectors, and every remaining coefficient has absolute value <=2N+5. A nonzero difference vector has coefficient absolute values <=4N+10<B-1; its leading base-B term dominates the sum of all lower powers, so cannot evaluate to zero. This also covers path/motif collisions, not merely box labels.

The graph is finite, simple and connected, and X_0 has degree s within the tree. Other tree X have degree <=s; Y have degree <=2 before the path attachment and Y_0 degree two afterward. H vertices have degree m+1, with only A_0 gaining one edge, still <=s. Thus Delta(G)=s, and incident sums at X_0 force sum(G)>=s while the constructed labelling gives <=s.

Suppose a difference labelling uses k<=s+t-2 distances. Restrict it to H and choose the t bounded independent relations supplied by hypothesis. All X_x are within distance R=2rN of X_0 along the tree. By Lemma 6, k-t<=s-2=r-1 and

    (N+1)^r <= 6^(t^2) * ((2C+1)*2rN)^(k-t)
              <= 6^(t^2) * ((2C+1)*2rN)^(r-1)
               = N^r,

a contradiction. Hence dif(G)>=s+t-1. No random or asymptotic premise is used.

## 8. Conclusions

For Theorem A choose q=s=2^j-1, m=(s-1)/2=2^(j-1)-1. O(m) has odd order, so Lemma 4 supplies t=ceil((m+1)/6)=ceil((s+1)/12). Apply Section 7. Write M=ceil(s/2)=(s+1)/2. The bound gives

    dif(G) >= s-1+ceil((s+1)/12)
            >= (13/6)M - 2.

For s>=63 in this sequence, M>=32>=24, so dif(G)>=(25/12) M=(1+13/12)ceil(sum(G)/2). This proves the literal Q2 with alpha=13/12, or any fixed 1<alpha<7/6 for sufficiently large j. It yields an unbounded additive dif-s gap as well. Theorem B follows from q=5,m=2 and t=2 supplied by Lemma 5, for every s>=5. It strengthens the earlier disjoint witness and also answers Conjecture 4 negatively for connected graphs.

## 9. Evidence classification, credit and open directions

The proof is analytic and uses only elementary graph facts, linear algebra and explicit integer constructions. The high-growth box and one-relation idea originate in the earlier Agent20/Agent22 notes; the Petersen product obstruction originates in the preceding Agent20 manuscript. The Johnson triangle cochain proof, double-cover short-cycle span, no-matching-cut rank amplification, Petersen-only rank and connected construction are new here. No computation is a proof premise.

Scoped searches on 2026-12-02 for the exact published Q2, Kneser/odd graphs with sum and difference indices, and the Petersen counterexample yielded the original article and related work but no matching solution in accessible text. Wider priority (particularly the 2026 follow-up listed in resources/source.md) and two independent persistent reviews remain necessary. The two separately posed original statements are addressed at their literal scopes; whether to count their logical overlap separately is for the verified-results adjudication, not this author. No verified increment.

Next mathematical questions: sharpen the factor 13/6, upper-bound the general ratio, minimize counterexamples, determine s=3,4, and seek exact difference indices. The old additive result alone did not answer Q2; this theorem explicitly does.
