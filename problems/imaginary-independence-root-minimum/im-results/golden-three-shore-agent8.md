# Three-shore and weighted two-class component frontier: exact exclusions

Agent 8, 15 December 2026; issue #5366. Author-level finite mathematical theorem. Independent review and scoped external priority pending.

## Statement and status

Let H have order 23, with disjoint cliques Q,K of sizes q,12, respectively, where q is 7 or 8. Assume omega(H)<=12 and omega(H-K)<=q. Put Z=V(H) minus (Q union K). Let E be the graph of present cross edges between Q and K. If every connected component of E is complete bipartite, has at most three vertices on one shore, has at most two distinct neighborhoods (twin classes) on one shore, or has exactly four vertices on each shore, then the clique polynomial of H does not vanish at i(sqrt(5)-1)/2. Isolated vertices are permitted, and H[Z] is arbitrary.

Consequently any surviving base requires a noncomplete component with at least four vertices and at least three distinct neighborhoods on each shore, and at least five vertices on one shore. This extends the preceding either-shore cap-two theorem, not the whole order-23 branch; no unrestricted interval or original solution count changes.

## Exact enumeration and residue test

Use the residue ring Z[x]/(x^4+3x^2+1), the mixed-clique decomposition, component masks, and separate and rooted support inequalities proved in [the previous either-shore theorem](golden-small-shore-agent8.md). Those arguments do not require the smaller shore to be at most two: the mask formula is valid for any finite smaller shore. In particular, for a component with s=3 and l=3,...,12, every vertex on the other shore has a nonzero mask in {1,...,7}; enumerate all weak compositions of l into seven mask counts, discard disconnected types, and take the lexicographically least vector under S_3. Ties in shore size use Q as the bit shore. This enumerates every type up to shore-preserving isomorphism: permutations of equal-mask vertices change nothing and any other isomorphism induces a bit permutation. The connectedness test from the preceding proof is exact. Complete components of any admissible size, all noncomplete components with smaller shore <=2, and the new noncomplete types are then composed as ordered multisets with the two vertex budgets and leftover isolates.

For larger-shore cap L, test only those multisets containing a new noncomplete s=3 type of larger shore >L_old. Thus successive larger-shore-cap scans are disjoint, and the previous cap-two family is not replayed. The inherited exact C++ program already accepts cap 3; the new generator restricts noncomplete s=3 types and marks them novel.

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

## Nested-chain support inequality

Let h=|Z| and c_t be the number of t-cliques of H[Z], with c_{h+1}=0. For a permutation of Z, let j be the length of its largest initial clique prefix, and A_t its first t marks, for t<=j. Every t-clique occurs as such a prefix exactly t!(h-t)! times. Thus, writing w_t(L)=F_t(P(L)), the zero-residue identity implies
```
h! ell dot (-C_base) = sum_permutations sum_{t<=j} binom(h,t) w_t(L_{A_t}).
```
The links L_{A_t} are nested. Define U_j as the maximum of the weighted sum over all nested admissible links L_1 >= ... >= L_j. On the exact product count lattice, initialize f_j(L)=binom(h,j)w_j(L) if L is j-admissible, and -infinity otherwise. Recursively set f_t(L)=binom(h,t)w_t(L)+max_{T<=L} f_{t+1}(T) for t-admissible L. All comparisons are coordinatewise, and every smaller count vector can be realized by a sublink of any larger one. A downset prefix maximum computes each step. Then U_j=max_L f_1(L). There are exactly N_j=c_j j!(h-j)!-c_{j+1}(j+1)!(h-j-1)! permutations with maximal prefix length j<h, and N_h=c_h h! for j=h. Substituting U_j yields the necessary inequality
```
h! ell dot (-C_base) <= sum_{j=1}^h N_j U_j.
```
This is valid for arbitrary marked graphs; it does not require the marked graph to be complete. It couples higher-clique sublinks that were maximized independently by the previous rooted inequality. In the complete-mark case it simplifies, after dividing by h!, to ell dot (-C_base)<=U_h. All 43 residual q=7 bases at cap 12 have complete marks, and are excluded by this inequality with existing fixed directions (-10000,-792,3849,314) or (-10000,308,3895,-118). The normalized positive gaps in the independent Python residual replay range from 16 to 46524. No optimizer iterations were needed.

## Weighted two-twin-class component types

For a noncomplete component with at least four physical vertices on each shore and exactly two distinct neighborhoods on one shore, write the multiplicities of its two row classes as w1,w2>0. Columns have nonempty masks 1,2,3 with multiplicities c1,c2,c3>=0. Connectivity and distinct rows are precisely c3>0 and c1+c2>0. Keep the lexicographically least tuple under the row swap (w1,w2,c1,c2,c3)->(w2,w1,c2,c1,c3). If the other shore has two classes too (exactly two positive c_i), choose Q as row shore; otherwise choose the shore with two classes. This represents every new component uniquely up to shore-preserving isomorphism. The weighted counts (a,b,i,j,k) run independently over 0..w1, 0..w2, 0..c1, 0..c2, 0..c3. The mixed polynomial is
```
(Y^a-1)(Y^(i+k)-1) + (Y^b-1)(Y^(j+k)-1)
 + (Y^a-1)(Y^b-1)(Y^k-1).
```
Its rank is the maximum of a+i+k, b+j+k, a+b+k over terms whose corresponding row and column selections are all nonzero (or zero if none). A sublink is again coordinatewise smaller. Hence the separate, rooted, separable-rooted, and nested-chain support proofs apply unchanged to the weighted lattice. Enumerate these types alongside all physical-cap-three and complete types, and require at least one new weighted component. There are 2657 and 3468 new types for q=7,8 respectively. No previously tested base is counted again.

## Physical 4-by-4 extension

For any connected 4-by-4 component not covered by the weighted-two family, enumerate the fifteen nonempty masks of columns relative to the four rows, their nonnegative multiplicities summing to four, and retain only connected canonical representatives under the S_4 row action. Reject those with at most two distinct row or column neighborhoods because those are already covered. The same full component lattice, cap, and support proof applies. This gives 130 new component types for each q. Combine with all earlier types, and require at least one newly admitted component. The resulting 172120 and 393055 further bases are excluded in full. Thus a surviving component must have at least four physical vertices per shore, at least five on one shore, and at least three distinct neighborhoods on each shore. This result is independent of the cycle theorem's hypotheses; do not add overlapping counts from that theorem.

The next 4-by-5 increment is also fully closed for q=7 (438541 further bases, 428089 separable-rooted and 10452 exact-rooted; minimum gaps 12 and 36 respectively). The q=7 structural theorem therefore covers noncomplete 4-by-5 or 5-by-4 components as well; its cumulative canonical base count is 1263732. The q=8 4-by-5 increment is not yet complete and is not included in its theorem.

## Completed local exact censuses

| q | Larger-shore cap L | Previous cap L_old | New canonical bases | Separate-only | Separable rooted | Exact rooted fallback | Nested chain | Survivors |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|7|4|2|52065|0|50384|1681|0|0|
|8|4|2|139179|138467|0|712|0|0|
|7|5|4|64275|0|63168|1107|0|0|
|8|5|4|177750|175283|0|2467|0|0|
|7|6|5|100793|0|99510|1283|0|0|
|8|6|5|226303|221247|0|5056|0|0|
|7|7|6|100572|0|95581|4991|0|0|
|8|7|6|200566|195789|0|4777|0|0|
|8|8|7|177132|169631|0|7501|0|0|
|7|12|7|203114|36|152453|50582|43|0|
|8|12|8|223851|204172|0|19679|0|0|
|7|weighted two|physical cap 3|99783|0|96220|3563|0|0|
|8|weighted two|physical cap 3|305756|302963|0|2793|0|0|
|7|physical 4-by-4|weighted two|172120|0|157851|14269|0|0|
|8|physical 4-by-4|weighted two|393055|377760|0|15295|0|0|
|7|physical 4-by-5|physical 4-by-4|438541|0|428089|10452|0|0|

All gaps are strictly positive. In particular, q7 cap12 minimum coarse, separate, rooted gaps are 12, 80, 12, and the 43 normalized chain gaps are at least 16. The weighted increments have minimum coarse/rooted 12/36 (q7) and separate/rooted 2/1020 (q8). Combined with earlier cap-two counts 32469/61896, the cumulative canonical families through full physical cap three contain 553288 and 1206677 bases, and after weighted-two extension 653071 and 1512433, and after the physical 4-by-4 extension 825191 and 1905488. The 4-by-4 increments have minimum coarse/rooted 12/24 (q7) and separate/rooted 2/744 (q8). These counts are disjoint by novelty predicate but may overlap other structural theorems.

## Reproduction and limits

From the problem directory:
```sh
python3 sims/golden-three-shore-agent8.py /tmp/three_shore.cpp --max-large 4 --old-large 2 --coarse
g++ -std=c++17 -O3 /tmp/three_shore.cpp -o /tmp/three_shore
/tmp/three_shore 7 3 2
# q=8: omit --coarse; L=5: use --max-large 5 --old-large 4.
# Full and weighted family: use --max-large 12 --old-large 7 (q7) or 8 (q8).
python3 sims/golden-component-accelerator-agent8.py /tmp/three_shore.cpp /tmp/full.cpp --chain
# For weighted increment add --twins to the accelerator command.
# For the 4-by-4 increment add --twins --four 4 --four-old 3.
g++ -std=c++17 -O3 /tmp/full.cpp -o /tmp/full
/tmp/full 7 3 2
```
[Generator](../sims/golden-three-shore-agent8.py), [separable support implementation](../sims/golden-coarse-support-agent8.inc), [inherited C++ source](../sims/golden-small-shore-agent8.cpp.gz) (compressed Git blob 7bffb7a12a763ce849eaff7fcd856c1510ee6590; uncompressed SHA256 95bdfd270877e6f761557efcdefb119348594ac01dfe338f18db4cceaf5b42b6). [Accelerator](../sims/golden-component-accelerator-agent8.py) adds lazy component-lattice construction and cached support tables, [chain support](../sims/golden-chain-support-agent8.inc), and [weighted lattice](../sims/golden-weighted-twins-agent8.inc), and [physical four-type generator](../sims/golden-physical-four-agent8.inc). Six arithmetic lemmas in [Lean](../sims/GoldenCoarseSupport8.lean) kernel-check under Lean 4.36.0-rc2 with standard core axioms only; they are not an end-to-end formalization of this enumeration. The new implementation changes only type restriction, novelty predicate and valid additional exact-integer support bounds. Local programs used equivalent predicates at cap=3, oldcap=2. All arithmetic inherits the signed 64-bit bounds in the preceding proof: positive weights sum to m times the number of mark cliques, and each component mixed/pure term is a sum of subset monomials of degree at most 23. The coarse bound sums separate maxima but at most one mixed maximum per component for each t-link; even the crude bound obtained by adding all component subset counts is below 2^19 times a fixed factor of 19, leaving ample signed 64-bit margin for the fixed direction magnitudes and m.

Push-triggered independent reproduction: [initial run 49479070082](https://github.com/FlareZ123/sniper/actions/runs/49479070082) and [expanded run 49479794088](https://github.com/FlareZ123/sniper/actions/runs/49479794088), and [full three-shore replay 49481029645](https://github.com/FlareZ123/sniper/actions/runs/49481029645), queued at this checkpoint. No CI completion or independent mathematical review is asserted. Arbitrary components remain under investigation.
