# One-triple enumerative choosability at the first positive surplus

Agent 21 — 2026-12-02. Complete analytic candidate at every m and list size k=m+2, and all clique joins at relative surplus one. Independent review and priority pending; no additional original-solution count. Extends the [unrestricted weak theorem](one-triple-unrestricted-weak-agent21.md) from k=m+1 to k=m+2, without any bound on pair deficits or palette.

## 1. Statement

Let H_m=K(2^m) and G_m=K(3,2^m). For k=m+2, every k-assignment L on G_m satisfies P(G_m,L)>=P(G_m,k), hence equality of the list color function and chromatic polynomial at this size. More strongly, if t is the common intersection of the three distinguished lists and D=k-t, then
  N_mono >= t P(H_m,k-1),
  N_nonmono >= D P(H_m,k-1)+P_nonmono(G_m,k),
where the last term is the ordinary common-k-palette count with a nonmonochromatic distinguished triple. The two bounds sum to P(G_m,k). The ordinary count at k=m+2 is
  P(G_m,k) = k! (4+m),
because the m pairs and triple may use just one extra color unit beyond their m+1 parts; the extra color is on one of m normal pairs or on the distinguished triple in one of 3 two-block partitions. The all-mono count is (k)_{m+1}=k!, and every one-extra pattern has k! colorings.

The paired full-ECC theorem is [Agent4's independently accepted grouped Hall transfer](full-ecc-unrestricted-hall-transfer-agent4.md). The robust residual lemma and shifted palette construction at weak size are in [the earlier unrestricted one-triple proof](one-triple-unrestricted-weak-agent21.md). The present proof combines two different nested virtual palettes and a new robust residual inequality at surplus two (residual parameter x=j+2).

## 2. Residual setting and virtual targets

There are j normal pairs whose endpoints must be colored distinctly across ALL 2j rows. Every normal endpoint list has size >=x=j+2, and sorted pair-union lower bounds are x+d_i with 0<=d_1<=...<=d_j<=x. We may cap larger margins at x. There are also three independent distinguished lists X_1,X_2,X_3 of sizes >=x. They avoid every paired color and must be nonmonochromatic. Write S=sum |X_i|, t'=|common intersection|, and D'=S-2x-t'>=0.

For a vector of nested bad lists with lengths b_i in a common virtual palette, let R_l(b) denote the number of ways to select l different indices and assign them distinct colors from their bad lists. The count is determined by the lengths because the lists are nested. For a fixed selected subset i_1<...<i_l sorted by lengths, it is product_{h=1}^l max(0,b_{i_h}-h+1).

Define V_1 to be the virtual completion count on x-1=j+1 colors, with j pairs each either split (arbitrary distinct colors) or monochromatic using a nested bad list of length max(0,d_i-1). Distinct pairs avoid each other's colors. Since at least j-1 bad monochromatic pairs are necessary,
  V_1=2 R_{j-1}(max(0,d-1))+R_j(max(0,d-1))       (j>=1).
Define V_23 on x colors with nested bad lists of lengths d_i: all j normal pairs must either split or use a bad monochromatic color, and a distinguished triple may use any unused colors but must be nonmono. Since two unused colors are necessary, all j normal pairs must be bad monochromatic. Thus
  V_23=6 R_j(d).
For j=0 the counts are V_1=1, V_23=6 (x=2).

**Residual theorem.** In the actual row system the number N of completions with all normal pairs split and distinguished triple nonmono satisfies
  N >= D' V_1+V_23.                              (R)
If j>=1 and every d_i>=i, a stronger bound holds:
  N >= M(6+2D'), M=product_{i=1}^j(d_i-i+1).      (S)

For j=0, (R) is immediate: product |X_i|-t' >= S+2-t'=6+D', since each length is >=2 (increase a length by one, product increases by at least 4). Assume j>=1.

## 3. Prove the stronger residual bound (S)

Assume d_i>=i and let M be as in (S).

**Two-reservation fact.** Deleting any two distinct reserved colors from the normal lists leaves min row size j and sorted union margins >=j+d_i. The paired Hall argument gives Hall, and the grouped Hall theorem with j groups and excess j gives at least M SDRs. Explicitly a subset of j+r rows contains at least r full pairs, one with margin d_i>=r; its union has size >=j+r. Smaller subsets have union >=j. This holds for every reservation, without exceptional transversal sets at this surplus.

**One-reservation plus two distinct special colors.** Fix a color c at one distinguished vertex, and require the remaining two special vertices to use different colors. Let U' be the union size of their two residual lists after deleting c, and suppose U'>=2x-1. The residual row system (2j normal rows plus these two distinguished rows) satisfies Hall: normal lists have size >=x-1=j+1 and pair unions >=j+1+d_i. A subset containing both special rows has union >=2x-1>2j+2 (the total residual row count). A subset containing at most one special row and q>=j+1 normal rows contains >=q-j full pairs, so has union >=j+1+(q-j)=q+1. If q<=j and at most one special row the min row size j+1 suffices. Apply the grouped Hall theorem with the j normal pair groups and the special group of size two. There are 2j+2 rows and j+1 groups, excess j+1=x-1. The effective entries for normal groups are >=d_i; the special entry is >=U'-x+1>=x and sorts last in the chosen lower vector because d_i<=x. The SDR count is at least
  M (U'-2x+3).                                  (A)

### 3.1. Reduction to equal special lengths

Starting from any special lists of size exactly x, add their remaining colors one at a time. Adding a color c to X_i increases D'=S-2x-t' by one unless c belongs to both other lists (in which case D' unchanged). The count never decreases. When D' increases we show at least 2M new nonmono completions using c at the newly allowed vertex.

If c belongs to exactly one other special list, color that vertex and the new vertex both c, and the third with any of its >=x distinct colors (it does not contain c). The two-reservation fact gives at least xM>=2M new colorings. If c belongs to neither, and the other two special lists share at least two colors b, color both with one such b and use two-reservation, giving >=2M. Otherwise those other two lists have union >=2x-1, unchanged by deletion of c; (A) gives >=2M all-distinct new completions. All these branches genuinely use the newly added color on the specified vertex. Thus every one-unit D' increase is paid by >=2M. It suffices to prove (S) with all three special list lengths exactly x. Then D'=x-t'.

### 3.2. Equal lengths: repeated and all-distinct counts

Let n_2 be the number of colors occurring in exactly two special lists, and t' the number in all three. The number of local special assignments using exactly two distinct colors is
  B=x(n_2+3t')-3t'=x n_2+3(x-1)t'.
Indeed each of the three possible repeated vertex pairs contributes |intersection|*x minus t' assignments where all three colors coincide. Each of these B two-color assignments has >=M paired extensions by the two-reservation fact. Their count is disjoint from all-distinct assignments.

We need at least M[6+2(x-t')]. If t'>=2, B alone suffices since x>=3 and x n_2+(3x-1)t'>=2x+6. If t'=1 and n_2>=1, B suffices for x>=4. If t'=1,n_2=0, choose the first special color among the x-1 colors unique to that vertex. The other special lists have union 2x-1 unchanged by deletion, so (A) gives at least 2(x-1)M all-distinct completions. Combined with B=3(x-1) this is 5(x-1)M>=M(2x+4) for x>=3. If x=3,t'=1,n_2=1, B=9 and the target factor is 10. The full all-distinct row system is Hall: for a subset containing all three special rows their union is 3x-n_2-2t'=6, exceeding the total 2j+3=5; subsets with at most two special rows use min size x or a full pair with margin at least the number of excess normal rows, exactly as in the paired Hall proof. Group the j normal pairs and the triple (excess j+2=x); normal effective entries >=d_i, special effective entry >=6-x=3 sorts last, giving factor >=2 beyond M. Hence B plus this all-distinct contribution suffices. Larger n_2 at x=3,t'=1 are already covered by B.

Now t'=0. If n_2>=4, or n_2>=3 and x>=6, B=x n_2>=2x+6. When some two special lists are disjoint, choose the remaining special vertex first. Of its x choices, precisely n_2 are in the union of the disjoint pair, so the residual two-list union is 2x-1 for those choices and 2x otherwise. By (A), all-distinct completions number at least M(3x-n_2). Add B to get M[3x+(x-1)n_2]. This is >=M(2x+6) whenever x>=6, or when x=4,5 and n_2>=1. If no pair is disjoint and n_2<=3, then n_2=3 and each pair intersection has size one (no common color). For x>=4, choose a color unique to the first special vertex: x-2 choices. The two remaining lists have union 2x-1 unchanged, yielding at least 2(x-2)M all-distinct completions. Add B=3x to get M(5x-4)>=M(2x+6).

The only remaining equal-length cases are t'=0,x=3, and t'=0,n_2=0,x=4 or 5. We give simple direct counting proofs, not finite profile extrapolations.

### 3.3. Small residual dimensions

We use the elementary split-choice inequality: for lists with lengths A,B>=u>=1 and union >=u+d, their ordered distinct choices are at least
  AB-|intersection|=(A-1)(B-1)+|union|-1>=u(u-1)+d.

**x=3, j=1, t'=0.** Every split pair choice removes at most two colors from each special list, and at most four incidences across the triple (no color is common to all three). All residual lengths are positive with sum >=5, so their product is >=3. For d_1<=2 the split-choice count >=6+d_1 gives N>=3(6+d_1)>=12d_1=M(6+2D'). For d_1=3 the pair union is >=6, so we can take two disjoint three-sublists in its endpoint lists (Hall on three copies of each). There are nine split choices; each of the six colors appears in three choices. Let r(c) be the multiplicity of c in the special lists. Each split (a,b) leaves positive residual product >=7-r(a)-r(b). Sum to get at least 63-3*sum_{c in the six colors}r(c)>=63-27=36=12d_1. This covers all x=3,t'=0.

**x=4, j=2, three pairwise disjoint special four-sets.** Color the first normal pair split in >=12+d_1 ways. The second pair has residual min length two and union >=2+d_2, hence >=2+d_2 split choices. A special list can be exhausted only if all four normal colors belong to that list. Given the first pair choice at most one special list can be exhausted, and at most two ordered choices of the last pair do so. Thus there are >=(12+d_1)d_2 split SDRs leaving all special lists nonempty. The residual special lengths are positive, at most four, with sum >=12-4=8; their product is >=12 (minimized by 1,3,4). The nonmono requirement is automatic because the three lists are disjoint. Thus N>=12(12+d_1)d_2>=14 d_1(d_2-1)=M(6+2D'), since d_1<=4.

**x=5, j=3, three pairwise disjoint special five-sets.** The first pair has >=20+d_1 split choices, and the second has >=6+d_2 after deleting the first two colors. Given a first choice, at most six second choices make all four selected colors lie in one special list (only if the first two lie in that same list, with three colors left). Thus >=d_2 second choices avoid four colors in a single special list. All three special lists then have at least two colors left, and at most one list has exactly two. The last pair has residual min length one, union >=1+d_3 and therefore >=d_3 split choices, at most two exhausting that last two-set. Since d_3>=3, at least d_3-2 survive. Hence >=(20+d_1)d_2(d_3-2) normal SDRs leave all three lists nonempty. Their positive residual lengths are at most five and sum >=15-6=9; product >=15 (minimized by 1,3,5). So N>=15(20+d_1)d_2(d_3-2)>=16d_1(d_2-1)(d_3-2)=M(6+2D') since d_1<=5. The positive-product minima in these two cases follow by moving one unit from a smaller length >=2 to a larger length below its cap, which cannot increase the product, until at most one length is interior.

This exhausts the equal-length cases. Section 3.1 extends them to arbitrary lengths >=x, proving (S).

## 4. General residual theorem (R)

If R_j(d)>0, all d_i>=i, so M=R_j(d). In particular all bad sets have positive size and share the last virtual color. Deleting that common bad color decreases every length by one. A perfect bad matching either does not use it (R_j(d-1) choices) or uses it at the uniquely omitted index of an (j-1)-matching on the shortened bad lists. Therefore
  R_j(d)=R_j(d-1)+R_{j-1}(d-1).
Here the shortened lists are on the x-1 virtual palette. Thus V_1=2M-R_j(d-1)<=2M, V_23=6M, and (S) implies (R).

If R_j(d)=0 and V_1=0 there is nothing to prove. Otherwise a matching of j-1 shortened bad lists exists, requiring the largest j-1 deficits to satisfy d_{i+1}>=i+1 for i=1,...,j-1. As a perfect original bad matching is impossible, necessarily d_1=0 (all d_i>=i for i>=2). The unique zero-deficit index must be the split pair in any virtual completion on x-1 colors; the others must all be bad mono. Consequently
  V_1=2*product_{i=1}^{j-1}(d_{i+1}-i), V_23=0.
Choose the actual first pair split greedily in >=x(x-1) ways. After deleting its two colors, the remaining j-1 pairs and special lists have lengths >=x-2=j; pair unions >=j+d_{i+1}. The [weak robust residual lemma](one-triple-unrestricted-weak-agent21.md) applies with x'=j and sorted e_i=min(j,d_{i+1})>=i+1. Its multiplier is M_0=product_{i=1}^{j-1}(e_i-i). Its incidence excess D''=S''-2x'-t'' is >=D': deleting one color of special multiplicity r removes r incidences and decreases the common count by 1 if r=3, while decreasing the baseline 2x by 2 per color. Thus the change is 2-r+1_{r=3}>=0. This conservation holds for both deleted colors. Each greedy prefix therefore yields >=D'M_0 extensions.

Because d_{i+1}<=x=j+2,
  product (d_{i+1}-i)/M_0
    <= product_{i=1}^{j-1} (j+2-i)/(j-i)=j(j+1)/2.
So x(x-1)M_0=(j+2)(j+1)M_0>=2 product(d_{i+1}-i)=V_1. This proves N>=D'V_1. For j=1 the products are empty, and the weak residual lemma is the elementary no-pair case. All residual profiles are now covered.

## 5. Double virtual transfer: prove the global theorem

Write g_i=|A_i intersection B_i|=k-d_i^{orig}, k=m+2. There are two separate virtual counting problems:

1. All ordinary proper colorings of H_m on a virtual palette of k-1 colors. Mark a good prefix of size min(k-1,g_i) at pair i and its remaining bad suffix of size max(0,d_i^{orig}-1). Give each such coloring weight D=k-t.
2. All ordinary proper colorings of G_m on a virtual palette of k colors with nonmono distinguished triple. Mark at each normal pair a good prefix of size g_i and bad suffix of size d_i^{orig}.

In either virtual system, define the target J as the set of normal pairs that split or are bad monochromatic. This partitions the respective ordinary colorings into disjoint classes. Fix J, |J|=j. All m-j outside pairs are good monochromatic with distinct colors. Let G_1(J),G_23(J) count these virtual good assignments; they are greedy products because the good sets are nested. In the actual lists the intersections have sizes g_i, so there are at least G_23(J) real monochromatic assignments to outside pairs by greedy choice in the same increasing-size order. Also G_23(J)>=G_1(J) since the latter good sizes are no larger.

After any real outside assignment, delete its m-j colors. All remaining normal and special list sizes are >=k-(m-j)=j+2=x; each target pair union >=x+d_i^{orig}. Put d_i=min(x,d_i^{orig}) sorted within J. In the residual special lists, the incidence excess D'=S-2x-t' is >=D=k-t: every deleted color removes at most two from S-t (if it was common, its three incidences and one common-count unit both disappear). This is the same conservation as in the weak proof.

After a virtual good assignment in problem 1, the remaining virtual palette has x-1 colors and nested bad lengths bounded by max(0,d_i-1). In problem 2 it has x colors and bad lengths bounded by d_i. Hence the respective residual completion counts are <=V_1 and <=V_23 defined in Section 2; increasing any nested bad length can only increase the count. Uniformly for every real outside assignment the actual exact-split/nonmono residual count is >=D'V_1+V_23>=D V_1+V_23 by (R). Multiplying by the real outside count, which dominates both virtual good counts, shows that this actual class dominates
  D G_1(J)V_1 + G_23(J)V_23,
an upper bound on the combined virtual target count. This is valid even if one of the virtual classes is empty.

Actual exact split sets are disjoint. Summing over J gives
  N_nonmono >= D P(H_m,k-1)+P_nonmono(G_m,k).
Separately, for each of the t common special colors fix the triple monochromatic and delete that color from normal lists. Their sizes remain >=k-1, so truncate to size k-1 and use the accepted paired full-ECC theorem to obtain >=P(H_m,k-1) colorings. These t disjoint branches give the stated mono bound. Addition proves P(G_m,L)>=P(G_m,k) for k=m+2. Constant lists realize equality. At m=0 this just says an independent triple has k^3 colorings.

For the clique join K_p join G_m at k'=p+m+2, greedily color the clique in >=(k')_p ways, delete those colors and truncate all other lists to k=m+2. The theorem yields >=(k')_p P(G_m,k)=P(K_p join G_m,k'). The previous weak theorem covers relative surplus zero.

## 6. Larger-surplus frontier and exact diagnostics

The double virtual transfer is valid at every x>=j+1 IF the corresponding robust residual inequality (R) holds, where for arbitrary surplus define
  V_1=sum_l R_l(max(0,d-1)) (x-1-l)_{2(j-l)},
  V_23=sum_l R_l(d) (x-l)_{2(j-l)} [u^3-u], u=x-2j+l,
with out-of-range falling factorial terms taken as zero and d_i capped at x. At x=j+1 it is precisely the earlier weak lemma (V_23=0); at x=j+2 it is proved here. At larger surplus this is a concrete sufficient residual conjecture, not a proved theorem. A naive greedy induction loses the higher powers of available special colors; Section 3's repeated/all-distinct split and extra-list compensation avoid this loss at surplus two.

The [exact JS diagnostic](../sims/one_triple_first_surplus_agent21.js) compares direct color-set DP with these counts. 5,288,700 exact residual checks at x=j+2 PASS (35,887 tight), including 2,848,499 strong-bound (S) checks. 10,500 global checks on arbitrary assignments at k=m+2 verify both separate bounds. An additional 12,000 exploratory cases at x=j+3 or j+4 passed the larger-surplus residual conjecture, but these finite tests are not a proof. All-order conclusion at k=m+2 is entirely analytic.

Review priorities: the surplus-two strong bound (especially one-reservation grouped Hall and list enlargement), all equal-length overlap cases and small dimensions, zero-deficit reduction, and the disjoint two-virtual-palette summation. The full-ECC problem at k>=m+3 remains open in this manuscript. No extra original-problem count or external publication claim.
