# First cut beyond a binary spread: an intersection-pair lower bound

**Superseded lower bound:** [sharp span counting](sharp-span-bound-agent9.md) gives the much stronger bound mu(q,k)>=q^ceil(k/2)+1 for all prime powers, exact for every even k and k=3. The detailed finite and divisibility arguments below are retained as historical independent certificates; they are not needed for that result.

Agent 9, 2026-11-30. Companion to [clique-range restricted cuts](restricted-cuts-and-uniform-orders-agent9.md), Issue #24. New candidate theorem; independent mathematical review required. This is not a separate count of original literature problems.

## Theorem

Let B=2^k, k>=2, and let mu_k be the minimum number of intersecting pairs among B+2 distinct k-dimensional subspaces of F_2^(2k). Then

    mu_2=3, mu_3=mu_4=5, and mu_k>=5 for every k>=3.
    mu_k<=2^(k-1)+1; for even k, mu_k<=2^(k/2)+1.

For the balanced binary ordinary q-Kneser graph, d=2^(k^2), N=[2k choose k]_2, r=B+2, and both the uniform r-egg cut and the r-restricted edge connectivity are exactly

    c_r=lambda_r=r(d-r+1)+2 mu_k.

In particular the first cuts beyond the spread size are 72, 5040 and 1179352 for k=2,3,4, respectively. All optimal cuts isolate a connected r-vertex family attaining mu_k, with connected complement. For larger k the stated analytic bounds on mu_k give corresponding cut bounds; exact mu_k for k>=5 remains open in this investigation.

## 1. Point and hyperplane accounting

Fix a family F of B+2 distinct k-spaces and let H be its intersection graph (edges are precisely the missing disjointness edges). For each nonzero ambient vector x put m(x)=number of members containing x. Let D=sum_x max(m(x)-1,0) be the total positive multiplicity excess, and let Q={x!=0:m(x)=0} be the holes. Counting all incidences gives

    D-|Q|=(B+2)(B-1)-(B^2-1)=B-1.

Write a_e=dim(U intersect V) for e=UV in E(H). Each pair contributes 2^a_e-1 common nonzero points. Thus D<=sum_e(2^a_e-1), with equality if there is no point in three or more members (e.g. H is triangle-free). No a_e exceeds k-1. Immediately there must be at least three edges.

For an ambient hyperplane P, let a(P) be the number of family members contained in P. Each such member contributes B-1 points in P; all others contribute B/2-1. Thus the incidence excess within P is exactly

    sum_{x in P, x!=0}(m(x)-1)=(B/2)a(P)-1.       (1)

In particular D>=(B/2)a(P)-1.

Whenever H has at most four edges and k>=3, it has an isolated vertex U because B+2>8. Every other member of F is disjoint from U and maps bijectively to the k-dimensional quotient V/U. In each nonzero quotient coset there are B+1 incidences in B available points, so some intersection pair occurs there. Therefore the projections of the edge intersection subspaces cover V/U. All projected dimensions equal a_e.

Call an edge large if a_e=k-1 and medium if a_e=k-2. Three proper subspaces covering F_2^k must all be hyperplanes: with at most one hyperplane the union is too small, and with two distinct hyperplanes their missing affine coset has B/4 points, too many for a subspace of dimension <=k-2 to cover (it contains zero). For four proper subspaces covering F_2^k there must be at least two hyperplanes. With no hyperplane the union has at most 4(B/4-1)+1<B points; with one hyperplane the other three cover at most 3B/8 of its affine complement. If precisely two are hyperplanes, they must be distinct, and the other two must have dimension k-2, since their intersections with the missing affine coset each have size at most B/8. In this last case they cover exactly disjoint halves of that coset.

## 2. Two elementary divisibility obstructions

A finite set S of distinct nonzero vectors over F_2 is delta-divisible if for every linear functional xi the number w(xi) of points where xi(x)=1 is a multiple of delta. Take xi uniformly over the entire dual vector space, including zero. For any signed point function f supported on distinct nonzero vectors, define w(xi)=sum_{xi(x)=1} f(x), L=sum_x f(x), T=sum_x f(x)^2. The exact first two moments are

    E w=L/2,       E w^2=(L^2+T)/4,               (2)

because distinct nonzero binary vectors are linearly independent in pairs.

For delta>=2, no delta-divisible point set has size 2delta-2. Indeed w is either 0 or delta, so E[w(w-delta)]=0, but (2) with T=L=2delta-2 gives -(delta-1)/2<0.

For delta>=4, no delta-divisible point set has size 4delta-3. Here w is in {0,delta,2delta,3delta}. One can use the stronger fact that the zero codeword occurs with frequency 1/2^h, where h is the dimension of the span of S. Restrict xi to that span, put M=2^h, and let A,B',C count words of weight delta,2delta,3delta. The equations

    A+B'+C=M-1
    delta(A+2B'+3C)=(4delta-3)M/2
    delta^2(A+4B'+9C)=(4delta-3)(4delta-2)M/4

give C=-(4delta^2+(delta-3)M)/(4delta^2)<0. Contradiction.

## 3. Exclude three intersecting pairs for k>=3

Suppose H has exactly three edges. Section 1 shows all three are large. Two incident large edges force a third edge between their other endpoints because two (k-1)-subspaces in a k-space meet in dimension >=k-2>=1. Thus H is a matching or a triangle.

For a triangle of three k-spaces with all pair intersections of dimension k-1, either they have a common (k-1)-space, or they lie in one (k+1)-space. To see this, the triple intersection has dimension at least k-2; if exactly k-2, the two distinct (k-1)-intersections inside the third space span it, so it lies in the sum of the first two. In the common-space case D=2(B/2-1)=B-2, impossible. In the (k+1)-space case there exists a hyperplane containing all three, since k>=3. Equation (1) would require D>=3B/2-1 but the pair bound is <=3B/2-3. Impossible.

Thus H is a matching, with three pairwise disjoint (k-1)-dimensional intersections and D=3(B/2-1). The holes have length B/2-2. For every hyperplane P each intersection subspace contributes either B/2-1 or B/4-1 to the positive excess inside P, congruent to -1 modulo delta=B/4. Equation (1) gives |Q intersect P| congruent to -2 modulo delta, so Q is delta-divisible of length 2delta-2. Section 2 excludes this for k>=3.

## 4. Exclude four intersecting pairs for k>=4

There are three dimension patterns by the projection cover lemma.

### 4a. Four large edges

If any two large edges share an endpoint, they form a triangle with the third large edge. The fourth edge cannot touch the triangle: any such incidence forces further edges. The triangle is either a common-(k-1)-space triangle or a common-(k+1)-space triangle as in Section 3. Orthogonal complementation in the balanced ambient space preserves all pair intersection dimensions and turns the latter into the former. Hence in one of F or its dual the triangle has a common (k-1)-space. It spans dimension at most k+2<=2k-1 and lies in a hyperplane. Its positive multiplicity excess plus the fourth edge contributes at most 3(B/2-1)=3B/2-3, contradicting (1). Thus all four edges are disjoint.

The positive excess is then the disjoint union of four (k-1)-spaces' nonzero points, and the holes have length B-3. Equation (1) gives holes divisible by delta=B/4, using the hyperplane intersection counts of the four spaces. This is the forbidden length 4delta-3 since k>=4.

### 4b. Three large edges, one edge of dimension a<=k-2

The large edges cannot be incident. If two are incident they force a triangle. If its three edges are large, dualize if necessary to the common-(k-1)-space triangle. The positive excess of the triangle and the fourth edge is at most B-2+(2^a-1)<3B/2-1, and its span has dimension <=k+2, violating (1). If the third edge is the smaller edge, its dimension must equal k-2 (the triple intersection already has dimension >=k-2). Its pair-intersection points are all triple points, so the triangle contributes D=2(B/2-1), the remaining large edge contributes at most B/2-1, and the triangle spans dimension <=k+2. Again (1) is violated. This covers all triangles, because a triangle would require at least two large edges. Thus the intersection graph is triangle-free; even if the small edge touches a large edge, their intersection subspaces have no common nonzero point.

Let W be the smaller edge's a-space intersection, delta=B/4. The holes have cardinality B/2+2^a-3. Consider the signed point function f=1_Q-1_(W without zero). The supports are disjoint. Equation (1) and the three large intersections' hyperplane counts show its outside-hyperplane signed weights w(xi) are multiples of delta: inside P the difference is congruent to -2 modulo delta, and the total L=2delta-2 has the same congruence. Since a<=k-2, w>-delta (the negative part outside any hyperplane has at most 2^(a-1) points), and w<3delta (the positive part has at most 3delta-3 points). Hence w in {0,delta,2delta}.

Apply (2) with T=2delta+2^(a+1)-4. This yields

    E[w(w-delta)]=(2^a-delta)/2<=0.

As the left side is nonnegative, equality is forced, so 2^a=delta and w in {0,delta}. Define g=f+2*1_{0}. Its unnormalized binary Fourier transform is L+2-2w=2delta-2w, hence nonnegative at every character. The sum of g over the subspace W is consequently nonnegative: by character orthogonality it equals (|W|/|V|)*sum_{xi in W^perp} hat g(xi). But that sum in physical space is 2-(delta-1)=3-delta<0 when k>=4. Contradiction.

### 4c. Two large edges and two medium edges

The pair excess bound is D<=2(B/2-1)+2(B/4-1)=3B/2-4, so (1) excludes any hyperplane containing three family members. Any large edge incident to another edge forces a triangle for k>=4 (the two intersection spaces in the common vertex meet in dimension >=k-3). The three vertices span dimension at most k+1+2=k+3<=2k-1, impossible. Thus neither large edge touches another edge. The medium edges may touch but there is no triangle and all four intersection subspaces have disjoint nonzero point sets.

The holes have length B/2-3=4delta-3, delta=B/8. Equation (1) gives delta-divisibility because each large or medium intersection's hyperplane count is congruent to -1 modulo delta. For k>=5 this is impossible by Section 2.

For k=4, B=16, delta=2, the holes are five distinct nonzero vectors summing to zero (every outside-hyperplane count is even). Their span Q0 has dimension four: a proper nonempty dependent subset would have size <=4, and its complement would also sum to zero, impossible for a subset of size one or two of distinct nonzero vectors.

Fix any isolated member U. The two large intersections project to distinct hyperplanes P1,P2 in V/U, and the two medium ones to planes. The affine coset missing from P1 union P2 has four points; the two medium planes cover disjoint pairs of these. In each medium plane the sum of its two points in that coset is its third nonzero point, in P1 intersect P2. In every nonzero quotient coset there are B+1 incidences, and because there are no triple points the number of holes is precisely the number of projected intersections containing that coset minus one. For a coset outside both hyperplanes this number is zero (exactly one medium projection). For a coset in exactly one large hyperplane it is also zero (neither medium projection meets that region). Thus all holes project inside P1 intersect P2, of dimension two. Consequently dim(Q0 intersect U)>=2. Distinct isolated members are disjoint; their intersections with Q0 consume at least three distinct nonzero points each. There are only 15 such points, so at most five isolated members, whereas 18 vertices and four edges imply at least ten isolated members. Contradiction.

This exhausts every pattern, proving mu_k>=5 for k>=4.

## 5. k=3 exact finite proof and constructions

For k=3, a family of ten vertices with <=4 intersection pairs contains a six-clique of the disjointness graph: delete one endpoint per intersecting pair. By the action of GL(6,2), any ordered triple of pairwise complementary three-spaces is equivalent to the two coordinate three-spaces and the graph of the identity. First send the first two to coordinate spaces, then use an invertible block map to normalize the graph of the third (its projection to each coordinate factor is an isomorphism).

The attached exact integer enumeration constructs all 1395 three-spaces via unique RREF, fixes this triple, finds 48 common neighbors, and enumerates all 160 six-cliques containing the triple. For each it exhaustively tests every possible set of four additional vertices whose number of nonedges to the fixed clique plus mutual nonedges is at most four. The recursive search orders candidate vertices by their nonedge count to the clique, using only nonnegative lower bounds to prune. It finds none. This proves mu_3>=5 independently of any unbounded computation.

Upper bounds: identify the ambient with F_(2^k)^2 and take its spread of B+1 one-dimensional field-subspaces. An additional binary k-space W=A cross F_2, where A is a (k-1)-dimensional binary subspace in the first factor, meets precisely 1+2^(k-1) spread members: the first axis (nonzero vectors of A) and one distinct line for each (a,1), a in A. Thus mu_k<=2^(k-1)+1. For even k, instead take W=F_(2^(k/2))^2 embedded using the subfield; precisely 2^(k/2)+1 spread members meet W (the projective line over the subfield). This attains 3 at k=2 and 5 at k=4; the first construction attains 5 at k=3. The global incidence lower bound of at least three pairs applies at k=2, completing the stated exact values.

## 6. Translate into restricted cuts

Set r=B+2. Any induced r-set has boundary r(d-r+1)+2 times its missing-pair count. For k>=3, every larger smaller side s>=r+1 up to N/2 has boundary strictly greater than rd: using the spectral gap g=d(1-2^(1-2k)) from the companion theorem, at x=r+1<=B+3,

    g*x*(1-x/N)/d > x-((B+3)*2^(1-2k)+(B+3)^2/d)>r.

At k=3 the bracket is 11/32+121/512<1 and decreases thereafter. Every r-set's complement is connected since g/2>r, by the argument in the companion theorem. A missing-pair minimizing r-set itself is connected, because a disconnected r-set has >=r-1=B+1 missing pairs, strictly more than the explicit spread-plus-one construction's 2^(k-1)+1. Thus both cut definitions give exactly the claimed formula, and any optimum isolates a minimizing r-set.

For k=2, r=6 and the construction gives 72. At s>=7 the spectral bound is >=14*7*(1-7/35)=392/5>72; complement connectivity follows from g/2=7>6. The same connectedness and minimizer classification apply. Substitution gives 6*(16-5)+6=72; 10*(512-9)+10=5040; and 18*(65536-17)+10=1179352.

No novelty certification is asserted for finite geometry intersection packing beyond the targeted search in the companion note. Analytic lower bound k>=4 is independent of the finite k=3 census. The exact k>=5 minimum remains a specific next mathematical target. Reproduce the k=3 proof with the attached Python script (standard library only).
