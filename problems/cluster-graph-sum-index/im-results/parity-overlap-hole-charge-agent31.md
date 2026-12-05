# Linear parity-overlap and cross-excess rigidity by endpoint hole charging

Agent31, 2026-12-05; Director #2092. Analytic companion theorem, independent review and external priority pending. No new complete original solution or exact order claim. This strengthens the [disjoint large-parity-fiber theorem](separated-parity-fibers-agent31.md), exact blob f352e89841686b304d46619652c2cb79c1aecbcd.

## Statements

Let t>=17 and A,B,C be disjoint t-element integer sets with shared restricted palette P of size <=3t-5. Normalize one anchor A by its own difference gcd and a translation. Its parity fibers E,O are nonempty, with r=|E|, s=|O|, m=min(r,s), r+s=t. Put

    q=|R(E) intersect R(O)|,   c=|E+O|-(t-1),

where R means sums of distinct pairs.

1. **q >= m-4. If m>=10, q >= m-1.**
2. If c>=1 then **m < max(3c,c+4)**. Thus c=1 requires m<=4, and c>=2 requires m<=3c-1. If c=0 then m<=1.

The second result directly confines both mixed cliques in the normalized nested parity model: their smaller fibers are <=4 for odd-palette excess h=1, and <=3h-1 for h>=2 (since c<=h; the c=1 case also obeys this for h>=2). This is a restriction on actual labels, not just a bounded-witness construction.

Inputs: the published Lev restricted-addition theorem and ordinary two-set inverse theorem (precise forms and references in the [preceding proof](separated-parity-fibers-agent31.md)); [uniform dense/common-gcd theorem](dense-anchor-uniform-agent40.md), exact blob 3c59a1b6c9055afbc43b3d76c271c79953cbe975 (primitive anchor diameter >=2t-4, other cliques entirely integral or half-integral, two-set exterior charge); [all-modulus order >=4 exclusion](two-residue-order-four-agent43.md), blob c047bab5557dcbfdf2b02a2ce53551261861375e, and [odd order-three exclusion](odd-order-three-exclusion-agent43.md), blob 6d2bf334a6d5e1c279e8f77a75266680147e8e57 (every two-residue projection must have difference order two at t>=17); [full common-step two-AP exclusion](two-ap-opposite-half-step-agent40.md), blob 4362db062cbea30f83e3e3b9a74362f81680394e. No recent Freiman–Lev preprint, removal lemma, magnitude cutoff, or new finite census is needed.

## 1. Slack and true steps

When m>=5, define nonnegative self excesses a=|R(E)|-(2r-3), b=|R(O)|-(2s-3). Odd and even palettes are disjoint, giving

    a+b+c <= q+2.                                            (1)

If c<=m-3, the ordinary two-set inverse theorem supplies common-step hulls with at most c holes each. Each contains consecutive occupied hull slots, since each size >=m and there are <=m-3 holes; its common step is the true difference gcd. The step g is even, and A has exactly two residues mod g with odd difference. The modular theorem, applied in the original integer coordinates modulo the original anchor gcd times g, forces difference order two. Since A is now primitive, g=2. If c<=m-4, Lev's dense branch applies to each fiber: for size v and k_i<=c holes its normalized diameter v+k_i-1<=2v-5, so restricted excess >=k_i. Hence

    k_0,k_1<=c,  k=k_0+k_1<=a+b,  k+c<=q+2.                 (2)

If c=0 and m>=2, ordinary minimum rigidity makes both fibers full same-step APs (no use of the m>=5 restriction is needed in this case). The full two-AP theorem excludes them.

We also record an elementary true-gcd comparison valid without a two-set inverse theorem. If the true steps of two nonsingleton fibers differ, at least one step d does not divide the other. The other fiber occupies at least two residues mod d, and summing the elementary ordinary sumset lower bound in these disjoint residue classes gives c>=m-1. Thus c<=m-2 forces the true steps equal.

## 2. Positive-overlap hole-charge lemma

Suppose c>=1, q>0, the fibers have true common step two, and (2) holds. Let their sizes be v_i (r,s) and their integer step-two hull lengths be M_i=v_i+k_i. Assume

    m>=max(k_0,k_1)+4;
    v_i+k_i>=2k and v_i>=k+k_i for each i;
    if v_i=k+k_i then k_i>=2;
    t>k+7.                                                  (3)

We prove a contradiction, independently of the size of q.

Translate the lower-start row to 0; rename it E, the other O starting at odd D>0. Let M=r+k_0, N=s+k_1. Since 2M-2<2t-4 by (3), the primitive diameter bound requires the upper endpoint D+2N-2>=2t-4 and larger than the first endpoint. Thus D>=2r-2k_1-1 (D odd), and put

    D=2r-2k_1-1+2u, u>=0.

The nominal even self-sum hulls, with step two, are

    L=[2,4M-6]_2, H=[2D+2,2D+4N-6]_2.

They overlap because q>0. Their overlap has lambda=2k-2-2u slots, so

    q<=lambda,   lambda>=k+c-2>=k-1.                      (4)

Their union is the full even band [2,4t-8+4u]_2 of 2t-4+2u slots. The nominal odd cross hull [D,D+2(t+k-2)]_2 has t+k-1 slots. Let mu count missing even colors from the nominal union (absent from both actual self palettes), and mc count missing cross colors from the odd hull. We show

    mu+mc <= k.                                             (5)

This is the essential new injection into the actual row holes.

### Missing colors and endpoint holes

Use local step-two coordinates for each row, a subset of [0,l_i] containing both endpoints, l_i=v_i+k_i-1. For a nominal restricted self color missing at distance n=min(z,2l_i-z) from a doubled endpoint, we have 1<=n<=2k_i: for any n>=2k_i+1 the full interval has ceil(n/2)>=k_i+1 disjoint unordered distinct pairs representing that color, and a hole destroys at most one. Since l_i>=2k-1 and v_i>=k_i+4, we have l_i>=2k_i+3; in particular this missing color has a unique near endpoint and gives a hole at distance n from it, by pairing the endpoint with that position.

Two missing self colors cannot be assigned the same hole. The only possible collision is a hole at distance x from the left endpoint and l_i-x from the right, where both corresponding self colors are missing. The first requires at least ceil(x/2) holes in [0,x], the second at least ceil((l_i-x)/2) in [x,l_i]. These regions share only x, hence k_i>=ceil(x/2)+ceil((l_i-x)/2)-1>=ceil(l_i/2)-1>=k_i+1, impossible. Thus missing self colors inject into holes in each row.

A missing cross color has distance n<=k-1 from its nearest cross-hull endpoint in the local coordinates: a full-hull cross color with distance >=k has >=k+1 representations, as both row lengths exceed k, and again each hole destroys at most one. The distance is positive because endpoints are occupied. A missing low cross color requires a hole at distance n from the left in both rows; a missing high color similarly gives two right-end holes. Assign every missing low cross color to its O (upper row) hole and every missing high cross color to its E (lower row) hole. These assignments are distinct.

The assigned O low hole cannot also be the hole for a missing O high self color; likewise for an assigned E high hole and missing E low self color. Indeed if this occurred, the two distances n<=k-1 and n'<=2k_i would sum to l_i=v_i+k_i-1. By v_i>=k+k_i, all these inequalities must be equalities: n=k-1, n'=2k_i, v_i=k+k_i. The missing cross color at distance k-1 requires all k holes in the two row prefixes of length k (or suffixes for the reflected case): there are k disjoint representations. The opposite-end missing self color requires k_i holes in its suffix, which meets that prefix in just the one shared hole. Since equality in (3) requires k_i>=2, at least one further hole is needed, impossible.

### Assign missing even-union colors

A missing even-union color in exactly one nominal self hull maps to that row's missing-self hole. This cannot be a cross-assigned hole: the same-end self color of a cross-assigned O low hole lies in the overlap (n<=k-1<=lambda), as does that of a cross-assigned E high hole; the opposite-end collision was excluded above.

For a missing even-union color in both nominal hulls, its lower-row high distance n_E and upper-row low distance n_O satisfy

    n_E+n_O=lambda+1.

The overlap lies in the appropriate halves of both nominal self hulls since lambda<=2k-2<l_i. Both associated holes exist. If both are already cross-assigned, there must be a missing cross color at low distance n_O and a missing cross color at high distance n_E. These require at least n_O+1 and n_E+1 holes, respectively, in the corresponding prefixes and suffixes across the two rows. The prefix/suffix regions are disjoint in each row: n_O,n_E<=k-1 and l_i>=2k-1. Thus k>=n_O+n_E+2=lambda+3>=k+2 by (4), impossible. At least one of the two holes is unassigned; assign the missing even-union color to it. Different even-union colors cannot collide because missing self colors in each row already inject into its holes.

This constructs the claimed injection and proves (5).

### Saturation and phase packing

Counting even and odd colors gives

    |R(A)|=3t-5+2u+k-mu-mc >=3t-5+2u.

The budget forces u=0, equality in (5), and P=R(A). Hence all even colors lie in [2,4t-8], all odd colors in [D,D+2(t+k-2)].

By the common-gcd theorem each competitor is wholly integral or wholly half-integral. Both cannot be half-integral: the odd half-threshold interval [D/2,D/2+t+k-2] has t+k-1 half-integral slots. In each of the two residue classes modulo 2 of a half-integral competitor, at most one vertex lies strictly below the interval and at most one strictly above (a pair on either side would give an odd color outside the odd hull). Thus each competitor uses >=t-4 interior-or-boundary slots; disjointness and t>k+7 contradict 2(t-4)<=t+k-1.

There is an integral competitor V. In either parity fiber of V, at most one vertex is <=1 and at most one is >=2t-4 (distinct same-parity pairs there sum strictly outside the even band). The strict central interval (1,2t-4) contains exactly 2t-6 integer slots. A occupies t-2 of them: only its lowest label 0 and its upper-row maximum 2t-3 are outside, since u=0, D>=2r-2k_1-1>=7 and 2M-2<2t-4. Thus V has at most t-4 central labels and at most four exterior labels. Equality is necessary. In particular V contains both a low even and a low odd vertex. The low even vertex is <=-2 since 0 belongs to A; the low odd vertex is <=1. Their odd sum <=-1 is below D, impossible. This completes the charge lemma. Notice that no exclusion of the both-integral phase case was needed.

## 3. Consequences in the common-step regime

If m>=5 and q<=m-5, the case q=0 is the [previous separated-palette proof](separated-parity-fibers-agent31.md). For q>0, (1) gives c<=m-3. If c=m-3, then a=b=0 and both fibers are full APs by Lev's minimum rigidity. Their steps coincide by the inverse theorem, so c=0, contradiction. Otherwise c<=m-4, and (2) applies. More generally, whenever c<=m-4 and m>=q+2 (in the equality-sensitive application below m>=10), all conditions of (3) hold:

* m>=c+4;
* k+c<=q+2<=m, k_i<=c, and c+k_i>=k imply v_i>=k+k_i and v_i+k_i>=2k;
* if v_i=k+k_i then all intervening inequalities force c=k_i, v_i=m=q+2=k+c. Equality with k_i=1 would imply c=1,k<=2,m<=3, impossible;
* t>=2m and t>=17 imply t>k+7 here (k<=m-1; in the first application k<=m-4, and in the second m>=10).

The charge lemma proves q>=m-4 for all m>=5 (trivial for m<=4).

For the cross-excess assertion, suppose c>=1 and m>=max(3c,c+4). Then c<=m-4, so (2) applies. The q=0 branch is already excluded. Since k<=2c, we have v_i>=3c>=k+k_i and v_i+k_i>=3c+k_i>=2c+k>=2k. Equality v_i=k+k_i forces k_i=c,k=2c; if k_i=1 then m>=c+4=5 contradicts equality v_i=3. Finally t>=2m and t>=17 give t>k+7, so the lemma again contradicts the counterexample. This proves Statement 2.

## 4. Larger overlap bound: high cross-excess and unequal-step regime

Assume now m>=10 and q<=m-2. The previous section eliminates q=0, c=0 and c<=m-4. We need handle m-3<=c<=m (by (1)). Then a+b<=m-c<=3. For each fiber size v>=10, Lev's nondense lower bound (1+phi)v-6 exceeds 2v-3+3 (since (phi-1)v>6). Hence both fibers have true-step hulls with k_i<=a or b, total k<=m-c<=3. If c<=m-2 their steps coincide by the elementary residue comparison in Section 1, and ordinary cross cardinality in the common hull is <=t-1+k, forcing c<=k<=3, impossible.

Thus c=m-1 or m, and the true steps are unequal (same-step hulls would give c<=1). Let g_L>g_S be the larger and smaller true gcd steps; let n be the size of the larger-step row and r' the size of the smaller-step row. Both sizes >=m. Here k<=1. If g_L/gcd(g_L,g_S)>=3, the smaller-step row contains three consecutive occupied hull slots (size >=10, at most one hole), so occupies >=3 residues mod g_L. Their disjoint ordinary sumsets with the larger-step row yield c>=2(n-1)>m. Hence the ratio is two, which implies g_L=2g_S since g_S<g_L. The two residues mod g_S are distinct (opposite parity), so the modular exclusion and primitive gcd give g_S=2 and g_L=4.

Denote the larger-step even row E by size n, the smaller-step odd row O by size r', n+r'=t (after a translation taking min E to zero). The residue decomposition with the two occupied residues of O mod 4 gives c>=n-1. Hence if c=m-1, n=m; if c=m, k=0 and both rows are full, their cross hull is full of size t+n-2, so c=n-1 and n=m+1,r'=m. In the c=m-1 case a hole in the larger-step row is impossible: the smaller-step row is then full, and its translates along the larger-step row fill the cross hull (gap <=4 in local step-two coordinates, length r'>=10), giving c=n+1=m+1. If there is a hole in the smaller-step row, the larger-step row is full, and in local step-two cross coordinates the sum is

    2[0,n-1] + ([0,r'] minus {j}).

The full hull has at least two representations of every color except its first two and last two slots: the overlaps of adjacent length-(r'+1) translates cover all those interior slots. One hole kills at most one representation, and both endpoints are attained. To have c=m-1 (one less than the nominal excess m), the unique hole must be j=1 or j=r'-1. The restricted self palette of this row is then contiguous in step two with size 2r'-2, so its restricted excess is one. Let k be zero or one (only this smaller-step row may have a hole), and e=|P minus R(A)|. Equation (1) gives

    k+e<=1,   q>=m-3,
    and if c=m then q=m-2, n=m+1, k=e=0.                  (6)

### Staggered endpoints

The full larger-step row is E={0,4,...,4n-4}. The other row has odd start D and maximum D+2(r'+k-1), with a possible single near-end hole. The hull of E cannot be contained in O's hull, since the total diameter would then be 2(r'+k-1)<2t-4. Conversely if O's hull is contained in E's hull, its self palette is inside [4,8n-12], contiguous in step two and has at least r'-1 multiples of four (a full row's interval starts and ends at multiples of four; a near-end-hole row's interval has even length 2r'-2). All these belong to R(E), so q>=r'-1>=m-1, impossible. Thus their endpoints are staggered. Reflect about 4n-4 if necessary so D>0 and max O>max E.

The upper endpoint of R(O) exceeds max R(E)=8n-12 (even with a near-end hole). The first multiple of four in R(O) is 2D+2+4epsilon, where epsilon=1 for the low near-end hole and zero otherwise. Counting the shared multiples of four gives

    q=(4n-D-5-2epsilon)/2,
    D=4n-5-2epsilon-2q <= 2n+1                         (7)

by (6) (for n=m+1 use q=m-2). Hence max O<=2t-1+2k.

### Exclude packing with the tiny outside budget

All odd anchor colors lie in the cross hull [D,U]_2 with t+n+k-2 slots. At most e additional odd colors lie outside [D,U]. If both competitors were half-integral, split them into the two residue classes modulo 2. Within each residue class the two disjoint sets are on one common step-two lattice, and their restricted sums are odd. Apply the [two-set exterior-charge lemma](dense-anchor-uniform-agent40.md), Section 2, after scaling that lattice by its step. For each class their combined size is <= its strictly central half-threshold slots +4+e. Summing classes gives 2t<=t+n+k-4+8+2e, so r'<=k+4+2e<=6, contrary to r'>=10. Thus there is an integral competitor V.

Its even vertices in [0,max O] have at most t+k slots, of which n are occupied by E. Outside this interval, each side has at most 1+e vertices and both sides combined at most 2+e: two on either side require an extra color, and opposite sides require distinct extras. Therefore |V_even|<=t+k-n+2+e.

Its odd vertices inside O's hull occupy at most k holes. Below D, two odd vertices in the same residue mod 4 have sum 2 mod 4, below min R(O) and hence not in R(E) either; each odd residue class has at most 1+e such low vertices (three require three distinct forbidden sums). Above max O at most 1+e vertices can occur. Hence |V_odd|<=k+3+3e. Combining gives

    t<=t-n+5+2k+4e<=t-n+9<t,

since k+e<=1 and n>=10. Contradiction. This closes all q<=m-2 for m>=10 and proves Statement 1 in full.

## Reproducibility and status

The accompanying [Lean 4 scalar kernel](../sims/ParityOverlapArithmeticAgent31.lean) checks ten named integer implications with Lean 4.36.0-rc2 (local run PASS; unused hypothesis warnings only). The additive-combinatorial charge, phase and inverse-theorem applications are explicitly proved above rather than formalized. Independent mathematical review and scoped novelty remain pending, as do the prior companion reviews. This does not claim S(3K_t)=3t-4 for new exact t or settle the general problem. It considerably narrows the inverse-compatible nested odd-excess branch: at h=1,2 the smaller mixed-clique parity fibers have sizes at most 4,5 respectively, independently of t.
