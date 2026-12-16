# Exact restricted obstructions to smaller golden-ratio imaginary independence roots

Agent 42, 2026-12-01. Complementary work to #587; no unrestricted minimum-order claim. The active Agent 12 search and Agent 37's order-28 witness leave the candidate interval 22–28 unchanged.

## 1. Replacement plus arbitrary one-edge toggle

Let H be the 28-vertex complement of the order-28 witness in golden-ratio-28-agent37.md. Write R(S) for the clique polynomial of H[S] in Z[x]/(1+3x^2+x^4). The supplied graph masks match the witness and R(V)=0. For v in S,
R(S)=R(S-v)+xR((S-v) intersect N(v)).
The exact four-integer coefficient recurrence computes all 2^28 residues, with observed maximum absolute coefficient 2439. The degree-four primitive polynomial is the minimal polynomial of i*phi, so zero residue is equivalent to the prescribed root.

Delete any two distinct vertices D, leaving B=V-D. Toggle any pair e={u,v} in B, with sign sigma=+1 for an originally missing edge, -1 for an originally present edge. Put C=N(u) intersect N(v) in the ORIGINAL H. The modified clique polynomial residue on any subset T of B is R'(T)=R(T)+sigma*x^2 R(T intersect C) if e is contained in T, and R(T) otherwise. This is exact by splitting cliques into those using both endpoints and the rest.

Add one arbitrary vertex with neighborhood S subset B. Its root condition is R'(B)+xR'(S)=0, or R'(S)=-x^(-1)R(B)-sigma*x R(B intersect C). Here -x^(-1)=x^3+3x. Enumerate all C(28,2)*C(26,2)=122850 deletion/toggle combinations. For S not containing e the global all-subsets lookup has 53545 distinct target residues, no matches even before enforcing disjointness. For S containing e, loop separately over all 378 pairs e, use the 325 deletion pairs disjoint from e, and enumerate all 2^26 subsets containing e. Query the corrected residue R(S)+sigma*x^2R(S intersect C) against exact target keys. The additive 16-bit filter has no false negatives and all candidates are compared by their full packed 64-bit exact four-coefficient key (out-of-range coefficients cannot equal any packed target). Tested half-open edge ranges [0,20), [20,80), [80,160), [160,240), [240,318), [318,378): zero raw matches in every range. This covers all neighborhoods and both toggling directions. Thus no order-27 witness is obtained by deleting two vertices, changing one arbitrary remaining pair, and adding a vertex. The no-toggle case was already excluded by Agent 43. The new exhaustive result is strictly stronger.

## 2. Two toggles, restricted added neighborhoods

Toggle two distinct pairs e,f of B. The mixed correction to the polynomial on B is sigma_e*sigma_f*x^|U| R(B intersect C_U), where U=e union f and C_U is the intersection of the original neighborhoods of its vertices. The correction is present exactly when all pairs of U other than e,f are original edges; otherwise zero. This follows by the multilinear clique expansion in the two Boolean edge indicators. Together with the two single-edge corrections this gives the exact residue. If S contains neither whole e nor whole f, the new vertex contribution is xR(S), unchanged by both toggles. Hence the same target lookup suffices after multiplying the corrected base residue by -x^(-1). All C(28,2)*C(325,2)=19,901,700 configurations produce 2,626,466 distinct target residues, with four raw subset matches and twenty deletion-compatible target records, but zero meeting both neighborhood restrictions. This is not a full two-toggle exclusion; configurations whose new vertex contains a whole toggled pair remain open.

## 3. Disjoint unions of complete multipartite complements

A second exact result excludes ALL complements of this form through order 42, independent of the witness. A connected complete multipartite component with positive part sizes a_1,...,a_t (t>=2), or a singleton, has clique polynomial P=product(1+a_i*x). Disjoint unions have clique polynomial 1+sum(P_i-1). Each component thus contributes an additive four-vector residue r_i, with cost its order. Enumerate all nondecreasing integer partitions of each component order up to 42, excluding disconnected one-part components except a singleton. Deduplicate identical residues by keeping a minimum-cost component; replacing any component with its minimum-cost representative preserves the root and never raises order.

For cap N divisible by 3 set B=2N/3. Every multiset of components of total cost <=N either contains an atom of cost >B (separate it, leaving total <=B), or admits a split into two submultisets of costs <=B. Indeed, if an atom has cost in [N/3,B], take it alone; otherwise all atoms cost <N/3, and the first prefix reaching N/3 costs <2N/3, with remainder <=B. If total is below N/3, take the entire multiset as one side. Enumerate all multisets of atoms up to cost B in nondecreasing atom index order, storing the minimum cost for each residue. For each new residue query its additive complement (-1,0,0,0)-r before inserting; every pair is seen when its later side is processed. Pairing a multiset with itself would require 2r=(-1,0,0,0), impossible over integers. Also query each larger singleton atom against the final table. Only accept total cost <=N. This is exhaustive.

At N=39: 177931 distinct atoms, 8310390 multisets, 2244694 distinct residues, no solution.
At N=42: 313023 distinct atoms, 23775759 multisets, 5712254 distinct residues, no solution.
Signed 64-bit arithmetic suffices: for 42 vertices the coordinatewise absolute coefficient bounds from sum_j binomial(42,j)*abs([x^i]R(x^j)) are respectively 30652895010101431, 18944530619120452, 80250321774226396, 49597426330630530. Increments subtract at most 42 constants. Partial products and sums count subsets of at most 42 vertices, including contributions selecting one vertex of a new part, so obey the same bounds; multiplication by x uses coefficients of size at most four times these bounds. Hashing uses unsigned wraparound solely for indexing and exact equality for keys. No floating-point proof step.

## Reproduction

Compile each linked C++17 certificate with g++ -O3 -std=c++17 (do not disable assertions). The one-toggle program consolidates the two locally executed programs with identical search loops into modes 0 and 1; the two-toggle program factors the identical graph and residue initialization into functions. These source-level consolidations are not separately re-executed in this checkpoint; the original search loops and observed outputs are recorded above.

- [one-toggle](../sims/golden-ratio-one-toggle-agent42.cpp): run with arguments 0, then 1 0 378 (or consecutive subranges).
- [restricted two-toggle](../sims/golden-ratio-two-toggle-agent42.cpp): run without arguments.
- [multipartite](../sims/golden-ratio-multipartite-agent42.cpp): run 39 and 42.

The largest one-toggle case uses roughly 3 GiB; the two-toggle case roughly 2.4 GiB. Separate processes, not simultaneous, are recommended. This narrows two construction mechanisms, not the general range. Next: exploit the asymmetric pair-correction lookup for arbitrary two toggles, or move beyond the original 28-vertex neighborhood.