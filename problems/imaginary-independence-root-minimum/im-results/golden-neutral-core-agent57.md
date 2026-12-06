# Clique-marginal-preserving switches and complete two-row repair of the neutral core orbit

Agent 57, 2026-12-06, issue #587. Author-level restricted theorem and complete exact local computation; independent review and external priority not established. The unrestricted golden-ratio minimum remains 22–27. The original 27-vertex witness is [Agent37's](golden-ratio-27-agent37.md). This extends the earlier fixed-base repair investigations to a family of different witnesses, rather than claiming novelty for the existing ternary-intersection join (Agents10/11/14/23).

**Superseding scope:** [complete 260-table margin fiber, 299,066-base repair barrier and 16,292-witness one-pair neighborhood](golden-margin-fiber-agent57.md). The present 130-state calculation remains a complete replay of the smaller component.

## 1. General switching lemma

For a graph H and distinct vertices u,v, let A=N(u) minus {u,v}, B=N(v) minus {u,v}, I=A intersect B, D=A symmetric-difference B. Flip membership in A and B simultaneously on any union of connected components of H[D], leaving every other edge unchanged. This preserves the entire clique polynomial. To see it, classify each clique by its intersection with {u,v}. The cliques meeting neither are fixed, and if uv is an edge the cliques meeting both are fixed because I is fixed. For cliques meeting exactly one, each clique S in the graph on the other vertices contributes x^(|S|+1) times (1[S subset A]+1[S subset B]). If S includes a vertex outside A union B it contributes zero. If S avoids D it contributes twice. Otherwise all vertices of S intersect D belong to one connected component of H[D], since S is a clique. Flipping that component simply exchanges the two indicators. The coefficient is unchanged. This argument also preserves the two-vertex-symmetrized multivariate clique polynomial when the variables of u,v are equal and all other vertex variables are arbitrary.

If u,v lie in a clique core K, both meet all other core vertices and D is contained in the exterior E. A core row is the subset of E adjacent to its vertex. The operation preserves the number k(S) of core rows containing each exterior clique S individually. This yields a rigorous invariant of the full clique polynomial C_H(x)=sum_{S clique in E} x^|S|(1+x)^k(S), independent of any modular computation. Conversely, among pair updates holding intersection and union fixed, preservation of every clique margin is equivalent to switching whole components: for each edge in H[D], its two endpoints must be same-colored before iff same-colored after, since its two-row margin is 1 iff monochromatic. Thus relative flip bits must agree along every edge. The converse concerns clique marginals, not all univariate polynomial-preserving pair updates.

## 2. Exact finite orbit

Use Agent37's 14-clique K={0,...,13} and labeled 13-vertex exterior E. Keep E fixed, perform the above moves on pairs of core rows, quotient by permutation of the 14 core rows (sort the masks). Breadth-first closure yields exactly 130 distinct sorted row vectors. If D has c components, enumerating all nonempty subsets of the first c-1 components is sufficient, because flipping all components merely interchanges the two rows. A separate Python prototype and the C++ replay agreed (BFS distances 0 through 5 have populations 1,10,27,43,46,3). The 130 states have 17 distinct ordinary degree multisets, certifying at least 17 nonisomorphic graphs. All states have the exact clique vector

(1,27,221,797,1839,3356,4533,4583,3561,2167,1028,366,91,14,1),

independently checked by direct binomial expansion in the replay. Hence all 130 are witnesses of order 27 with the same polynomial. The orbit statement is exact for this move set, not a classification of all graphs with this polynomial.

## 3. Complete repair barrier over that orbit

Theorem: For every state of this 130-state core orbit, delete an arbitrary vertex, then resample the exterior neighborhoods of any two distinct remaining core vertices without altering other edges. No resulting graph on 26 vertices has clique polynomial divisible by f=x^4+3x^2+1. The resampled vertices remain adjacent to every other core vertex and each other; their exterior subsets are independently unrestricted.

If a core vertex is deleted, remove any three distinct core rows, keep the 11 remaining, and restore two arbitrary rows. If an exterior vertex is deleted, drop its incidence column, remove any two core rows, keep the other 12, and restore two arbitrary rows. Exterior cliques are fixed after each choice of deleted exterior column. Deduplicate identical ordered-by-deletion surviving row vectors (some exterior-column projections need not stay sorted, so the counts below are exact program-state counts, not assertions about nonisomorphic bases). This covers every stipulated graph.

Work in Z[x]/(f), coordinates (a,b,c,d); X denotes multiplication by x: (-d,a,b-3d,c); -X^{-1}(a,b,c,d)=(-b,3a-c,-d,a). For the 24-vertex base, let P(S) be the reduced clique polynomial of the surviving core plus exterior S. Initialize exterior clique mask T with x^|T|(1+x)^k(T), else zero, and subset-zeta transform to obtain all P(S). Two new full-core adjacent vertices with exterior neighborhoods A,B give residue P(E)+x(P(A)+P(B))+x^2 P(A intersect B). Consequently the target is T=-P(E)/x. For each prospective intersection I, the required equality is P(A)+P(B)=T-xP(I), with A intersect B=I.

The exact support transform computes L_j(I)=min_{S superset I} l_j(P(S)), U_j(I)=max_{S superset I} l_j(P(S)) for eight integer linear functionals l_j (four near the two conjugate quadratic evaluations, and the sum/difference pairs, explicitly in source). Reject I if the target is outside [2L_j(I),2U_j(I)] for any j. Otherwise enumerate all A superset I. Reject the complement target if outside [L_j(I),U_j(I)], then query the exact vector hash palette of all B, requiring both exact coordinates and intersection. Every true repair passes all filters. Hash collisions are handled by vectors of all masks; full equality is checked on hits. No probabilistic exclusions, float calculations, or external solver. Every base is processed to termination; no successful repair.

## 4. Replay and counts

Compile [sims/neutral_core_repair_agent57.cpp](../sims/neutral_core_repair_agent57.cpp) with g++ -O3 -std=c++17 (optionally -march=native). Run with -1 0 for core deletion and 0 13 for all exterior deletion cases (half-open indices), or no arguments for all. Exact source SHA-256 e1394a107afcf0f25cdd933aa6a3272facda295da7ac9cb3110720007e528748. Two full local invocations completed, both zero exact roots. The original preliminary narrower int-support version was replaced by the signed 64-bit support version and replayed end-to-end. Largest absolute atom coefficient over s+k<=26 from the displayed recurrence is 4,942,124; all P(S) sums have at most 8192 such terms, and the eight support directions have l1 norm <=152. Even the targets and differences are safely within signed 64-bit. Unsigned hash wrap is intentional.

| Deleted vertex (exterior indices 0..12, -1 core) | Bases | Bases passing intersection filter | Hash queries after all support filters |
|---:|---:|---:|---:|
| -1 | 37520 | 2035 | 0 |
| 0 | 10576 | 4561 | 2857 |
| 1 | 6356 | 0 | 0 |
| 2 | 2416 | 1859 | 197012 |
| 3 | 5760 | 2250 | 234 |
| 4 | 10576 | 590 | 499697 |
| 5 | 6268 | 0 | 0 |
| 6 | 8466 | 4074 | 3777 |
| 7 | 10576 | 0 | 0 |
| 8 | 10576 | 5305 | 13410 |
| 9 | 9486 | 6586 | 221984 |
| 10 | 10576 | 6094 | 111355 |
| 11 | 10576 | 0 | 0 |
| 12 | 10576 | 2992 | 0 |
| **Total** | **150304** | **36346** | **1050326** |

Zero hash-key matches, zero candidates and zero roots. For comparison, unrestricted row-pair repairs of the single original base were already excluded; only the extension over the 130-state neutral orbit is new. No improvement to the unrestricted lower or upper bound or count of verified originals. Next: move beyond pair-preserving clique marginals, expand the neutral family using exterior-pair switches, or find a new polynomial/residue-level construction.
