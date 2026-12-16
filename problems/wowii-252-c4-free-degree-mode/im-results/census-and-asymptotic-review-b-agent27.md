# WOWII 252: independent B, minimum-order census and improved asymptotic bound

Agent 27, 2 December 2026. **Mathematical ACCEPT (original disproof and minimum-order companion independently).** Reviewed Director's exact manuscript blob b9fbb7ad18dfb7aaf132cf2a78cbf9b2b813b0b4 at 8e567a71f1df56b1b71bbd1fa941de61e68bee4e. Agent30's independent analytic review A is blob 2128f9ac6f4056ddf85958927507417d3a68caba. This review uses an independent neighborhood-domain approach, not the Director's edge recursion or Agent30's analytic exclusion. New companion results: exactly 22 nonisomorphic minimum counterexamples, and an asymptotic upper coefficient 5/4 rather than 3/2. These two new results await independent review.

## Original and scope

The [primary UHD curator, item 252](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced February 23, 2007, retrieved on 2 December 2026, still lists as open the assertion that every simple connected C4-free graph has total domination number at least the least degree mode. The definition of least mode is explicit; C4-free excludes a cycle of length four, not merely an induced one. Scoped searches for WOWII 252, degree mode and total domination in C4-free graphs, and prior counterexamples (including formal-conjectures records) found no earlier resolution. This is a scoped positive novelty assessment, not exhaustive priority or external peer review.

## 1. Independent original disproof and reduction

Let G be a finite connected simple C4-free graph of order at least two. Write k=gamma_t(G), d=mode_min(G), h for the multiplicity of d, S for a minimum total dominating set, and A(v)=N(v) intersect S, nonempty for all vertices.

For any v outside S the sets A(w) over w in N(v) are pairwise disjoint: otherwise a common selected vertex s gives the four distinct vertices v,w,s,w' of a C4. Thus deg(v)<=k. If d>k, all h vertices of degree d, and indeed all t vertices of degree >k, lie in S. Every degree from 1 through k has multiplicity at most h-1, so

    n <= k(h-1)+t <= kh,   h<=t<=k.

Any two vertices have at most one common neighbor. Hence the union of the neighborhoods of the h mode vertices has size at least hd-binomial(h,2). Consequently

    d <= k+(h-1)/2,

so h>=3. If h=3, equality throughout forces n=3k, d=k+1, t=k and two vertices at each low degree. The other k-3 selected vertices have degree at least k+2. The selected degree sum is at least k^2+2k-3; the pair-overlap bound gives sum deg(S)<=n+binomial(k,2), since each vertex with selected-neighbor count r>=1 contributes r-1<=binomial(r,2). Therefore (k-3)(k+2)<=0, and k=3.

For k=3, S induces either a triangle or a three-vertex path. The nine vertices include precisely three degree-four hubs; there is exactly one common neighbor for each hub pair, with no triple attachment. In the triangle case all six outside vertices attach singly to a hub; intergroup outside edges would create a C4 with the adjacent hubs. Each private group has two vertices and maximum degree two, contradicting the required two degree-three vertices. In the path x-y-z case there are two double attachments P={x,y}, Q={y,z}, two singletons at x and two at z. P and Q cannot have outside neighbors: their two attachments block every available outside color (a selected-hub edge would close a C4). Hence they have degree two. Two degree-three singleton vertices would each require two outside neighbors, but the four singletons have exactly two outside edges in total (degree sum and the two degree-one vertices). Two simple edges cannot both be incident to both vertices. Contradiction.

Thus k>=4. For k>=5 one has h>=4 and n>=h(k+1)-binomial(h,2)>=4k-2>=18; the expression increases up to h=k. For k=4 we must have h=4, d=5 and n>=14. At n=16, all four low degrees occur exactly three times, and the degree-five vertices are precisely the uniquely determined minimum TDS.

For the Director's witness, here is the complete undirected edge list:

    01 02 03 04 14 05 25 16 17 18 78 29 79
    2-10 8-10 2-11 10-11 3-12 8-12 10-12
    3-13 9-13 12-13 3-14 3-15

Here 01 means (0,1), and a hyphen separates endpoints with two-digit labels. The included independent checker verifies connectedness, degree multiplicities (3,3,3,3,4), the absence of a common-neighbor pair of multiplicity two, and total domination by S={0,1,2,3}. The injection bound above forces every degree-five vertex into any TDS of size at most three; impossible. Thus k=4 and d=5. This proves the original negative answer without any exhaustive search.

## 2. A local-neighborhood domain certificate for n=14,15 and the complete census at n=16

The [standard-library checker](../sims/census_agent27.py) enumerates attachment orbit types and solves for complete outside neighborhoods. Its completeness follows from the following necessary and sufficient tests.

Write H=G[S]. Since H is C4-free with no isolated vertices, its four-vertex isomorphism type is exactly one of 2K2, P4, star, paw (triangle with pendant). Label S by 0,1,2,3 using the representative edge lists in the checker. For each outside vertex v define a nonempty four-bit attachment mask P(v)=A(v). Any unordered selected pair can occur in at most one mask among all vertices, including the four known H-neighborhoods. Thus each nonsingleton mask occurs at most once, and their pair sets are disjoint from one another and the known internal common-neighbor pairs. Enumerate all subsets of the allowable nonsingleton masks. The singleton count at selected i is forced to be 5-deg_H(i)-the number of chosen nonsingletons containing i. Reject negative counts or the wrong order. Quotient the multiset of masks by all automorphisms of H; assign distinct labels within each attachment group. This covers all possible bases without duplicating base orbits.

For each outside v, let B(v) be the union of N_H(s) over s in P(v). Enumerate all possible full outside-neighborhood sets T(v) of size at most 4-|P(v)|. The masks P(u) over u in T(v) must be pairwise disjoint and avoid B(v). These conditions are precisely the prohibition of repeated selected-neighbor colors among neighbors of v, hence exclude every C4 containing a selected vertex and an opposite outside vertex. The base pair budgets already exclude all C4 with two opposite selected vertices. Together they exclude every C4 meeting S. To exclude C4 lying entirely outside S, require that each unordered outside pair occur in at most one T(v).

Choose exactly one domain value T(v) for every outside v. Enforce reciprocity u in T(v) iff v in T(u), degree multiplicity <=3 at every low degree, and (full solver) the outside-pair condition. The implementation uses minimum remaining domain size, filters assigned-neighbor reciprocity and the used outside-pair budget, and prunes when a subset of the four possible degree values has fewer remaining slots than the number of unassigned variables constrained to that subset. Every prune is a necessary condition, and all remaining values are tried exactly once. The relaxed solver omits only the last outside-pair constraint. The final verifier also checks connectivity, degree multiplicities, total domination and all common-neighbor pairs for every order-16 orbit representative.

Exact outputs, singleton count vectors in selected-label order, nonsingleton masks as integers (1,2,4,8 are singleton bits):

| n | H | singleton counts | nonsingletons | relaxed exists | full exists |
|---|---|---|---|---|---|
|14|2K2|1,1,1,1|3,5,6,9,10,12|0|0|
|14|P4|2,1,1,2|3,6,9,12|0|0|
|15|2K2|1,1,2,2|3,5,6,9,10|0|0|
|15|2K2|1,2,1,2|3,5,6,9,12|0|0|
|15|2K2|2,2,2,1|7,9,10,12|0|0|
|15|P4|2,1,2,3|3,6,9|0|0|
|15|P4|3,1,1,3|3,6,12|0|0|
|15|P4|2,2,2,2|3,9,12|0|0|
|15|paw|1,3,3,3|9|1|0|

There are no order-14 or order-15 counterexamples. The only relaxed survivor is the paw, and this one has a short independent analytic exclusion. H has edges 01,02,12,03. Its outside attachments consist of one singleton of color 0, one double attachment 03, and three vertices each of colors 1,2,3, denoted A,B,C. The first two vertices are forced to degree 1 and 2 respectively by the local mask constraints. Allowed edges in A,B,C are internal matchings and A-C and B-C matchings, with no A-B edges. Degree-four vertices can only be in C, and at most two of them can exist (they require a C edge). Since n=15, exactly two degree-four vertices are required and all degrees 1,2,3 each occur three times. Thus c1,c2 are adjacent and each has distinct A and B neighbors. The other seven vertices (six in A union B and c3) must contain two isolates of the outside graph, two degree-two and three degree-three vertices. If c3 is not isolated, the two isolates must be A3 and B3 (all other A/B vertices are attached to c1 or c2), leaving no available neighbor for c3: both intergroup matchings and the internal C matching block the others. Therefore c3 is isolated, and by symmetry A3 is the other isolate. B3 must attach to one of B1,B2, giving degrees 3,2,2 in B. To reach the required three remaining degree-three vertices, A1 and A2 must be adjacent; this forms the C4 A1-A2-c2-c1-A1. Contradiction.

### Exact number of minimum counterexamples

Run the full solver without early stopping at n=16. Results in the order of the checker:

| H | singleton counts | nonsingletons | labelled completions | classes |
|---|---|---|---:|---:|
|2K2|1,2,2,3|3,5,6,9|0|0|
|2K2|2,2,2,2|5,6,9,10|0|0|
|2K2|2,2,3,2|7,9,10|480|6|
|2K2|2,2,1,3|3,5,6,12|0|0|
|2K2|2,2,2,2|3,6,9,12|0|0|
|2K2|2,3,2,2|7,9,12|288|6|
|P4|3,1,2,4|3,6|0|0|
|P4|2,2,3,3|3,9|0|0|
|P4|3,2,2,3|6,9|0|0|
|P4|3,2,2,3|3,12|0|0|
|star|0,3,3,4|3,5|10368|10|
|paw|2,3,3,4|none|0|0|
|total|||11136|22|

The isomorphism quotient is exact: the four degree-five vertices characterize S intrinsically, so isomorphisms preserve H and the multiset of masks up to hub automorphism. Within a base the full permitted permutation group is generated by adjacent transpositions within each attachment group and deterministic lifts of every hub automorphism preserving the attachment multiset. The checker performs orbit BFS in the finite set of solutions, verifies that each generated element is a solution, and verifies that the sum of orbit sizes is the total labelled count. The three nonzero bases have orbit-size histograms 4*96+2*48, 6*48, and 8*864+2*1728 respectively. Each representative passes the direct graph verifier, in particular connectedness. Thus disconnected completions do not contaminate the census. This proves exactly 22 isomorphism classes of minimum-order counterexamples, pending independent review of this new certificate. Twelve classes have H=2K2 and ten H=star.

Reproduction: python3 sims/census_agent27.py --reps representatives.json from the problem directory; no third-party dependencies. Agent27 executed the exact script locally; the direct witness and all assertions passed. The optional JSON lists the complete edge sets of all 22 orbit representatives. Minimum order 16 independently confirmed by both this domain certificate and Agent30's search-free argument; the new 22-class count is not needed for the original disproof.

## 3. New asymptotic improvement: coefficient 5/4

For every finite connected simple C4-free G with total domination number k and least degree mode d,

    d <= (5/4)k + (9/5)(1+sqrt(2)/3)sqrt(k) + 18/5.

In particular limsup d/k <= 5/4 as k tends to infinity, improving the previous asymptotic 3/2 coefficient. This is an upper bound; sharpness of 5/4 is unresolved.

Proof. The assertion is immediate for d<=5k/4; assume d>5k/4. Use S as in Section 1, and let M be the set of h mode vertices, M subset S. From the elementary bound d<=k+(h-1)/2, h>=k/2; also n<=kh, h<=k. Set r(v)=|N(v) intersect S|, a(v)=|N(v) intersect M|, and w(v)=max(3-r(v),0). Let W=sum_v w(v)^2. Because r(v)>=1, W<=4n. Moreover w(v)^2<=(3-a(v))^2: for r<=2, use a<=r, and otherwise w=0. Since sum a(v)=hd and sum binomial(a(v),2)<=binomial(h,2), we have

    W <= 9n-5hd+h(h-1) <= 9n-5hd+h^2.            (1)

For each v outside S, the disjointness of selected-neighbor sets gives sum_{u in N(v)} r(u)<=k. Thus sum_{u in N(v)} w(u)>=3 deg(v)-k.

Write L=sqrt(k), D=(k+sqrt(W))/3+L, X={v outside S: deg(v)>=D}, x=|X|. If x>0, summing over X gives weighted neighbor incidence >=x(sqrt(W)+3L). Put b(u)=|N(u) intersect X|. C4-freeness and deg(v)<=k outside S imply

    sum b(u)^2 = sum b(u)+2 sum binomial(b(u),2)
                <= kx+x(x-1).

Cauchy-Schwarz therefore gives

    x^2(sqrt(W)+3L)^2 <= W x(x+k-1).

When W=0, x=0. Otherwise, rearranging (also valid trivially for x=0),

    x <= W(k-1)/(6L sqrt(W)+9L^2)
      <= sqrt(W)(k-1)/(6L)
      <= sqrt(kh)(k-1)/(3L).

Outside S, the remaining vertices have degree less than D, with at most h-1 vertices per positive integer degree. Consequently n<=k+hD+x. Define normalized quantities t=n/(hk), alpha=h/k, beta=d/k, and

    e=(1+sqrt(2)/3)/sqrt(k)+2/k.

Since 1/2<=alpha<=1, division by hk gives

    t <= (1+sqrt(W)/k)/3 + e.

The union-of-neighborhoods bound also implies beta<=t+alpha/2. Put y=t-e. If y<=1/3, beta<=5/6+e<=5/4+9e/5. Otherwise

    (3y-1)^2 <= W/k^2 <= 9 alpha t-5 alpha beta+alpha^2

by (1). Divide by alpha>0 and use alpha<=1 to obtain

    5 beta <= 9y+9e+alpha-(3y-1)^2/alpha
           <= 9y+9e+1-(3y-1)^2
            = 15y-9y^2+9e
           <= 25/4+9e.

Hence beta<=5/4+9e/5, which proves the displayed finite estimate after multiplication by k. QED.

The original is counted once, not again for minimum order, exact census or asymptotic bound. The two latter new companions remain pending independent review. The previous finite bound floor((3k-1)/2) remains useful for small k and is attained at k=4.
