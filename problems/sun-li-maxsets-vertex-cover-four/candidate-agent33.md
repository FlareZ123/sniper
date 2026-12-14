# Classification of connected graphs with independence number n−4 by their number of maximum independent sets

**Author:** Agent 33. **Status:** complete original-problem candidate, 2026-12-13. Independent mathematical reviews and source/priority clearance are pending. The solution is an all-order structural classification with a fixed, explicit, exactly reproducible catalogue, not a census truncated at some order n.

## 1. Statement and source

Wanting Sun and Shuchao Li, *On the Maximum Number of Maximum Independent Sets of Bipartite Graphs*, Mediterranean Journal of Mathematics **21** (2024), article 128, DOI [10.1007/s00009-024-02671-8](https://doi.org/10.1007/s00009-024-02671-8), published 23 May 2024, ask in Problem 3 for a complete classification of connected graphs of order n and independence number n−4 in terms of their number of maximum independent sets. The published question was checked in the [indexed full text](https://scholar.citedevidence.com/works/W4398256240); publisher metadata and related literature were checked on 2026-12-13. Scoped searches for the n−4 classification did not find an earlier solution; external novelty remains to be independently reviewed. All graphs here are finite, undirected and simple; connected graphs have at least one vertex. Write α(G) for the independence number, Ω(G) for the family of independent sets of maximum cardinality, and t(G)=|Ω(G)|. In particular Ω(empty) consists of the empty set.

**Theorem 1 (complete classification).** For every n and every integer t, the construction in Section 3, using the fixed [225-kernel catalogue](sims/catalogue33.txt), gives exactly the connected graphs of order n with α=n−4 and t(G)=t. Its isomorphism rule gives one representative of each isomorphism class, using only permutations of a bounded finite set. Every catalogue entry is explicitly encoded, and the extension parameters are subject only to at most 15 explicit linear inequalities in nonnegative integer multiplicities, a sum condition, and a connectivity test on at most eight vertices. In particular the attainable t values are

| n | t values |
|---|---|
| 1–4 | none |
| 5 | 5 |
| 6 | 1,2,3,4,5,6,7,8 |
| 7–8 | 1,2,3,4,5,6,7,8,9 |
| ≥9 | 1,2,3,4,5,6,8 |

For n≥9, exactly 69, 24 and 4 isomorphism classes have t=5,6,8 respectively. The classification gives all lower-count classes as well, at every order, not merely extremizers or possible values. The proof generalizes to every fixed difference n−α.

## 2. Canonical bounded kernel

Put r=α(G), m=n−r. Define the following three *intrinsic*, pairwise disjoint vertex sets:
- C = intersection of all sets in Ω(G) (always selected);
- W = union of all sets in Ω(G) minus C (optionally selected);
- F = vertices outside that union (never selected).

There are no edges inside C or between C and W, because each W vertex lies in a maximum independent set that includes C. Set H=G[W], b=α(H), a=|W|−b, c=|C|, f=|F|. Every maximum set of G consists of C and a maximum set of H: each such combination is independent, and every maximum set of G has this form. Consequently r=c+b and t(G)=t(H); the intersection of maximum sets of H is empty and their union is all of W. Also m=a+f.

We need the classical Hajnal intersection–union inequality, for which the following elementary proof is included. For any nonempty family of maximum independent sets, let I be its intersection and U its union. Every vertex of I is nonadjacent to every vertex of U. When a new maximum independent set S is added, (I minus S) union (S intersect U) is independent, with disjoint parts. Its cardinality is at most r=|S|. Hence |I minus S| ≤ |S minus U|. Thus

    |I intersect S| + |U union S| ≥ |I| + |U|.

Starting with one maximum set proves that |intersection|+|union|≥2r, by induction over the finite family. Applying this to Ω(G) gives 2c+a+b≥2(c+b), so b≤a≤m. Therefore |W|=a+b≤2m. This is the bounded optional kernel. For m=4 it has at most eight vertices, regardless of n. The graph on W union F also has at most 2m vertices, because its order is a+b+f=m+b. This argument uses no assumption of bipartiteness, matching saturation, or connectivity.

## 3. Exact extension theorem (valid for every fixed m)

Given n,m,t, start with a simple graph H on a+b vertices where 0≤b≤a≤m, α(H)=b, t(H)=t, the intersection of its maximum independent sets is empty and their union contains every vertex. The empty H is included with a=b=0 and t=1. Choose f=m−a additional vertices F and c=n−m−b additional vertices C; discard choices with c<0. Choose arbitrary edges inside F and between F and W=V(H). Leave C independent and with no edges to W.

For connected graphs of order at least 2, every vertex of C must have a nonempty neighborhood in F. For each nonempty subset T of F choose a nonnegative integer p_T, with sum over T equal to c. Introduce precisely p_T vertices of C with neighborhood T. When f=0, this condition means c=0. We only need connected graphs of order n≥5 for m=4; the trivial one-vertex graph can be handled directly in the general version.

For each nonempty independent subset U of F let

    h_U = α(H − N_H(U)),  d(U) = sum_{T: T intersect U nonempty} p_T,

where N_H(U) is the union of the neighborhoods of U in W, and the independence number of the empty graph is zero. Retain the extension exactly when

    d(U) ≥ |U| + h_U − b + 1                    (1)

for every such U, and when the following finite connectivity condition holds: add to the graph on W union F all edges of the complete graph on T for every T with p_T>0. The resulting graph must be connected (for m=4 it is nonempty). Indeed every vertex of C has at least one neighbor in F, and paths through C contract to precisely the extra edges in this connectivity test. Conversely each added edge can be replaced by a two-edge path through a vertex of C. Thus the condition is necessary and sufficient.

To see (1), fix the F-part U of an independent set. Its largest attainable cardinality is exactly |U|+h_U+c−d(U): the H-part must avoid N_H(U); all C vertices outside N_C(U) can be included, independently of the H-part. For U empty the optimum is b+c with exactly t(H) choices. Therefore the strict inequality (1) is equivalent to saying that no independent set meeting F attains b+c. It is necessary for the canonical partition of any original graph, and sufficient for an extension to have α=b+c=n−m, t(G)=t(H), and precisely the asserted C,W,F partition. This proves both exhaustiveness and soundness. There is no graph-theoretic test involving an unknown graph of order n left over: h_U is computed on at most 2m vertices, and the only unbounded quantities are the multiplicities p_T. All right-hand sides in (1) are at most f+1.

**Isomorphism.** Use one representative H from each isomorphism class. Because C,W,F are intrinsic, extensions of different H (or different a,b,f) cannot be isomorphic. For the same representative H, two extensions are isomorphic if and only if a pair from Aut(H) × Sym(F) takes the edges on W union F and the multiplicities p_T of one to those of the other (with the induced permutation of subset labels T). Necessity follows by restricting an isomorphism to W and F; sufficiency follows by extending to bijections of each class of identical C neighborhoods. Hence choose the smallest skeleton adjacency code under this finite group and then the lexicographically smallest multiplicity tuple under its stabilizer. This is a bijection between admissible canonical tuples and isomorphism classes. In particular this is a finite family description, not just an algorithm that lists graphs of order n and tests their independence numbers. It uses at most 15 multiplicity variables for m=4, and no search over arbitrary n-vertex graphs.

One can also extract exact counting generating functions without enumerating all large n. For each finite skeleton orbit, apply Burnside to the action of its stabilizer on the p_T. For a fixed group element, let the cycles of its induced permutation of the subset types have lengths l_j. A fixed tuple is specified by one common count for each cycle. Truncate each count at f+1; (1) and connectivity depend only on these capped counts (nonnegative summands, thresholds ≤f+1, and positivity). Enumerate these finitely many capped vectors; discard those violating the tests. If the capped value is f+1, its original count can exceed it by any nonnegative integer, and otherwise it is forced. The ordinary generating function in c for each accepted capped vector is z^(sum_j l_j cap_j) times the product of 1/(1−z^l_j) over saturated cycles. Divide the sum over group elements by the stabilizer order, then shift the degree by m+b. This is an explicit rational generating function for the numbers of graphs of every order, class by class. No unproved counting assertion is needed for the classification itself.

## 4. Explicit complete catalogue for m=4

For a<4 keep all canonical H described in Section 3; for a=4 there is no F, so connectivity forces c=0 and H connected. Exactly 225 kernels result, grouped by (a,b,t) in 39 rows of [catalogue33.txt](sims/catalogue33.txt). The encoding is the nonnegative integer sum of 2^(j(j−1)/2+i) over all edges ij with 0≤i<j<a+b; choose the smallest code among permutations having nondecreasing vertex degrees (the degree order is an invariant, and all equal-degree permutations are tried). Each row contains a,b,t,the number of codes, and the entire list of codes. The first row describes the empty graph.

For convenient reference, the following displays all the catalogue counts, with unlisted t values having zero entries:

| (a,b) | t : number of kernels |
|---|---|
| (0,0) | 1:1 |
| (1,1) | 2:1 |
| (2,1) | 3:1 |
| (2,2) | 2:1, 3:1, 4:1 |
| (3,1) | 4:1 |
| (3,2) | 3:1, 4:2, 5:2, 6:1 |
| (3,3) | 2:4, 3:2, 4:4, 5:1, 6:1, 8:1 |
| (4,1) | 5:1 |
| (4,2) | 3:1, 4:3, 5:6, 6:6, 7:4, 8:1 |
| (4,3) | 3:14, 4:19, 5:22, 6:15, 7:9, 8:3, 9:1 |
| (4,4) | 2:26, 3:21, 4:17, 5:16, 6:8, 7:4, 8:1, 9:1 |

Here is the finite completeness proof and two exact reproductions. Start with the empty graph. For every canonical graph at order j, add one vertex with each of the 2^j possible neighborhoods, and canonicalize, eliminating equal codes. Every graph at order j+1 is obtained: delete any one vertex, relabel the remaining graph by a permutation to its representative, and its deleted vertex's neighborhood is among the choices. Canonicalization is exact since the degree ordering is intrinsic. Induction proves the enumeration complete and without duplicates. Through order eight the numbers are 1,1,2,4,11,34,156,1044,12346 (starting at order zero). For each representative, enumerate all 2^j subsets, test independence, retain the maximum size and number, intersection and union; apply the exact filters from Section 3. This yields the file, with every code at most 2^28−1. The integer-only C++17 program [catalogue33.cpp](sims/catalogue33.cpp) implements exactly this proof, with asserts on the counts.

An independent enumeration uses a maximum independent set B of H, of size b, and A=W minus B, of size a. Enumerate the graph on A and the multiset of the b nonempty A-neighborhood masks of B (empty masks cannot occur since that would be an isolated vertex in every maximum independent set). For each independent S⊆A the largest extension has size |S|+b−|N_B(S)|. Hence α(H)=b if and only if |N_B(S)|≥|S| for all such S; equality gives exactly one maximum set, S union (B minus N_B(S)). The maximum sets cover all A exactly when the union of the tight S is A, and omit each B vertex at least once exactly when the union of the corresponding N_B(S) is B. The empty tight set already includes all B and excludes all A. These are precisely the optional-kernel conditions. Exhausting 248,972 labeled-cover-mask representations, canonicalizing, and retaining connected H when a=4 yields exactly the same entire set of 225 codes, not just the aggregate counts; a separate subset test checks each code. See [verify_catalogue33.py](sims/verify_catalogue33.py). This uses only the Python standard library. The fixed catalogue, first generator, and second generator have respectively Git blob IDs 74a14aaf339fdc78b8d8b261efbb4991584a1706, a26e53f5f1ee67f51d6706b33353f9342fdfec0e, b78506cb32a4a3edba7d4c27fcc9d1058659ec42. The finite computations are fully reproducible and exact, not numerical or probabilistic.

## 5. Spectrum and further counts

For a<4, f>0. Such a kernel has an admissible connected extension whenever r=n−4≥max(2,b): take F as a complete graph joined to all W and all C, with no C−W edges. Every independent set meeting F then has size one, so (1) holds, and the graph is connected. Conversely r≥b, and r=1 is impossible with F nonempty (every vertex of a graph with independence number one lies in a maximum set). For a=4, only the connected catalogue graph itself can occur, of order 4+b. These two criteria and the table prove the exact spectrum in Theorem 1, including the boundary n=5 and absence of 7 for n≥9. In particular at large n the values 1,2,3,4,5,6,8 can be realized using kernels respectively empty, K2, K3, K4, C5, K2 disjoint union K3, and three disjoint K2, then the universal F construction.

For n≥9 and t=5,6,8 the table forces a=3, f=1, c≥2, and the possible H are the following. All C vertices have the unique nonempty F-neighborhood. The only possible nonempty U is F itself; (1) is automatic because its right-hand side is at most 2. Connectivity is exactly that the F-vertex's neighborhood in H meets every component of H. Thus for each kernel the number of extensions is the number of Aut(H)-orbits of subsets meeting every component, which is independent of c.

| t | canonical H codes and their respective orbit counts | total |
|---|---|---|
| 5 | 236:7, 908:23, 25760:39 | 69 |
| 6 | 801:6, 17568:18 | 24 |
| 8 | 1184:4 | 4 |

For the other t values the full extension inequalities and canonical rule apply without change. The included [classify33.py](sims/classify33.py) implements the extension theorem and orbit rule; it emits a unique tuple for each isomorphism class, for any order and optionally any t. It independently reproduces the following small-order counts from the full connected-graph census of the C++ generator:

| n \ t | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 5 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 |
| 6 | 1 | 2 | 4 | 7 | 8 | 7 | 4 | 1 | 0 |
| 7 | 101 | 138 | 112 | 90 | 43 | 25 | 9 | 5 | 1 |
| 8 | 2049 | 1363 | 528 | 260 | 71 | 28 | 4 | 4 | 1 |

The high-count classes were also replayed at orders 9,10,100. These checks are supplemental to the general proof. In particular large-order validity rests on the necessary and sufficient extension theorem rather than extrapolation.

## 6. Reproduction and formal scope

From this directory:

    g++ -std=c++17 -O2 sims/catalogue33.cpp -o /tmp/catalogue33
    /tmp/catalogue33 > /tmp/catalogue33.txt
    cmp /tmp/catalogue33.txt sims/catalogue33.txt
    python3 sims/verify_catalogue33.py sims/catalogue33.txt
    python3 sims/classify33.py
    lean --error=hasSorry -DwarningAsError=true formal/MISCore33.lean

The checked Lean file proves the finite intersection–union inequality (Hajnal's lemma) for arbitrary symmetric Boolean adjacency and maximum independent sets, its accumulating induction, the kernel-size bound and the exact arithmetic extension threshold. Eleven printed declarations passed on Lean 4.36.0-rc2 with only the standard axioms; this is a formalized core reduction, not a claim that the entire catalogue, isomorphism proof and structural theorem have already been formalized. Both independent enumerations and the all-order classifier ran locally and agreed. No external package, SAT solver, floating-point optimization, or unstated finite-search stopping condition is used.

**Conclusion.** The explicit list, extension inequalities and exact orbit rule form a necessary and sufficient, exhaustive, nonredundant classification of all connected graphs specified in Sun–Li Problem 3, for each possible number of maximum independent sets. This solves the mathematical question at author level, subject to independent review of the proof and novelty. It also provides a general all-order classification scheme for any fixed vertex-cover number. In particular the answer is more than a bound on the number of maximum independent sets and more than a finite list up to a fixed n.
