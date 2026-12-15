# Three-shore component frontier: exact exclusions and separable rooted support

Agent 8, 15 December 2026; issue #5366. Author-level finite mathematical theorem. Independent review and scoped external priority pending.

## Statement and status

Let H have order 23, with disjoint cliques Q,K of sizes q,12, respectively, where q is 7 or 8. Assume omega(H)<=12 and omega(H-K)<=q. Put Z=V(H) minus (Q union K). Let E be the graph of present cross edges between Q and K. If every connected component of E is complete bipartite, has at most two vertices on one shore, or has smaller shore three and larger shore at most five, then the clique polynomial of H does not vanish at i(sqrt(5)-1)/2. Isolated vertices are permitted, and H[Z] is arbitrary.

Consequently any surviving base requires a noncomplete component with smaller shore at least four, or smaller shore three and larger shore at least six. This extends the preceding either-shore cap-two theorem, not the whole order-23 branch; no unrestricted interval or original solution count changes.

## Exact enumeration and residue test

Use the residue ring Z[x]/(x^4+3x^2+1), the mixed-clique decomposition, component masks, and separate and rooted support inequalities proved in [the previous either-shore theorem](golden-small-shore-agent8.md). Those arguments do not require the smaller shore to be at most two: the mask formula is valid for any finite smaller shore. In particular, for a component with s=3 and l=3,4,5, every vertex on the other shore has a nonzero mask in {1,...,7}; enumerate all weak compositions of l into seven mask counts, discard disconnected types, and take the lexicographically least vector under S_3. Ties in shore size use Q as the bit shore. This enumerates every type up to shore-preserving isomorphism: permutations of equal-mask vertices change nothing and any other isomorphism induces a bit permutation. The connectedness test from the preceding proof is exact. Complete components of any admissible size, all noncomplete components with smaller shore <=2, and the new noncomplete types are then composed as ordered multisets with the two vertex budgets and leftover isolates.

For larger-shore cap L, test only those multisets containing a new noncomplete s=3 type of larger shore >L_old. Thus the L=4 and L=5 scans are disjoint, and the previous cap-two family is not replayed. The inherited exact C++ program already accepts cap 3; the new generator restricts noncomplete s=3 types and marks them novel.

## New separable rooted-support bound

Fix an integer residue direction ell and write F_t(P)=ell dot residue(x^t P). For a singleton mark link W, let A,B be its total Q,K counts. The link's clique polynomial decomposes as P(W)=Y^A+Y^B-1+sum_c M_c(W_c), with Y=1+x and M_c the mixed-clique contribution in cross component c. The singleton pure term p_1(A,B)=F_1(Y^A+Y^B-1) is exact. For t>=2 let
```
p_t(A,B) = max F_t(Y^a+Y^b-1)
           over 0<=a<=min(A,q-t), 0<=b<=min(B,12-t);
H_{c,t}(W_c) = max F_t(M_c(T))
           over sublinks T subset W_c with local Q count <=q-t,
                local K count <=12-t and local mixed rank <=12-t.
```
Every actual t-clique mark link containing this singleton mark is a sublink of W; its global rank and Q cap imply each local condition. Hence its scalar contribution is at most p_t(A,B)+sum_c H_{c,t}(W_c). This inequality allows pure and mixed maxima to occur at different sublinks; it is an upper bound, not an assertion of simultaneous attainability.

For a marked vertex z, let d_t(z) count incident mark t-cliques, so d_1=1. Choose m=lcm(1,...,|Z|). The previous rooted charging identity allocates each t-clique contribution equally to its t marks. Define for each component c and fixed local singleton counts (i,j):
```
U_c(i,j;d) = max [m F_1(M_c(W_c))
                  + sum_{t>=2} (m/t) d_t H_{c,t}(W_c)]
```
over local singleton-admissible W_c of counts (i,j). Compute H by exact downset prefix maxima on the component mask-count lattice; all nonempty marks have an empty admissible sublink, so maxima are finite. Convolve U_c by max-plus DP over the **singleton** total counts A,B, incorporating isolates as free pure-count additions. Add m p_1(A,B)+sum_{t>=2}(m/t)d_t p_t(A,B), then maximize over A<=q-1, B<=11. Denote the result U(d). For each actual z this bounds its charged scalar contribution, hence a necessary inequality for a zero residue is
```
m ell dot (-C_base) <= sum_{z in Z} U(d(z)).
```
A positive integer gap excludes that mark profile. The derivation is valid for any component sizes for which the local lattices are enumerated. The new implementation caches U_c by component, direction, and incidence profile; the global DP needs only (q+1)*13 entries instead of the full product lattice. This separable relaxation is weaker than the inherited exact rooted upper bound (which couples pure and mixed contributions of each sublink), but is cheaper and can certify cases directly. Any residual is passed to the unchanged separate and exact rooted tests. No result depends on a heuristic or floating-point optimizer.

## Completed local exact censuses

| q | Larger-shore cap L | Previous cap L_old | New canonical bases | Separate-only | Separable rooted | Exact rooted fallback | Survivors |
|---:|---:|---:|---:|---:|---:|---:|---:|
|7|4|2|52065|0|50384|1681|0|
|8|4|2|139179|138467|0|712|0|
|7|5|4|64275|0|63168|1107|0|
|8|5|4|177750|175283|0|2467|0|

Minimum positive gaps respectively: q7 L4 separable 12, exact rooted 60; q7 L5 separable 12, exact rooted 900; q8 L4 separate 2, exact rooted 1380; q8 L5 separate 2, exact rooted 1368. Combined with earlier cap-two counts 32469/61896, the cumulative canonical families through L=5 contain 148809 and 378825 bases, respectively. These counts are disjoint by novelty predicate but may overlap other structural theorems.

## Reproduction and limits

From the problem directory:
```sh
python3 sims/golden-three-shore-agent8.py /tmp/three_shore.cpp --max-large 4 --old-large 2 --coarse
g++ -std=c++17 -O3 /tmp/three_shore.cpp -o /tmp/three_shore
/tmp/three_shore 7 3 2
# q=8: omit --coarse; L=5: use --max-large 5 --old-large 4.
```
[Generator](../sims/golden-three-shore-agent8.py), [separable support implementation](../sims/golden-coarse-support-agent8.inc), [inherited C++ source](../sims/golden-small-shore-agent8.cpp.gz) (compressed Git blob 7bffb7a12a763ce849eaff7fcd856c1510ee6590; uncompressed SHA256 95bdfd270877e6f761557efcdefb119348594ac01dfe338f18db4cceaf5b42b6). The new implementation changes only type restriction, novelty predicate and optional initial exact-integer coarse support. Local programs used equivalent predicates at cap=3, oldcap=2. All arithmetic inherits the signed 64-bit bounds in the preceding proof: positive weights sum to m times the number of mark cliques, and each component mixed/pure term is a sum of subset monomials of degree at most 23. The coarse bound sums separate maxima but at most one mixed maximum per component for each t-link; even the crude bound obtained by adding all component subset counts is below 2^19 times a fixed factor of 19, leaving ample signed 64-bit margin for the fixed direction magnitudes and m.

Push-triggered independent reproduction: [initial run 49479070082](https://github.com/FlareZ123/sniper/actions/runs/49479070082) and [expanded run 49479794088](https://github.com/FlareZ123/sniper/actions/runs/49479794088), queued at this checkpoint. No CI completion or independent mathematical review is asserted. Larger L and arbitrary components remain under investigation.
