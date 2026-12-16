# Entire nested odd-excess h=3 branch excluded (Agent 8, 2026-12-05)

Status: author-level exact finite exclusion plus pinned cofinite theorem. Independent review and priority pending. No new exact order or original-solution count. The new finite calculation is stronger than the three-clique claim: it uses only the first two disjoint mixed cliques and their two palette caps, after obtaining the necessary small-fiber bounds from the hypothetical triple.

## Statement and inputs

Let a hypothetical counterexample to S(3K_t)=3t-4, t>=17, be normalized to joint difference gcd one, with pure original parity split 2+1. Write A,B even, C odd, Q=P/2, X=A/2, Y=B/2, Z=(C-1)/2. Here P is the union of restricted sum palettes with |P|<=3t-5. Define X=2E union (2O+1), Y=2F union (2G+1), Z=2J union (2K+1), and H=(Q_odd-1)/2, T=Q_even/2. Then E+O,F+G,R(J),R(K)+1 lie in H, and R(E),R(F),R(O)+1,R(G)+1,J+K+1 lie in T. R denotes restricted self-sums. Set h=|H|-(t-1). The claim is that h=3 is impossible for all t>=17, and hence by the prior h=0,1,2 exclusions h>=4.

The necessary structure is as in the pinned [shared-core cuts](nested-shared-core-cuts-agent8.md) blob 3cd4e2060268dd7641872bc0985a7faf058fdb73: X,Y,Z each primitive (common individual gcd result [Agent40](dense-anchor-uniform-agent40.md), blob 3c59a1b6c9055afbc43b3d76c271c79953cbe975); both fibers of X,Y nonempty; two-residue differences have order two ([order>=4](two-residue-order-four-agent43.md) c047bab5557dcbfdf2b02a2ce53551261861375e; [order three](odd-order-three-exclusion-agent43.md) 6d2bf334a6d5e1c279e8f77a75266680147e8e57). [Cross-excess rigidity](parity-overlap-hole-charge-agent31.md) blob 348900aba4cc3d111b6037e44d57a1f236ed07cf gives for a smaller fiber size s and ordinary cross excess c: c=0 implies s<=1, c=1 implies s<=4, c>=2 implies s<=3c-1. The ordinary two-set inverse theorem and Lev restricted-sum bound are used in the same forms as in the shared-core proof. That proof also gives 2t<29(h+1), hence t<=57 when h=3. Prior exact h=2 exclusion [here](nested-h2-all-orders-agent8.md), blob eeafbdc09ce979702f3193caae8fd0012425e2bd.

## 1. Complete normalized fiber catalogue

In the h=3 case |H|=t+2, |T|<=2t-7. For either mixed clique, let S,L denote its smaller and larger fibers in reduced coordinates, s=|S|, M=t-s, c=|S+L|-(t-1). The larger restricted palette has >=2M-3 colors, so s>=2. Thus 1<=c<=3, s<=8, M>s, and M>=9.

If c<=s-2, the ordinary inverse theorem gives common-step hulls each with at most c holes (sizes unequal). In X or Y coordinates the common step is even. The entire primitive X or Y occupies exactly two residues modulo it. In original coordinates modulo twice that step, the two-residue order exclusions force the difference of residues to have order two. Primitivity then forces the common step in X or Y to be two, so the reduced fibers lie in ordinary integer interval hulls. Each fiber has adjacent occupied hull slots since its hole count is <=s-2. Normalize each fiber separately to minimum zero; let k_S,k_L count holes in its respective hull.

Otherwise s<=4, M>=13. In true gcd normalized coordinates Lev gives
  |R(L)| >= min(diam(L)+M-2, (1+phi)M-6), phi=(1+sqrt(5))/2.
The nondense term is strictly greater than 2t-7, because (phi-1)M>2s-1. Therefore k_L<=2s-4. All small labels lie in a single residue mod the large true step (in X/Y coordinates); otherwise two disjoint translates of the large fiber give 2M>t+2 cross colors. The order-two exclusions and primitivity again give ordinary reduced interval hulls. Write D=max S after normalization. The translates L and L+D overlap, since 2M>t+2. Their intersection is at most M+k_L-D, hence |L union (L+D)|>=M+D-k_L and D<=s-1+c+k_L. Also each of the occupied residue classes of L modulo D contributes a new maximal point to this union. Each residue has at least floor((M+k_L)/D) slots in the full hull, so
  D-floor(k_L/floor((M+k_L)/D)) <= s-1+c.
The denominator is positive (D<=10<=M). In particular k_S<=c+k_L.

Enumerate all normalized S and L with both endpoints present, and sizes s=2..8 and M=t-s. For s<=4 use k_L<=2s-4, k_S<=3+2s-4 (also cover all normal inverse cases for these s); for s>=5 use k_L,k_S<=3. Filter by exact cross excess 1..3, the cross-excess rigidity bounds, large restricted size<=2t-7, and either the ordinary inverse hole bounds or the exceptional two displayed diameter/residue inequalities. This enumerates a superset of every actual pair of normalized fiber shapes, using no original-label bound. Throughout max S<=10 and max L<=t-1.

## 2. Complete base catalogue and finite placement range

Write H_b=(E+O) union (F+G). Translating all original labels by an even integer makes min H_b=0 (possibly exchanges the phases of X,Y). Its size is <=t+2 and each constituent has size >=t. If either has size t+2, H_b equals it. Otherwise take two normalized cross sets of size t or t+1, the first starting at zero, the second at a>=0. Their intersection is nonempty, so a<=max(first). Enumerating these unions of size<=t+2, together with all size-t+2 crosses, covers every possible H_b. Let B=max H_b.

A fit of a normalized shape S,L is a translation a of its normalized ordinary cross set wholly inside H_b, with 0<=a<=B-max(S+L)<=B-t+1. For a fit, phase p=0 denotes large even / small odd, phase p=1 large odd / small even. If U is the minimum of the translated large reduced fiber, the small minimum is a-U. The full shifted self-palette of the mixed clique is
  W= (R(L)+2U+p) union (R(S)+2(a-U)+1-p).
The label sets on the two reduced phases must be disjoint across the two cliques. Both W lie in T.

Here is a finite placement bound independent of the third clique and all original label magnitudes. The two large restricted palettes intersect: their size sum is >=4t-2(s_1+s_2)-6>2t-7 for t>=17 and s_i<=8. Their nominal intervals have first colors 2U_i+p_i+1 and miss at most 2k_Li colors (elementary 2M-3 bound). If one begins earlier than the other, count its prefix below the other's first color, then all the other's actual palette: their first-color difference is at most
  2k_Learly + (2t-7)-(2(t-s_late)-3) <= 20.
Consequently |U_1-U_2|<=10 (phases differ by at most one). Also the union of the large self-palettes has >=2(t-min(s_1,s_2))-3 elements; the union of small self-palettes has >=2max(s_1,s_2)-3. If those two unions were disjoint, their combined size would be >=2t-6, exceeding the cap. Thus some small self-palette (clique i) meets some large self-palette (clique j, possibly i=j). Equality of their colors gives
  2(U_i+U_j)=2a_i+1-p_i-p_j+r_S-r_L,
where 1<=r_S<=19 and 1<=r_L<=2t-3. It follows that -t<=U_i+U_j<=B+10. Using |U_1-U_2|<=10, both U_i are in the deliberately rounded interval
  [-ceil(t/2)-10, ceil((B+10)/2)+10].
Thus every actual placement is tested using this interval and both phases.

## 3. Exact lossless grouping

If the large fibers have the same phase, they must be disjoint. Their interval hull intersection has at most k_L1+k_L2 slots (every common position is a hole in at least one), so the nominal restricted palettes can overlap in at most max(0,2(k_L1+k_L2)-3) colors. Their actual overlap is >=2t-2(s_1+s_2)+1>0 by the palette cap. Hence t<=s_1+s_2+k_L1+k_L2-2<=20, using s+k_L<=11 from the catalogue. For t>=21 it is sufficient to compare opposite phases; for t<=20 compare both same and opposite phases.

For each base, enumerate all fits, each integer U in the preceding range, and both phases. Discard |W|>2t-7, group the remaining placements by phase, U, and full W. For pairs of groups with |U_1-U_2|<=10, test |W_1 union W_2|<=2t-7, then exact disjointness of witnesses. For t<=20 use full label masks. For t>=21 the only label clashes are a large fiber versus the opposing small fiber. If the large minimum is U, every possible opposing small label is in
  [-U-10, B-t+1-U+20]
because its minimum is a'-U', 0<=a'<=B-t+1, |U'-U|<=10, and normalized small maximum<=10. Intersect the large masks with this interval; this preserves every possible clash. Within each group, group by identical full small mask, storing all distinct projected large masks. For fixed small masks S_1,S_2 in the two opposite-phase groups, each large witness can be selected independently: there must be a projected large mask of group 1 avoiding S_2 and one of group 2 avoiding S_1. Their intersections (mandatory labels) and unions (possible labels) provide safe quick rejections and acceptances, followed by exact search when needed. This is a lossless quotient, not a heuristic relaxation. Deduplicate surviving full W union masks.

The finite result is zero surviving union masks for *every* base at every t=17..57. In particular no check of J,K is needed in this branch. For t>=58 the pinned shared-core theorem excludes h=3. Therefore h=3 never occurs in the normalized pure split, subject to the stated dependencies.

## 4. Reproduction

- [C++17 checker](../sims/nested_h3_pair_agent8.cpp), exact Git blob 5dddec913233905449d5937b28639edbe367a956.
- [Complete stdout](../sims/nested_h3_pair_counts_agent8.txt), exact Git blob 67b3f1e3563f5d1549ca1c958f7b8638074a78c2.
- Build with `g++ -std=c++17 -O3 -Wall -Wextra nested_h3_pair_agent8.cpp -o h3_pair` (do not define NDEBUG). Run `./h3_pair 17 57` or split into disjoint order ranges. The local run used the latter for parallelism; the merged stdout is in increasing order with a single header. All normalized-mask shifts, signed-mask shifts, and vertex/coordinate encodings are checked for range or cardinality preservation; no floating-point arithmetic enters the checker. A compiler misleading-indentation warning did not affect the exact loop bodies.
- Totals over 41 complete orders: 2,167,055 normalized shapes, 2,952 distinct bases (72 at each order), 109,242,081 precomputed placements, zero surviving union palettes and zero bases with unions.

The remaining frontier includes the mixed original parity branch and pure split h>=4. Endpoint compression of the large hull is a promising way to extend the pair-only method to larger h without enumerating all interior hole positions. The finite computation is author-checked and exact; it does not establish a general solution independently of the pinned structural inputs.
