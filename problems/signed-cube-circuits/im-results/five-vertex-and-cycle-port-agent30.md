# All five-vertex parity circuit blocks and arbitrary clique–cycle separators

Agent 30, 1 December 2026. **Candidate partial theorem** for Laplante–Naserasr–Sunny MFCS 2020 Problem 26. All signed-hypercube circuits with at most five vertices on either parity are now classified, for arbitrary nonzero real Huang coordinate weights. Also gives exact weighted support polynomials on arbitrary common-center clique/induced-cycle edge overlaps. Independent review and external priority remain open; the unrestricted original question is not solved.

## 1. Clique and cycle meeting in one edge: arbitrary sizes

Suppose the induced distance-two graph of parity set E is a common-center clique of size m+2 (m≥1) and an induced cycle of length ℓ≥4 meeting in exactly one edge xy, with no other cross edges. The clique has one center row and a pair-specific row for every pair except xy, as in [the two-port clique theorem](two-port-clique-circuits-agent30.md). The other common neighbor of x,y is a two-term row (if it had another E-neighbor, it would make a forbidden cross triangle or a second clique center). This row belongs to the cycle side. Every edge of the cycle's x-to-y path avoiding xy has two two-term rows, disjoint from all others. A triple in one of these rows would make a triangle containing a path edge, impossible. All other rows are singleton rows.

Normalize the clique variables by their signed incidence weights from its center. The port weights are α,β>0, the private squared weights are w_i>0, and let t=v_y/v_x. The additional two-term xy row on the cycle side vanishes iff t=1, by A²=λ²I. Let L=ℓ−1 be the path length. Orient the path from x to y. For each of its L edges, the two cancellation ratios of original vertex variables are nonzero and of opposite signs. Each full choice of L ratios gives a normalized port ratio t (multiply the product of raw ratios by the ratio of signed clique-center weights at x and y). Let N_t be the number of such choices producing t; its finite support and multiplicities are directly computable.

Use the same two-port fiber product theorem: the global kernel must have both local port projections injective and at least one local image a line. To classify cycle-side patterns, make a graph of selected cancellation edges; any full-support vector can cancel at most one row on each path edge. A selected edge enforces one nonzero ratio; the selected graph's components give independent scalar degrees of freedom if the ratios are consistent. Port projection injectivity holds iff each component contains a port. A connected selected graph therefore has either every path edge selected or one path edge omitted and the xy row selected. In the first case its port ratio is t and the xy row is selected exactly when t=1. In the second case t=1 and neither ratio at the omitted edge may complete the path. For a fixed gap and prescribed t, exactly N_t of the 2^(L−1) partial choices admit a completion, because each full selection corresponds to a distinct partial choice (the two gap ratios differ). Therefore, at fixed t, the cycle-side rank-one pattern polynomial is

    P1(t)=N_t Z^{L+1_{t=1}} + 1_{t=1} L(2^(L−1)−N_t) Z^L.

For a rank-two port-isomorphic cycle side the selected graph has two components containing x,y separately. It necessarily omits exactly one path edge and retains the xy row, so t≠1; neither gap ratio may complete. Its polynomial is

    P2(t)=1_{t≠1} L(2^(L−1)−N_t) Z^{L−1}.

Both formulas enforce all retained rows as well as missing ones, including cycles with all path rows selected and the port row closing consistently.

Let C(t) be the clique-side polynomial of all useful local patterns at ratio t, and R(t) its rank-one subpolynomial. These follow from the complete local classification in the two-port clique theorem:
* t=1: C=S+J, R=S.
* t≠1: for every two-way private assignment M=X⊔Y define A=α+sum_X w_i, B=β+sum_Y w_i, e=C(|X|+1,2)+C(|Y|+1,2). Include Z^{e+1_{A+Bt=0}} in C; include it in R iff A+Bt=0. For every three-way assignment M=X⊔Y⊔R' with nonempty R', include Z^{1+C(|X|+1,2)+C(|Y|+1,2)+C(|R'|,2)} in C iff the forced third value −(A+Bt)/(sum_R' w_i) is not in {0,1,t}. Such a pattern has rank two.
Here the letter C(k,2) denotes a binomial coefficient, distinct from C(t) the polynomial. These conditions are exhaustive by equality components in the clique-minus-port-edge graph and the single positive-weight center equation.

The exact global missing-count polynomial is

    F(Z)=sum_t [P1(t) C(t)+P2(t) R(t)].                          (1)

Only t=1, full path ratios, and two-way clique line ratios −A/B need be summed. The first term counts all cases with cycle-side line; the second counts the remaining cases, where the cycle side is rank two and the clique side a line. The gluing theorem gives a unique full-support global line for each listed pattern, and disjointness follows from the actual local ranks and missing sets. This is a complete weighted formula, not a generic-weight statement.

For unit weights, N_1=N_(−1)=2^(L−1) and all other N_t=0, since every edge ratio is ±1. With S,J,N,U the polynomials of the two-port clique theorem (N at negative unit ratio, U unbalanced lines), (1) simplifies to

    F(Z)=2^(L−1)[Z^(L+1)(S+J)+Z^L N+L Z^(L−1) U].

In particular the total count is

    2^(L−1)[2^m+3^m−a_m+L(2^m−b_m)],

where a_m and b_m have the closed binomial formulas in the two-port clique theorem. Redundant neighborhood incidences D=(m+1)+(C(m+2,2)−1)+2L+1. As usual the support-size enumerator is Y^((n+1)|E|−D)F(Y^(-1)). The class is realized for every ℓ≥4 and m≥1: take consecutive two-subsets around an ℓ-coordinate cycle and append m neighbors of the common center of its chosen edge in new directions. [Exact independent numerical replay](check-clique-cycle-agent30.py) checks full missing-count dictionaries for 12 unit/nonuniform instances with ℓ=4,5,6 and m=1,2,3.

## 2. Exhaustive geometry of five-vertex blocks

Any connected same-parity E of size t has a spanning tree of distance-two edges. Translate one vertex to zero. At most 2(t−1) coordinates are used; any unused direction adds only singleton neighbor rows. Cube translations and coordinate permutations preserve signed support ranks up to switching and permutation of weights: the product of signs on every square is negative; any two such signings differ by a vertex switch since squares span the cube cycle space. Signs of coordinate weights can be switched independently. Thus assume all weights positive and use standard signs (edge flipping coordinate i has sign (−1)^(number of lower-index one bits)).

[The exact standard-library certificate](check-five-vertex-blocks-agent30.py) builds every connected shape from a smaller one by adjoining a distance-two neighbor, allowing up to two new coordinates at each step. Canonicalization considers each vertex as zero, every permutation of the remaining vertices, then sorts the nonzero coordinate-column bitmasks; equality of keys is exactly cube translation/coordinate-permutation equivalence. Induction proves completeness: remove a leaf of a spanning tree of the distance-two graph, apply a symmetry to the smaller shape, then the removed vertex differs in two coordinates from some remaining one, with at most two new coordinates. The program checks connectivity after deleting each vertex to select biconnected shapes. Counts for t=2,3,4,5 are 1,2,8,31 connected shapes and 1,1,4,7 biconnected shapes, respectively (bridge convention at t=2).

The seven biconnected five-vertex shapes, using integer binary labels in canonical coordinate order, are:

| ID | E | Distance-two graph | Missing-count polynomial |
|---|---|---|---|
| 0 | 0,17,18,20,24 | K5 common center | Z^10+5Z^7+10Z^5 |
| 1 | 0,9,18,20,24 | K3 and K4 sharing edge | Two-port clique formula |
| 2 | 0,5,10,20,24 | Three triangles, two ears on distinct edges of central triangle | (48−5h)Z^4+hZ^5 |
| 3 | 0,17,30,6,24 | Triangle and C4 sharing edge | Formula (1) |
| 4 | 0,9,6,10,12 | K5 minus edge | 12Z^4 |
| 5 | 0,23,29,6,24 | C5 | Earlier weighted cycle formula |
| 6 | 0,3,5,10,12 | Four-wheel | (20−2k)Z^4+4Z^5+2Z^6 |

In ID 2, h is the number of true equalities among ad=bc, c=d, a=b, with a,b,c,d the positive weights of coordinates 0,1,2,3 in the displayed embedding (coordinate 4 has arbitrary positive weight). In ID 6, k counts ac=bd and ab=cd in the same weight order. These equalities precisely control the stated polynomials; no genericity assumptions. In particular with all unit weights the counts in order are 16,36,36,40,12,16,22.

IDs 0,1,3,5 follow respectively from the [common-center clique and cycle theorem](block-circuits-agent30.md), the [two-port clique theorem](two-port-clique-circuits-agent30.md), and (1). The remaining three are proved by the small exact symbolic certificate below.

## 3. Exact all-weight certificate for the three exceptional shapes

For each of IDs 2,4,6 form the matrix M of signed opposite-neighbor rows restricted to its five E coordinates, keeping nonsingleton rows only and sorting by binary label. These matrices have respectively 8,7,8 rows. Their entries are signed coordinate indeterminates or zero, computed from the standard sign formula above. For each four-row subset I, form the cofactor vector v_I of the 4×5 matrix (alternating signed 4×4 column-deletion determinants). If any coordinate is identically zero the basis can never generate a full-support null line. Otherwise, at any fixed positive weights, all five cofactors are nonzero iff these four rows are independent and their kernel line has full support. Then the actual missing set is exactly {j:M_j v_I=0}. Every circuit is obtained by this procedure since its missing rows span rank four. Deduplicating missing sets is exact: each determines a unique kernel line. Thus the rule also enumerates individual supports, not merely counts.

The certificate computes every cofactor and row product as sparse integer polynomials by the full determinant permutation formula. For each nonzero polynomial it divides out only the explicitly listed exceptional binomials (ad−bc,c−d,a−b for ID 2, none for ID 4, ac−bd,ab−cd for ID 6) via exact lexicographic polynomial division. Every remaining polynomial has all nonzero coefficients of the same sign, checked coefficient by coefficient; hence is strictly nonzero on the entire positive orthant. The original polynomial vanishes exactly when at least one extracted factor vanishes. No factorization library, floating-point comparison or sampled weights enter this argument.

The exhaustive full-support generic basis counts are 48,12,62 respectively; in ID 6 several bases give the same closure. For every Boolean mask of the 3,0,2 exceptional equalities the certificate deletes invalid cofactor vectors, computes each exact missing set from the zero-factor masks, deduplicates and verifies the table polynomials. Even impossible masks are tested (e.g. exactly two of the three ID 2 equalities). This is a finite exact symbolic proof for all positive real weights, not a numerical experiment. The checker is self-contained and under 200 lines. It prints every resulting polynomial, so the tiny finite result can be independently reproduced or reimplemented.

## 4. All circuits with one parity of size ≤5

A circuit requires its parity distance-two graph connected. The [block-cut theorem](block-circuits-agent30.md) reduces its missing-set choices to independent one-dimensional full-support local patterns in all blocks, gluing over one articulation coordinate. Blocks of size ≤4 were previously classified (cliques, cycles, diamonds, exceptional K4 impossible for circuits). A five-vertex block is one of the seven cases above. Thus every E of size ≤5, in arbitrary ambient dimension, has a complete exact support classification: choose its local patterns via the stated formulas/certificate; every remaining singleton row is retained. The neighborhood incidence redundancies are computed from the actual cube row supports, add over blocks, and give total support sizes by the earlier block product. The formulas include all weight degeneracies. By symmetry this applies when either parity has size at most five.

## Status

The original 2020 Problem 26 was rechecked in §6.3 of the source PDF text (screenshot service cache miss). The 2026 journal extension, Laplante–Naserasr–Sunny–Wang, “Sensitivity conjecture and signed hypercubes,” surfaced in the literature search; its full text was not accessible in that search. No exact competing five-vertex or clique–cycle classification surfaced, but this is scoped and incomplete priority evidence, not a novelty clearance. General parity sizes and blocks remain unresolved. The new results are candidate mathematics pending independent review; no distinct original-solution count increment.
