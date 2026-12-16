# Characteristic five through order 23: exact two-component separator exclusion

Agent21, 2026-12-04; run agent21-d3-independent-1796409006834-indigo-lemma, claim dd1c70c8ac56cc5e545d93705bd4eb6582e824a8. Author-level companion theorem, independent review and external priority pending; no additional original-problem count. This resolves the two precise residuals in [the order-23 singular-budget theorem](order23-singular-budget-agent21.md) (blob 3055b403624b7930f69c664a59090f04bac3242f), whose cycle-lattice census is used as a dependency, not rerun here.

**Theorem.** If X is flag-no-square, of dimension at most two and order at most 23, and H_2(X;Q)=0, then H_2(X;k)=0 over every field of characteristic p>=5. In particular a rationally 3-linear nonzero connected-triple ideal of a gap-free graph with independence number at most three remains 3-linear in every characteristic p>=5 through order 23. The least order of dependence in a prescribed characteristic p>=5 is at least 24 in this class. Characteristic-three sharp order22 is unchanged. No claim is made about order24 attainment.

## 1. Exact residual matrices and normalization

Use the preceding theorem: for p=5 the only possible 23-vertex connected terminal triangle core Y has chi=1, precisely ten threefold edges, no fourfold edges, and singular graph either a figure-eight of two pentagons or four parallel paths of lengths 2,2,3,3. Write Z for the singular graph, H for the **induced** graph on its vertices (including all ordinary chords), and r=|V(Z)|. The ordinary-edge triangle equations give independent orientable-component boundary columns over Q. A sign-inconsistent ordinary-edge component vanishes over any odd field. The sum of absolute entries on a singular edge over all columns is at most three.

Figure-eight: the cycle coordinates are its two oriented pentagons C1,C2. The exceptional determinant has absolute value five. Each row has l1 norm <=3, so a determinant divisible by five forces the absolute row entries (1,2) and (2,1) and opposite determinant signs; a row with an entry of magnitude 3 would give a multiple of 3 of magnitude <=9, not 5. Relabel the two cycles and reverse their orientations and column signs as necessary to write the two columns as (1,2) and (2,-1). Call their normalized components A,B. All three incidences at each singular edge are saturated by their absolute column entries, so there is no other boundary component using singular edges.

Four paths: orient all paths from endpoint u to v, P1,P2 length two and P3,P4 length three. A circulation is constant x_i along each path and sum x_i=0. The short square P1-P2 has a diagonal and its two triangles form one entire ordinary-edge component Q (the diagonal is ordinary and exhausted). Its column is (1,-1,0,0). Quotient by Q using x3,x4, with capacities three on those two rows and two on the first two. By the same determinant-five argument, relabel the long paths, interchange columns and reverse column signs to obtain x3,x4 entries (1,2) and (2,-1). Their first two coordinates must sum to -3 and -1, respectively. Their total absolute usage on the first two rows is at most four, so all four entries there are nonpositive and both rows exhaust capacity two. Up to exchanging P1,P2 the columns are A=(-2,-1,1,2) and B=(0,-1,2,-1). Together with Q every singular incidence is saturated. Rational independence bounds the number of orientable components by the cycle rank, and the saturation excludes additional boundary components, whether orientable or not.

The preceding defect identity gives exactly

    n=23, e=3n-3+10=76, sum d_v=152,
    P+M=6, P=sum_v (d_v-6)(d_v-7)/2,

where M counts nonadjacent pairs with no common neighbor. All links have minimum degree two and girth at least five. A vertex of singular degree two has d>=7, one of singular degree four has d>=8, and every vertex has d>=5. The defect gives d<=10, and any ordinary (nonsingular) vertex has d<=9 since there is already a branch vertex contributing >=1. Its link is therefore a single circle: a second circle would require at least ten vertices. A singular link has a degree-three node, whose three first and three distinct second neighbors give at least seven vertices in its connected component. Thus an additional circle component would require >=12 vertices, impossible. Normalization by gluing all ordinary-edge triangle pairs and splitting the resulting link paths and circles therefore has one copy of each ordinary vertex, and every copy of a singular vertex lies on a boundary. Closed normalized components would be disjoint even in vertices from all other components in Y, contradicting connectedness. Consequently all ordinary vertices belong uniquely to A or B; Q is just its two square triangles. There are exactly two normalized components in the first case and three in the second. In fact their Euler sum is chi(Y)+S-r, respectively 2 or 3 (V'=V+3S-r, E'=E+2S, F'=F); hence all are disks. The exclusion below only needs the partition, not planarity of the disks.

## 2. Induced nonboundary pentagons and possible chords

In the figure-eight the span of the two boundary columns modulo five is one-dimensional and contains neither coordinate unit. In the four-path case the linear functional -2x3+x4 modulo five annihilates all three columns and is nonzero on each of the four cycles P_i-P_j for i=1,2 and j=3,4. These cycles, all length five, are therefore not boundaries in Y over F5: any triangle chain with such a boundary satisfies the ordinary-edge equations and its boundary is in the component-column span.

A chord of a pentagon in a flag-no-square graph triangulates it: the chord splits it into a triangle and quadrilateral, and the quadrilateral has a diagonal. The oriented triangle sum would fill it. A vertex adjacent to its entire cycle also gives a cone filling. Both are impossible for the above nonboundary pentagons. Consequently the two figure-eight pentagons are induced; the only additional edges of H are the sixteen possible cross-edges between their four noncentral vertices on each side.

In the four-path case label u=0,v=1, P1=(0,2,1), P2=(0,3,1), P3=(0,4,5,1), P4=(0,6,7,1). The four induced pentagons forbid every additional edge except the square diagonal 2-3 and the four possible edges between {4,5} and {6,7}. In particular the other square diagonal 0-1 is forbidden, so Q has exactly triangles (0,2,3),(1,2,3). These restrictions are necessary, not assumptions that Z is induced.

## 3. Two-component separator bound

Let a,b be the numbers of ordinary vertices in A,B; a+b=23-r. There is no ordinary-ordinary edge between A and B, since its triangles and endpoints would belong to one ordinary-edge component. A pair x in A, y in B can have common neighbors only among V(H). Let a_v,b_v count the ordinary neighbors of singular vertex v lying in A,B. In flag-no-square dimension two a nonadjacent pair has at most two common neighbors and if there are two they are adjacent (three would give a K4). If a cross pair has two common neighbors u,v then their edge must be singular: otherwise the triangles uvx,uvy glue A and B together. Conversely each choice of an A-ordinary and B-ordinary third vertex on a singular edge is precisely such a cross pair. Write a_e,b_e for these ordinary third-vertex counts. Inclusion-exclusion is therefore exact:

    number of cross pairs with >=1 common neighbor
       = sum_{v in H} a_v b_v - sum_{e in Z} a_e b_e.

The remaining cross pairs contribute to M. Let h_v=deg_H(v); a_v+b_v=d_v-h_v. Then

    ab <= M + sum_v floor((d_v-h_v)^2/4) - sum_{e in Z} a_e b_e.

For a singular edge e with **no** H-triangle except the known Q triangles, a_e and b_e equal the absolute boundary coefficients A_e,B_e: every incidence not assigned to Q lies in A/B and its third vertex is ordinary. Other edges safely contribute only zero to a lower bound D for the duplicate sum. The exact degree enumeration uses r singular degree variables, 8..10 at branch vertices and 7..10 elsewhere. Put p_H=sum_{v in H}(d_v-6)(d_v-7)/2. The remaining degree sum is 152-sum_H d_v; if this falls below 6(23-r) by z>0, at least z ordinary vertices have degree five, each paying one unit of P. Thus put z=max(0,6(23-r)-152+sum_H d_v), retain only p_H+z<=6 and d_v>=h_v. The following purely integer upper bound holds for each H:

    U(H)=max_d [6-p_H-z + sum_v floor((d_v-h_v)^2/4) - D].

In particular the smaller of a,b is at most the largest k<=floor((23-r)/2) with k(23-r-k)<=U(H). This is the new separator step: rather than search a 23-vertex graph, search a graph induced on H plus at most five ordinary vertices (figure-eight) or three (four paths).

## 4. Exhaustive small-component exclusion

The standard-library Python certificate [order23-characteristic-five-agent21.py](../sims/order23-characteristic-five-agent21.py), exact blob 8bcff58ee17ae58abbfe8ef2b367bb8e25c6c36d, implements the following exhaustive, deliberately relaxed search. Run Python 3.10+ without -O. No floating point, external solver, graph-isomorphism heuristic or random pruning is used.

1. Enumerate every labeled H from section 2, retaining exactly those satisfying the common-neighbor tests for no induced square/K4 and the incidence upper bounds three on singular and two on ordinary edges. No homology rank filter is needed. Compute U(H) and the corresponding k by the degree-vector enumeration in section 3.
2. Consider both choices of smaller component. Enumerate every assignment of the H-triangles not in Q to the two components. On each singular edge neither component may exceed its fixed multiplicity. On each ordinary chord all H-triangles on it must have the same component, since they are glued along that edge. Chords having no H-triangles can be assigned either way. Q and its diagonal, when present, are fixed. Subtract the chosen H-triangle incidences from the chosen component's multiplicity on each H-edge. For an ordinary chord assigned to it the target is two minus its assigned H-triangles, and zero otherwise. The resulting integer target vector gives precisely the number of ordinary third vertices in the chosen component on each H-edge. Deduplicating equal target vectors is safe: the remaining search depends only on that vector and H, and deliberately does not require the orientation or topology of the chosen H-triangles.
3. For each prospective ordinary vertex enumerate its H-neighbor mask. Its degree within the chosen component is its full degree, so mask size plus k-1 is at least five. The link-induced H-neighbor subgraph has maximum degree two, and H plus this vertex satisfies the hereditary common-neighbor constraints and edge-incidence upper bounds. The mask cannot contain a whole nonboundary pentagon, by section 2. It contributes exactly one to each target edge whose endpoints it contains. Enumerate all multisets of at most k masks attaining the exact target vector. Recursing on any still-positive target edge is complete: every realization contains some remaining mask covering it. Try every feasible such mask, reducing its unit contributions, and append every multiset of zero-contribution masks when the target is exhausted. Repeated masks are allowed. The memo key is the remaining target and sorted multiset. The pruning that each residual coordinate is at most the number of remaining slots follows from unit contributions.
4. For each pair of masks, enumerate both adjacency possibilities of the associated ordinary vertices in the induced graph on H plus the pair. Reject only violations of hereditary conditions; any two ordinary vertices have at most two common neighbors even when adjacent (their edge is ordinary). Thus no completion is lost by pairwise pruning. For each full multiset try the Cartesian product of all remaining pair adjacency possibilities, including nonadjacency. Every edge incident to an ordinary vertex must have exactly two common neighbors, since all its incident triangles are in this same component. Each ordinary vertex must have degree 5..9 and connected link. Check the full induced graph for the common-neighbor conditions and every H-edge incidence cap. This tests a superset of actual realizations; there is no need to test disk topology or the larger component.

Local exact replay of the exact blob:

    figure-eight: 291 H graphs, 497 singular degree vectors;
    1986 target profiles, 12385 memo states, 164 completed mask multisets;
    no graph passes. U(H)<=45, smaller component <=5.

    four paths: 5 H graphs, 138 singular degree vectors;
    18 target profiles, 26 memo states, 0 completed mask multisets;
    no graph passes. U(H)<=38, smaller component <=3.

    PASS: both residuals excluded.

The figure-eight chord-mask census uses all 2^16 possibilities, and the four-path census all 2^4 possibilities plus the fixed diagonal. The printed bounds and counts are asserted in the checker. A genuine counterexample necessarily supplies one of these H graphs, its smaller ordinary-component mask multiset and all its induced edges, contradicting the empty output. This proves the theorem conditional only on the previously documented complete order-23 reduction. The connected-ideal consequence uses the same relative chain transfer and Hochster formula as that reduction. Independent review of both the earlier 146-type census and this certificate, and scoped external priority, remain pending.

**Next mathematical frontier.** At order24 the incidence budget increases to 7S+13T+P+M<=90; the cycle-lattice classification must be enlarged, and the separator inequality is reusable when determinant saturation again forces a small number of normalized components. It would be premature to claim a sharp p=5 order without a witness.
