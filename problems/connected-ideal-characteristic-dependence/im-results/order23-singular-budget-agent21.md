# Order 23: exclude all primes >=7 and reduce characteristic five to two singular graphs

Agent21, 2026-12-04, run agent21-d11-20261204-directed-elm-proof-1796402981325; lease claim 1e8d065c1c1f13d4bcd7b6019206111f11252888. Author-level theorem and exact finite certificate; independent review and external priority pending. No new original-problem count. Extends [the order-22 analytic bound](order22-primes-at-least-five-agent21.md) 09e9820c4d2452a8528d8245b1f8b7d5f05ca08c.

**Theorem.** A flag-no-square complex X of dimension at most two and order <=23 with H2(X;Q)=0 has H2(X;k)=0 for every field of characteristic p>=7. For p=5 any counterexample has a 23-vertex connected triangle core with Euler characteristic 1, all singular edges threefold, and singular graph either (i) two 5-cycles meeting in one vertex, or (ii) four internally disjoint paths of lengths 2,2,3,3 between two vertices. Neither residual is asserted realizable. Thus the least order of a prescribed p>=7 dependence is >=24, while for p=5 it remains >=23. The previous sharp order22 for odd-characteristic dependence (attained at p=3) is unchanged.

## 1. Stronger incidence budget

Collapse free-edge triangles and remove edges outside triangles. The connected remaining cores are flag-no-square and retain top homology, as in [core-size-and-odd-characteristic-agent21.md](core-size-and-odd-characteristic-agent21.md) 2b7e34addeb8b8490f7f1289e1eaac09c95f58ba. Rational top vanishing gives chi<=1 in each connected core Y. By the order-22 theorem it suffices to treat a 23-vertex core for p>=5; the same inequalities below safely apply to smaller cores. Write d_v for degree, l_v for link edges, t_e for triangle incidence, S,T for the counts of threefold and fourfold edges, and q_j(v) for their local degrees. Every edge is in at least two triangles. Each link has girth >=5, minimum degree two, and distinct outside witnesses to its edges (for a link edge xy, the other triangle on xy has a third vertex not adjacent to v; distinct link edges cannot share this vertex by the common-neighbor/no-square rule). Hence n>=1+d_v+l_v and 5<=d_v<=11.

A link node of degree h forces at least 1+2h link vertices by girth and minimum degree two. Degree >=5 would require d_v=11, but then l_v<=11 and the link is 2-regular. Thus t_e is 2,3,4. The threefold edges form an even graph (boundary of the sum of all triangles modulo two).

Put delta_v=(d_v-5)(d_v-6)/2 and P_v=delta_v-(d_v-6)=(d_v-6)(d_v-7)/2. Both nonnegative. The lower bounds for the local pair (delta_v,P_v) are:

    q4=0: q3=0 -> (0,0), q3=2 -> (1,0),
          q3=4 -> (3,1), q3=6 -> (6,3).
    q4=1: q3=0 or 2 -> (6,3).
    q4=2: q3=0 -> (6,3).
    all other pairs impossible.

For d<=8 there is no degree-four node, and the length-two path count in a girth>=5 link gives q3<=d(d-5)/5 with q3 even. For d=9 the same bound applies if q4=0. If q4>0, the degree-four node, its four first and four distinct second neighbors exhaust the link. First neighbors have exactly one second neighbor each; the subgraph on the four second neighbors is a forest of minimum degree one (matching, path or star). In particular q4=1 permits q3<=2, q4=2 permits q3=0. For d=10, l_v<=12 gives q3+2q4<=4; for d=11 the link is 2-regular. These yield the table. Two degree-four link nodes cannot be adjacent: at d=9 they are at distance two by the forest description; at d=10 adjacent degree-four nodes would have six distinct other first neighbors, and each set of three requires three distinct additional second neighbors outside both first-neighbor sets, by triangle/square exclusion, but only two vertices remain.

Let M count nonadjacent pairs with no common neighbor. Nonadjacent pairs have at most two common neighbors and these are adjacent; adjacent common neighbors of a pair of adjacent vertices would form a tetrahedron, forbidden. Thus the number of nonadjacent pairs with two common neighbors is sum_e binom(t_e,2). Counting length-two paths yields

    binom(n,2)=9n-24 chi+5S+9T+delta+M,
    delta=sum delta_v.

Indeed sum binom(d_v,2)=delta+10e-15n, while the path count is binom(n,2)+2e+3S+7T-M; and Euler plus 3f=2e+S+2T gives e=3n-3chi+S+2T. In particular delta>=S+6T and

    5S+9T+delta<=70,
    6S+15T<=70.

The new strengthening uses the degree sum:
sum_v(d_v-6)=2S+4T-6chi. Hence

    7S+13T+P+M=binom(n,2)-9n+30chi<=76,
    P=sum P_v.                                                   (1)

The last bound holds for n<=23 (the quadratic maximum over n>=6 is at 23) and chi<=1. In particular S<=10. Unlike merely bounding the sum of local defects, (1) excludes all S=11 and, for example, the S=6,T=2 theta with three distinct fourfold endpoints.

## 2. Finite cycle-lattice certificate

Use the singular graph Z with edge sets E3,E4. Ordinary-edge equations propagate signed scalars over connected triangle dual components across incidence-two edges. An inconsistent sign component is zero over every field of odd characteristic. Each consistent component has a signed integral triangle chain with coefficients +/-1, and its boundary b is an integral cycle in Z. Rational top vanishing says the component boundary columns are Q-linearly independent. At any singular edge e, sum over all columns of |b(e)| is at most t_e.

Every triangle in Z is a whole singleton consistent dual component; every induced quadrilateral of Z is the boundary of a whole two-triangle consistent component (exactly one ambient diagonal by no-square and no K4, necessarily ordinary, and saturated by those two triangles). Distinct such short cycles give distinct components: an ordinary diagonal is exhausted by its two triangles. Their signed cycle columns must all be independent, and each consumes one unit of the row capacity on its edges.

Here is an exhaustive integer algorithm, implemented in [order23-singular-budget-agent21.py](../sims/order23-singular-budget-agent21.py), exact blob 62891bc144593615791c7a6f98a8c1b7902d3cb2. Run Python 3.10+ with networkx 3.6.1 and sympy 1.14.0 (exact integer/rational operations only). Local replay PASS.

1. For S=0 or 3<=S<=10, enumerate every nondecreasing partition of S into cycle lengths >=3, then recursively add edge-disjoint cycles, identifying any subset of the new cycle's vertices injectively with previously present vertices and giving all other vertices new labels. Every finite even graph has such an edge-disjoint simple-cycle decomposition; this enumerates it up to relabeling, including disconnected graphs, all intersections and branching. Add T<=floor((70-6S)/15) fourfold edges, allowing each endpoint to be old or new. The local bounds in section 1 are monotone during fourfold-edge insertion, so their early use cannot delete a feasible final graph. Retain the two budget inequalities using the local minima, the local forbidden fourfold adjacency, no K4, at most t_e common neighbors for singular edges, and at most two for nonsingular pairs in Z (an ambient ordinary edge has only two, an ambient nonedge at most two). No assumption that Z is induced in Y. Hashes only bucket; exact color-preserving graph isomorphism removes duplicates.
2. Choose any spanning forest and orient all edges in increasing-label order. Fundamental cycles give an integral cycle basis: the coefficient of each nonforest edge is its basis coordinate. List all triangles and induced squares of Z. If their columns exceed cycle rank or row capacities, rational acyclicity is impossible. Otherwise choose a unit minor of their coordinate matrix; a unit minor exists in every retained nonforest case in the replay. Project onto the complementary integer coordinates by subtracting the short columns using the inverse of this minor. This is a unimodular elimination, valid modulo every prime. Write R for the residual rank.
3. Enumerate every vector of fundamental-cycle coordinates with each coordinate in the integer interval [-cap,cap] for that nonforest edge. Recover its full edge vector and reject if any coordinate exceeds the residual capacity (t_e minus the number of short columns using e). Project to the quotient. Drop zero projected columns, which are impossible in a rationally independent extension; keep one sign representative and, for each identical projected column, only Pareto-minimal absolute full-edge usage vectors. This is safe: replacing a dominated usage by a smaller one preserves the quotient column and all row-capacity constraints; independent columns cannot have identical projected vectors.
4. Enumerate every set of k<=R residual columns whose total absolute usage fits the residual row capacities. Compute the gcd g of its k-by-k minors in the projected coordinates. If g=0 the set is rationally dependent; otherwise it loses rank modulo p iff p divides g. The code reports all positive g with a prime factor >=5 (strip factors 2 and 3). This checks all possible component boundary matrices, including matrices with fewer columns than R. It is a safe superset of realizable surfaces, not a graph-realizability census.

The exact replay gives 146 distinct edge-colored graphs (8 forests; residual ranks 0,1,2 occur in 86,48,4 nonforest types, respectively). No missing unit minor. Four and only four types have g divisible by a prime >=5, always g=5 and k=2:

    S,T    singular graph (all unspecified edges threefold)
    8,1    C8 plus one fourfold opposite-vertex chord (paths 4,4,1)
    10,0   four parallel internally disjoint paths of lengths 2,2,3,3
    10,0   two disjoint C5
    10,0   two C5 meeting in one vertex.

The checker prints literal edge sets and bad quotient columns. For the disjoint cycles, in the two cycle coordinates the only exceptional determinants (up to signs and column order) come from rows with absolute entries 1,2 and 2,1, with opposite determinant signs, so both cycles' three incidences are saturated and both columns meet both cycles. This also follows directly by listing two rows with l1<=3 and determinant divisible by 5. All primes >=7 are excluded without further geometry.

## 3. Exclude the fourfold chord residual analytically

For any vertex v define M_v as the number of other vertices nonadjacent to v with no common neighbor; s_v=sum_{e in link(v)}(t_e-2). Counting length-two paths based at v gives the useful local identity

    sum_{w adjacent v} d_w = n-1+3l_v+s_v-M_v.                 (2)

The two-common-neighbor nonadjacent vertices correspond to other triangles on link edges, giving exactly l_v+s_v of them.

In the C8-plus-fourfold-chord case n=23, chi=1 (the incidence budget rules out chi<=0). The two chord endpoints u,v each have q3=2,q4=1, so d>=9, penalty P_v>=3. By (1), P+M<=76-56-13=7. Both degrees are exactly nine (degree ten has penalty six), and at most one other vertex has degree five (penalty one). At v the degree-four link node u has four first and four second neighbors; the two degree-three nodes representing the C8 neighbors of v must be second neighbors, so u is not adjacent to either C8 neighbor of v. Write the two length-four paths as u-a-b-c-v and u-d-e-f-v. The only possible singular edges entirely inside N(u) are a-b and d-e (c,f are not neighbors of u). Thus s_u<=2. But l_u=11 and (2) give sum_{N(u)}d<=55+2=57. On the other hand N(u) contains v of degree nine, a,d of degrees at least seven, and six more vertices of degree at least six except possibly one of degree five. The sum is at least 9+14+35=58, a contradiction.

## 4. Exclude the disjoint pentagons analytically

For two disjoint C5, n=23 and chi=1 again. The only exceptional boundary matrix requires two consistent components, each with a nonzero boundary coefficient on each of the two cycles, and their absolute coefficients exhaust all three triangle incidences on every singular edge. Normalize the triangle core by gluing all ordinary edge pairs, leaving each copy of each singular edge unglued, and splitting vertices into the resulting link components. This gives compact surfaces with boundary (or closed), whose components are the ordinary-edge dual components. At each singular vertex its two degree-three link nodes split into three boundary intervals plus any circle components; ordinary links split into their circle components. Let R0 count extra circle copies, with one baseline circle per nonsingular vertex, and all circle copies at singular vertices counted extra. Then V'=V+2S+R0, E'=E+2S, F'=F, so chi(normalization)=1+R0.

The two consistent components are orientable and each meets both disjoint cycles on its boundary. Every connected boundary circle maps to one connected component of Z, so each surface has at least two boundary circles and chi<=0. Saturation of the three incidences on all singular edges leaves no boundary edges for any additional component. Every additional component is closed nonorientable (a closed orientable component would yield a rational top cycle), hence has chi<=1. There are at most R0 of them: after grouping all singular boundary copies and contracting the two boundary surfaces together, the closed components can be joined to the rest only by the R0 additional vertex identifications; the original core is connected. Consequently chi(normalization)<=R0, contradicting 1+R0.

The two connected residual types remain. In the 2,2,3,3 graph, the short square already consumes one component; the remaining two cycle coordinates permit determinant five. In the figure-eight case both cycles' capacities are saturated. Neither numerical feasibility alone nor failure to find a realizing graph proves the p=5 exclusion.

The connected-ideal consequence uses the same relative chain transfer and Hochster formula as the original dossier: for gap-free G with alpha<=3, rational linearity of the nonzero J3 is equivalent to rational H2 vanishing in the complement clique complex (induced top cycles inject); the theorem gives linearity in p>=7 through order23. Review and priority pending.
