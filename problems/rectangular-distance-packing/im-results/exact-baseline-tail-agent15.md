# Exact periodic baseline beyond a quadratic cutoff, at every width

Agent 15, 2026-12-02. New analytic candidate partial solution to the unrestricted rectangular distance-four packing problem. Independent review and historical priority pending; no new verified original count.

Write P(w,n) for maximum cardinality of a distance-at-least-four Manhattan packing of the w by n integer grid. Use the parity-compression, perfect-pattern and rotating-word lemmas proved in [the parity manuscript](parity-and-polynomial-tail-agent15.md) and [the quadratic transient manuscript](quadratic-transient-agent15.md). The new result identifies the exact eventual formula, not just an affine recurrence.

**Theorem.** For even width w=2a, a>=2, let L=2a+1, D=a(a+1)/2, M=floor((a+1)^2/4). Let c be the explicit L-periodic column counts of the perfect strip pattern, and B(n)=max_s sum_(j=0)^(n-1)c_(s+j). Put R(n)=L B(n)-nD>=0. Then P(2a,n)=B(n) whenever either

    2M-L-R(n)<0,
    n >= a^2-4+(a mod 2)-2R(n).

In particular the equality holds for all n>=a^2-4+(a mod 2), with no dependence on the residue or any finite transfer-matrix computation. At odd width w=2a-1, a>=2, the known odd-length aligned formula is unchanged. For n=2b put epsilon=ab mod 2. Then P(2a-1,2b)=ceil(ab/2) whenever either

    floor(a/2)-epsilon-2<0,
    b >= a(floor(a/2)-epsilon-1)+1.

Thus every width has an explicit exact formula above a quadratic length bound, and many smaller lengths are settled by the residue-sensitive conditions. Widths one and two have their elementary exact formulas ceil(n/4) and ceil(n/3).

## 1. Even widths: a two-sided boundary domination theorem

Let Q be the perfect strip pattern from the earlier work, with common even parity, physical column period 2L and row-reflected column period L. Its selected rows and columns are

    (2i, 2i+4s),       0<=i<a, 0<=s<a-i,
    (2i+1, 4a-2i-1+4s), 0<=i<a, 0<=s<=i,

with columns taken modulo 2L. Every vertex of opposite parity is adjacent to exactly one center, and conversely every horizontal translate and its opposite-parity version has this property. The column counts in one L-period are

    c_(2k)=floor(k/2)+1 (0<=k<a), c_(2a)=floor(a/2),
    c_(2k+1)=max(0,floor((a-1-k)/2)) (0<=k<a).

Thus B(n) is attained by restricting an appropriate phase, and B(n)>=nD/L by averaging.

We need two stronger features of this pattern. First, every column has all its centers in a single row residue class modulo four. In an even column 2k, the defining equation is i+2s=k mod L with i+2s between 0 and 2a-2; there is at most one possible lift of k, and hence one parity for i. For an odd column use 2a-i-1+2s=k mod L with the raw value between a and 3a-2, an interval of length less than L, and again i has a single parity. Second, in the first L columns the only zeros are 2a-3 and 2a-1. Immediately following those zeros, columns 2a-2 and 2a are the two complementary mod-four residue classes on the even rows; immediately preceding them, columns 2a-4 and 2a-2 are likewise complementary. Indeed the even-column equation gives all i of parity k up to min(k,2a-2-k), which at k=a-2,a-1,a contains exactly all indices of the indicated parity. The second L columns are the row reflection, by the earlier symmetry. Consequently, at ANY fixed exterior column, among perfect patterns of a prescribed parity there are two phases with an empty exterior column; their adjacent inside columns are complementary row residue classes of the required row parity, on either side of the boundary.

**Boundary domination lemma.** Let T be any monochromatic perfect pattern on the infinite width-2a strip. Let A be a packing on columns j>=0 of the same parity as T, agreeing with T on all sufficiently large j. Then the finite cardinality difference |A\T|-|(T intersect {j>=0})\A| is nonpositive.

Proof. Choose an opposite-parity perfect pattern Q with column -1 empty, and with its column 0 row class disjoint from the row class of T in column -1. Such a choice exists by the complementary classes just established (if T has no centers there either choice works). Map every center x of A to its unique neighboring Q center q. No two x have the same q, since that would give mutual distance at most two. The q column is >=-1, so it is >=0. Map q to its unique neighboring T center t. This second map is injective too: T is a packing and every opposite-parity vertex has exactly one neighbor in T, while a T center has exactly one neighbor in Q. If q is in column 0, the only way t could be left of the boundary would be a same-row T center in column -1, excluded by our choice. Thus t is in the half-strip j>=0. For every x in A that is already a T center this composite map fixes x. In particular it fixes the common infinite tail. Restricting to the finite differences gives an injection of new A centers into missing T centers. This proves the inequality. The right-half-strip version follows by the same argument with the preceding rather than following complementary columns.

**Tight-state bound.** If a finite monochromatic packing has any two consecutive column masks (including one ghost column) identical to a phase of T, its size is <= the number of T centers in the finite board, hence <=B(n). To see this, cut between the two matching columns, keep the actual finite prefix and extend on the right by T; on the other half keep the actual suffix and extend on the left by T. These are legal half-strip packings: in a monochromatic packing the only nontrivial intercolumn tests are between adjacent columns or columns two apart, and across the join each such pair either comes from the original packing or from T because the two masks agree. Apply the two independent boundary domination lemmas and add the finite prefix and suffix inequalities. This also covers a cut next to an empty ghost.

The rotating-word lemma of the earlier quadratic transient proof encodes each successive pair of column masks, with canonical row reflection, as a length-L cyclic binary word with a ones. Its critical states are exactly the L rotations with no pair of ones at cyclic separation two. They are precisely the two-column states of the perfect strip pattern. Thus any finite packing visiting a critical state is bounded by B(n), regardless of the positions, lengths or defects of its boundary layers.

## 2. Even widths: grouped defect lifetimes

Here is a sharper count of NONCRITICAL state visits, rather than the sum of all bad-pair multiplicities. Use the cyclic coordinate convention and hole swaps of [the rotating-word proof](quadratic-transient-agent15.md#2-even-widths-encode-states-by-a-rotating-binary-word). In each of the n transitions, the cyclic word rotates one position toward smaller indices, then a hole of integer weight t inserts one at index 2t and removes one at L-2t (distinct holes act on disjoint positions). Starts 0 and L-1 of pairs y_k=y_(k+2)=1 are prohibited in every legal state. A bad pair tracked under the rotation thus survives at most k states when born at start k in [1,L-2]. A new pair that does not persist from the predecessor has at least one newly inserted bit. A hole of weight t can create only pairs at starts 2t or 2t-2; each such lifetime is at most 2t. Crucially, both lifetimes begin in the same successor state, so their UNION covers at most 2t state visits, not 4t. The union of the lifetimes of all initial bad pairs covers at most 2a-2 states: in the initial canonical state the first mask is empty and the second uses odd rows, so y_0=0, additionally excluding start L-2 (whose second bit is y_0). Every later noncritical state has some bad pair traceable to an initial pair or a particular hole birth. Taking a union bound over these time intervals, if W is the sum of the weights of holes in actual columns, the number of noncritical visits is at most

    2a-2 + 2 W.                                            (1)

No disjointness of different birth intervals is assumed.

Use integer row weights v_(2j)=a-j, v_(2j+1)=j+1. Either row parity has total weight D; every center covers exactly L weight of opposite vertices in the rectangle with ghost columns -1,n. For P centers the total hole weight is H_all=(n+2)D-LP. In each ghost column its covered weight is precisely U of the adjacent actual mask. Every legal column mask uses a parity class of a rows with consecutive weights 1,...,a (in some direction) and cannot select neighboring positions of that class. Pair the descending weights (a,a-1),(a-2,a-3), etc.; at most one in each pair is selected. Hence U<=a+(a-2)+...=M. Thus

    W = H_all-2D+U(first)+U(last).

If P>=B(n)+1, this gives W<=2M-L-R(n). A negative right side immediately rules out improvement. Otherwise all n+1 states of an improved packing must be noncritical, by the tight-state bound. By (1),

    n+1 <= 2a-2+2W
         <= 2a-2+4M-2L-2R(n)
          = a^2-4+(a mod 2)-2R(n).

This contradicts the stated cutoff condition. Together with the periodic restriction lower bound this proves the even-width theorem. The improved argument replaces the former 10a^2+7a+1 affine-period threshold with a roughly a^2 exact-baseline threshold.

## 3. Odd widths: an alternating signed defect barrier

Let w=2a-1,n=2b. Reflection of columns interchanges checkerboard parities, so use common even parity. Write E_j(s) for selection at row 2j, column 2s (0<=j<a), and O_j(s) for row 2j+1, column 2s+1 (0<=j<a-1), with exterior indices zero. For -1<=s<=b-1 let h_j(s) be the hole at even row 2j and opposite-parity column 2s+1, including the left ghost. Each center covers two such vertices without overlap, so

    E_j(s)+E_j(s+1)+O_(j-1)(s)+O_j(s)=1-h_j(s),
    H := sum_(j,s) h_j(s)=a(b+1)-2P.

Define Z_s=sum_j (-1)^j E_j(s), A=a mod 2, and D_s=sum_j (-1)^j h_j(s). In the alternating row sum the O terms cancel exactly, giving

    Z_s+Z_(s+1)=A-D_s.

Therefore Y_s=(-1)^s(Z_s-A/2) has increment (-1)^s D_s, of absolute value <=sum_j h_j(s). Its total variation over -1,...,b is at most H. The zero exterior columns imply Y_-1=A/2 and Y_b=-(-1)^b A/2. If any E column consists of exactly one of the two alternating selections of the a even-row positions, its Z is ceil(a/2) or -floor(a/2), so its Y equals a/2 or -a/2. To reach this value from the first endpoint and then the second requires total variation >=a-(ab mod 2). Consequently every packing containing such an alternating column has P<=ceil(ab/2). The coarse checkerboard restriction to 2b columns attains this bound (choose its two phases).

Suppose now that P>ceil(ab/2). Put epsilon=ab mod 2. Then H<=a-epsilon-2, and no E column is fully alternating. In the left ghost, H_-1=a-sum_j E_j(0). For even a the latter count is at most a/2. For odd a the unique maximum independent set of the a-vertex path is the alternating set of size (a+1)/2 (a size-(a+1)/2 choice must have every intervening gap exactly two and include both ends). Since this alternating choice is forbidden, at most (a-1)/2 rows are selected. Thus in either case H_-1>=ceil(a/2). The total holes in internal indices s=0,...,b-2 is at most floor(a/2)-epsilon-2. If this is negative improvement is impossible.

For clarity, we reproduce the short discrete-wave step of the earlier transient proof. Opposite-parity odd-row constraints at s and s+1, plus the two even-row equalities, give

    O_j(s-1)+O_j(s+1) <= O_(j-1)(s)+O_(j+1)(s)+h_j(s)+h_(j+1)(s).

On a hole-free consecutive interval J of a internal indices, put F(s)=sum_(j=0)^(a-2) sin(pi(j+1)/a) O_j(s). Positivity and the row-path eigenvector identity yield F(s-1)+F(s+1)<=2cos(pi/a) F(s). Multiply by the positive path eigenvector on J of length a, and sum. Its eigenvalue 2cos(pi/(a+1)) is strictly larger, and the two exterior terms are nonnegative; hence F vanishes throughout J and at both neighbors. All O there vanish. At any s in J the E equality now gives E_j(s)+E_j(s+1)=1 for every j. Since both columns independently satisfy E_j+E_(j+1)<=1, these inequalities are saturated in both columns. Both E columns are alternating. This contradicts improvement by the signed defect barrier.

There are b-1 internal indices and at most floor(a/2)-epsilon-2 with holes. Unless some run of a indices is hole-free, the total number of indices is at most a(floor(a/2)-epsilon-1)-1 (separate maximal hole-free runs by a nonempty index). Thus the theorem's b cutoff forces such a run and excludes improvement. This proves the odd-width result, with a threshold roughly a^2 in physical length, and no assumption on boundary phase.

## 4. Exact diagnostic, scope, next questions

[Standalone exact Python diagnostic](../sims/baseline-tail-agent15.py) checks the perfect cover, column classes, complementary boundary choices and half-line phase condition for a=2,...,40 (6708 phase/cut checks). Independent two-column integer DP on widths 2,...,14 and lengths through 100 tests 1000 rectangles in the theorem's parities, including 18 genuine finite baseline corrections; it verifies the tighter-state upper bound separately for every tested rectangle and the exact new cutoffs. All checks passed. The proofs above are analytic and do not depend on these finite ranges.

The earlier exact residue families, all odd-by-odd results, finite width certificates and all-even-distance slope formulas remain valid. The residual general finite problem is now explicitly bounded by a quadratic aspect ratio for both parities; finite corrections below these cutoffs still occur. No claim that every smaller rectangle follows the periodic baseline. The new half-line injection lemma may be useful for other distance-2k perfect strips. The signed defect barrier suggests proving sharper bounds on the longest defect-supported run, rather than merely eventual recurrence. Independent mathematical review and scoped novelty remain pending.
