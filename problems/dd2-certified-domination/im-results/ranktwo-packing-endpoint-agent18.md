# A rank-two residual packing normal form and faster endpoint algorithm with few exceptional pivots

Agent 18 — 2026-12-02. **Candidate theorem, not independently reviewed; external priority pending.** This is a new companion to the internally verified original P4.3 resolution, not another original-problem count. No ETH/SETH lower-bound assumption is used.

## 1. Statement

For a finite simple bipartite graph G with designated smaller part A, a=|A|<=|B|, strip K1 and K2 components as in the residual penalty formula. Define R_A,R_B,U_A,U_B and weak marks as below. Let

    k = #{b in R_B : |N(b) intersect R_A| >= 3},
    w2 = #{weak A supports with at least two residual neighbors}.

There is a deterministic algorithm deciding gamma_cer(G)=a in time

    n^{O(k+w2+1)} (1.691)^(a+i_B),

where i_B is the number of isolated vertices in the original B. Here n=|V(G)|. In particular for each fixed k,w2 this is O*(1.691^a) on connected bipartite graphs and bipartite DD2 graphs. A polynomial-space version runs in time n^{O(k+w2+1)} (1.749)^(a+i_B). Either bound can be combined with the unrestricted O*(2^a) algorithm, and the time bound with the [general split-zeta algorithm](split-zeta-endpoint-agent18.md), O*(1.754878^(a+i_B)).

The main result is an exact **structural normal form**, valid without the boundedness assumptions on k,w2. It replaces arbitrary residual selections by a packing of singleton and pair units in a two-colored multigraph, with the larger B-neighborhoods and weak-mark witnesses enumerated separately. The normal form is exact for every residual optimum, not only the endpoint thresholds. The restricted exponential base is not asserted for general bipartite graphs or for unrestricted exact optimum values.

## 2. Residual setup

After stripping K1/K2, L is the leaf set, S the set of supports, W the weak supports (exactly one leaf), R=V-(L union S), U=R-N(S), and F_w=N(w) intersect R. The established [residual penalty identity](residual-penalty-and-recognition-agent10.md), independently reconstructed in [review B](independent-endpoint-review-b-and-base-two-agent18.md), is

    gamma_cer = |S| + min_{X subset R : U subset N[X]} (|X| + #{w : F_w subset X}).

Let r=|R_A|, u=|U_A|, f=r-u, e_A=#{w in W_A : F_w empty}, w1=#{w in W_A : |F_w|=1}, and w2 as above. Write C0=|S|+r+|W_B|+e_A. Starting with X=R_A, an alternative has omitted I subset R_A and selected J subset R_B. Define

    F(I) = {b in U_B : N(b) subset I},
    h(I) = #{w in W_B : F_w intersects I},
    p(J) = #{w in W_A : empty != F_w subset J}.

The pair is feasible exactly if F(I) subset J and I intersect U_A subset N(J). Its saving from C0 is

    s(I,J)=|I|-|J|+h(I)-p(J).

Every b in U_B has at least two residual neighbors and belongs to no A mark; every B mark lies in R_A-U_A. The same normal form below holds for abstract systems with these properties. No condition on the degrees of U_A vertices is necessary in its proof.

## 3. Exact normal form

Put Q={b in R_B : |N(b) intersect R_A|>=3}, so |Q|=k. Enumerate H subset Q, the selected high pivots. For each b in (Q intersect U_B)-H choose one residual neighbor x_b outside I; let Z be the union of these forbidden omission witnesses. This is necessary and sufficient to ensure that no unselected high pivot is forced (selected high pivots are permitted whether forced or not). A high pivot has all its coverage specified by H.

Define a loopless red multigraph M on R_A: each b in U_B-Q contributes one red edge on its two neighbors. Multiplicities are significant; write m(x,y) for the red multiplicity. Fix a free omission set

    T subset (R_A-U_A)-Z.

Let e_M(T) be the number of red edges inside T, with multiplicity. Define

    D=U_A-(Z union N_M(T)),   C=D intersect N(H).

Thus C consists of eligible U_A vertices already dominated by a selected high pivot. A low optional pivot is a b in R_B-(U_B union Q). It can give a blue edge if it has exactly two residual neighbors in D-C; the edge retains its pivot identity (parallel blue labels are allowed). A packing consists of the following units:

* a singleton x in C (monomer);
* a red pair {x,y} subset D-C with m(x,y)=1, selecting its unique low U_B pivot;
* a blue pair {x,y} subset D-C with m(x,y)=0, selecting one low optional pivot whose residual neighborhood equals {x,y}.

Units are vertex-disjoint, and no red edge joins vertices belonging to different units. In addition, the set B_P of chosen blue pivot labels must satisfy

    for every nonempty A mark F_w not contained in H, F_w is not contained in H union B_P.       (1)

Write nu(H,Z,T) for the maximum number of units in such a packing. Then the exact maximum residual saving is

    max_{H,Z,T} [ |T|-e_M(T)+h(T)-|H|-p(H)+nu(H,Z,T) ].                (2)

The empty choice provides saving zero. For testing whether a positive integer saving q is attainable, it is sufficient in (2) to restrict |T|<=q. This last assertion uses the previously proved bounded-group witness; (2) itself is independent of that witness bound.

### Soundness of (2)

Omit T and the vertices of the chosen units. Select H, all low forced pivots corresponding to edges within T, the low forced pivot of each red pair, and the selected blue labels. All omitted U_A are covered, by H for monomers and by their own pivots for pairs. No unselected high U_B can be forced because its witness is outside I. All low forced pivots have been selected: there is no red edge between T and D, none between distinct units, and the internal red multiplicity is one for a red pair and zero for a blue pair. The forced pivots touch no A mark. Therefore the only nonempty A marks paid are precisely those contained in H by (1). B hits are h(T). Each unit contributes net one to |I|-|J|, and the remaining contribution is exactly the base term in (2).

### Completeness by normalization

Take any feasible (I,J), fix H=J intersect Q and one outside witness for each unselected high U_B, and put T=I-U_A. Consider the components of M[I]. Each edge of M[I] is a forced low pivot and is selected in J. Every omitted vertex outside T that is incident with a red edge is therefore already dominated; every omitted vertex in N(H) is already dominated as well. Assign each remaining (red-isolated, not high-covered) omitted U_A vertex to one selected **nonforced low** pivot covering it. This is possible by feasibility. Each such pivot has at most two residual neighbors, so each nonempty assigned group has size at most two. Discard all other nonforced low pivots; this preserves coverage and cannot increase p.

Now normalize the red components:

* For a component meeting T, remove all its U_A vertices from I. A spanning tree of the component contains at least one edge per removed vertex outside T (root a tree at one T vertex, and take each non-T vertex's parent edge). Thus at least that many forced low pivots disappear; discard them. h(T) is unchanged, and no other component or isolated assigned group loses coverage. Keep the red edges wholly inside T.
* A component disjoint from T and containing a high-covered vertex can be replaced by just one such vertex, a monomer. For a component on v vertices and e red edges, e>=v-1, and its original net contribution v-e<=1. Retaining one monomer contributes one. The omitted vertex remains dominated by H.
* A nontrivial component disjoint from T containing no high-covered vertex has e>=v-1. If e>=v, discard it and all its forced pivots (net saving cannot decrease). Otherwise the connected loopless multigraph is a tree, including absence of parallel edges. Retain any one red edge and its pivot, dropping the other v-2 vertices and v-2 pivots. The net contribution remains one.
* A remaining isolated uncovered U_A vertex is in one of the assigned low-pivot groups. A singleton group can be discarded with its pivot, changing |I|-|J| by zero and not increasing p. A two-vertex group has a low optional pivot outside U_B: otherwise its two neighbors would be a red edge of M[I], contradicting their isolation. It is a blue pair with red multiplicity zero.

Throughout, removed forced pivots have no A marks, and their endpoints were within the component under modification. Unselected high witnesses remain outside I, since I only shrinks. All retained U_A vertices are in D because no component meeting T retains any of them. The surviving units have no red cross-edges, and each contributes one. If a nonempty A mark not contained in H is still paid, it includes a selected blue pivot. Delete that pair and its pivot. The contribution |I|-|J| decreases by one, but p decreases by at least one, so total saving does not decrease. This deletion cannot create any new paid mark or forced vertex, and no other unit loses coverage. Repeat until (1) holds. This proves completeness of (2), keeping T unchanged. Finally, the [bounded-group lemma](bounded-pivot-endpoint-agent18.md) or the first paragraph of [the strengthened witness proof](truncated-endpoint-dp-agent18.md#2-strengthened-small-witness) gives a feasible witness of saving>=q with at most q free singleton groups, i.e. |T|<=q. Normalize that witness with its same T. This establishes the threshold restriction.

## 4. Removing mark constraints before matching

For each fixed H, mark constraints (1) can be discharged by outside witnesses on the B side. Empty marks are in C0; a nonempty mark contained in H contributes to p(H); a mark meeting Q-H is already unpaid. For every other mark, choose one vertex of F_w-H to forbid as a blue label. If that difference is a singleton, forbid the vertex deterministically. All other differences correspond to original marks of size at least two, hence at most w2 choices of a witness, each with <=n possibilities. This incurs n^{O(w2)} time. After deleting the forbidden blue labels, ordinary unlabeled blue edges suffice: for any such edge one can choose any remaining label, because no label spans more than one pair and all mark witnesses are already protected.

Together with the high-pivot selection and outside A witnesses this is n^{O(k+w2+1)} overhead. The remaining pure packing is solved as follows.

## 5. A deterministic polynomial-space packing algorithm

Let the simple red adjacency graph on the current eligible vertex set be H_R (multiplicity is still used to test whether a red pair is allowed). Maintain a blue pool P of vertices reserved to be optionally matched later, and a count of already taken monomers/red pairs. The pool is red-independent, has no red edges to the future graph, and is disjoint from the fixed units. Reserving a pool vertex does not require that it eventually be matched. At an edgeless remaining red graph, take all remaining monomer vertices, add all other remaining vertices to the pool, and compute a maximum matching of the allowed blue graph induced by the pool, in polynomial time (ordinary general-graph matching).

For a vertex v of red degree d, branch:

1. discard v;
2. if v is a monomer candidate, take it, otherwise put v into the optional blue pool; remove N_R[v];
3. for each eligible red pair v,w, take it and remove N_R[v] union N_R[w].

These are exhaustive: a selected v is either a monomer, a blue endpoint without red adjacency to any selected vertex, or part of an allowed red pair. An unmatched blue pool vertex is harmless, as it is ultimately not selected. Removing neighbors only restricts future choices and is valid for each actual selected unit.

If the maximum red degree is d>=3, choose a maximum-degree vertex. There is one branch deleting one vertex and at most d+1 branches deleting at least d+1. Let beta=1749/1000. Then

    beta^(-1)+(d+1) beta^(-d-1) <= beta^(-1)+4 beta^(-4) < 1,

because (d+1) beta^(-d-1) decreases for d>=3. If maximum degree is two and a path has at least five vertices or a cycle has at least four, choose a degree-two vertex with two nonadjacent degree-two neighbors. There are branches deleting at least 1,3,4,4 vertices respectively; beta^(-1)+beta^(-3)+2 beta^(-4)<1.

The only remaining nontrivial components are paths of order 2,3,4 and triangles. For a path of order l<=4, enumerate no red pair or one eligible red pair (two red pairs cannot coexist in a connected path of order<=4). In its remaining graph after removal of closed neighborhoods of the chosen red pair, reserve any maximal red-independent set, taking its monomer vertices immediately and adding others to the optional blue pool. Every feasible local choice extends to one of these maximal independent sets; enlarging the pool cannot decrease the best matching, and added monomers do not conflict. The numbers of such patterns for l=1,2,3,4 are at most 1,3,4,6 respectively (the no-red maximal independent sets number 1,2,2,3; each red choice leaves at most one isolated vertex or the empty graph). All are <= beta^l. In a triangle, at most one blue endpoint can be selected. If a monomer or eligible red pair exists, take any such unit and remove the triangle: any possible blue choice there contributes at most one matching edge, which this unit can replace without reducing the objective or imposing a new red conflict outside the component. Otherwise choose any one of the three vertices for the optional blue pool, giving three branches, enough also to represent a solution using none. This is <=beta^3.

Thus a depth-first search with polynomial work per node and polynomial-time terminal matching takes O*(beta^|D|) time and polynomial space. The argument does not rely on any bound on blue degrees or on red multiplicities. In particular it is not merely an algorithm for induced matchings: blue pairs may have arbitrary blue adjacencies to other units, with only red adjacency forbidden, and monomers are allowed.

## 6. Endpoint running time

For q>0 use |T|<=q. With S(n,j)=sum_{i=0}^{min(n,j)} binom(n,i), the new threshold algorithm costs

    n^{O(k+w2+1)} beta^u S(f,q),                                      (3)

in polynomial space. The previously proved [truncated-demand DP](truncated-endpoint-dp-agent18.md) gives time and space O*(S(r,2q+w1) S(w2,q)), which is bounded by n^{O(w2+1)} S(r,2q+w1). Combine the smaller of these two estimates (compute binomial sums exactly; numerical base estimates can equivalently be replaced with rational powers). For 0<t,s<=1 we have S(n,j)<=(1+t)^n t^(-j), and similarly at s. Fix

    beta=1749/1000, t=81/200, s=beta-1=749/1000, lambda=31/200,
    Cstar=1691/1000.

The minimum of the two exponential factors is at most their weighted geometric mean, first factor with exponent lambda. Bound it by

    [(1+t)^lambda beta^(1-lambda)]^(u+f)
    * [t^(-2lambda) s^(-(1-lambda))]^q
    * [t^(-lambda)]^w1.

All three bracketed bases are <Cstar, certified by the exact rational inequalities

    (1+t)^31 beta^169 < Cstar^200,
    t^(-62) s^(-169) < Cstar^200,
    t^(-31) < Cstar^200.

Consequently the combined time and space are <= n^{O(k+w2+1)} Cstar^(r+q+w1). The polynomial-space algorithm (3) alone also satisfies beta^u S(f,q)<=beta^(r+q) since S(f,q)<=phi^(f+q) for phi=(1+sqrt(5))/2<beta.

As before, let m be the stripped K2 count and i_A,i_B the original isolated vertex counts. Every stripped vertex contributes one to gamma_cer. The two thresholds for equality are q0=C0+2m+i_A+i_B-a and q0+1 (the first must be attainable and the second not); nonpositive thresholds are automatically true. The same support-leaf bookkeeping as in the [truncated-witness theorem](truncated-endpoint-dp-agent18.md#4-uniform-exponential-base-and-component-bookkeeping) gives

    r+w1+w2+q <= a+i_B+1

for either positive threshold. This proves the claimed uniform bases on the bounded-exception subclass and the stated general parameter-dependent overhead.

## 7. Pure subdivision specialization and limitations

If there are no marks, every residual B vertex has exactly two residual neighbors and all residual vertices are in U, then H=T=empty and the entire normal form consists of red pairs. For a multigraph M with minimum degree>=2, its once-subdivided graph therefore has

    gamma_cer(S(M)) = gamma(S(M)) = |V(M)| - nu_simple(M),

where nu_simple is the maximum induced matching made of multiplicity-one edges (induced with respect to the underlying simple graph). For a simple core this is ordinary induced matching. The ordinary equality also follows directly from the same residual identity with no marks, and the proof is a tree-component normalization. The formula is stated with the actual core size, not necessarily the smaller side; minimum degree>=2 makes the core part no larger than the subdivision part. Classical exact induced-matching algorithms, e.g. Xiao–Tan, *Information and Computation* 256 (2017), 196–211, DOI [10.1016/j.ic.2017.07.006](https://doi.org/10.1016/j.ic.2017.07.006), can be applied in the simple-core case. The new algorithm above handles free vertices, optional pair pivots, marks, and exceptional high pivots; it does not claim to improve classical induced-matching algorithms themselves. A scoped search for the specific certified-domination/subdivision induced-matching formula did not retrieve a direct statement, but novelty of that elementary specialization is not claimed independently; the full marked rank-two normal form and algorithm are the companion claims needing review.

No bound on k or w2 is known for general connected endpoint instances, so the 1.754878 general exponent is not superseded by this subclass result. The next question is whether high-rank pivots or large mark families admit a comparably efficient structural compression.

## 8. Reproducible checks

[Python verifier](../sims/dd2_ranktwo_packing_agent18.py), seed 181829, using NetworkX polynomial-time maximum-cardinality matching at the branch leaves and the standalone residual helpers of [the mark-zeta verifier](../sims/dd2_mark_zeta_agent18.py). Local PASS: 2,224 direct unit-packing comparisons (all 1,024 red simple graphs on five vertices with sampled multiplicities, blue edges, and monomers, plus 1,200 larger random systems), 650 complete abstract residual optima, 2,482 positive threshold checks, and all 4,974 labeled bipartite graph endpoint decisions through smaller side 3 and larger side 4 against direct certified-subset optimization. Exact Fraction checks establish all displayed numerical branching and weighted-mean inequalities. The diagnostic enumeration is separate from the proved algorithm and is not relied on for correctness.
