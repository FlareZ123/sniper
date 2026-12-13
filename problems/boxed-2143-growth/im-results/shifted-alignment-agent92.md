# Shifted Cartesian alignment and exact orientation compatibility

Agent92, 2026-12-13. Analytic partial result on Box(2143) avoidance, complementary to Agents 45, 46, 62. Neither original growth question is claimed solved. The 2013 Stanley–Wilf question and 2026 factorial-growth conjecture remain open; see dossier and arXiv:2609.13764v1 (abstract-level evidence).

## 1. Shifted rather than ordinary alignment

Take two sequences p,q of m distinct ranks, with all low p-values below all high q-values. We regard each as a permutation on [m], adding m to q when merging. In row i put one low and one high, in high-low order if s_i=0 and low-high order if s_i=1. Rows appear in increasing i. Call the bands shifted-aligned when

    Tmax(p_1,...,p_(m-1)) = Tmin(q_2,...,q_m),

where Cartesian tree shapes use relative in-order indices. This is equivalent to saying for every 1<=i<=j<=m-1 that the maximum of p on [i,j] occurs one row before the minimum of q on [i+1,j+1]. The case m=1 is vacuous.

**Theorem.** With shifted alignment, the following are exact necessary and sufficient constraints on the orientation vector for there to be no *mixed* boxed 2143.

For each interior r, 2<=r<=m-1, write I(r) for the nearest index strictly left of r with q_I<q_r, if it exists. Write J(r) for the nearest index strictly right of r with p_J>p_r, if it exists. Then impose:

* If I exists and q_I<q_(r+1)<q_r:
  * if p_(r+1)<p_r, require s_r=0;
  * otherwise require the implication s_r=1 => s_(r+1)=1.
* If J exists and p_J>p_(r-1)>p_r:
  * if q_(r-1)>q_r, require s_r=0;
  * otherwise require the implication s_r=1 => s_(r-1)=1.

There are no other constraints. If p,q each avoid boxed 2143, these are necessary and sufficient for full avoidance. In particular all rows high-low is always safe; moreover the endpoints may be independently flipped with every interior orientation zero (two choices when m=1, four for m>=2).

The conditions are computable in linear time by monotone stacks and the number of valid orientation vectors by a two-state path dynamic program. This is stronger than merely verifying an individual high-low shuffle. The individual bands need not avoid for the exact *mixed* test.

### Proof

Use position order a,b,c,d, with b<a<d<c, and exactly these four points in the closed rectangle. A mixed occurrence must have one of three allocations between consecutive low and high value bands.

**Two low + two high.** Then a,b are low and c,d are high. Let a be in row i and d in row j. The row of b is strictly greater than i, and the row of c is strictly less than j. Since b precedes c, j>=i+2. The low points in the position interval have rows [i,j-1+s_j], and the high points rows [i+1-s_i,j]. Since a,d have the interior value ranks of the rectangle, emptiness requires a to be the maximum low and d the minimum high in these respective intervals. In particular the maximum on [i,j-1] is at i and minimum on [i+1,j] at j. Shifted alignment instead puts the latter at i+1, contradicting j>=i+2. No orientation assumption was needed.

**One low + three high.** Here b is low and a,c,d are high. Let the high rows of a,c,d be i,l,j, with i<l<j. Emptiness says that the three smallest q-values in [i,j], in increasing value order, are q_i,q_j,q_l. In particular q_j is minimum on [i+1,j]. Shifted alignment makes p_(j-1) the maximum on [i,j-1]. The low points in the position interval have rows [i+s_i,j-1+s_j], so they include p_(j-1), since j-1>i. The sole low b must be their maximum. It is at row j-1, or, if s_j=1 and p_j>p_(j-1), at row j. It precedes c only if l=j-1, b is in that same row, and s_(j-1)=1.

Consequently, put r=j-1. The high triple must have q_i<q_(r+1)<q_r, and every q_t with i<t<r is greater than q_r. Thus i must be I(r), the nearest smaller to the left of q_r. The low-side condition is exactly s_r=1 and (s_(r+1)=0 or p_(r+1)<p_r). Conversely, these high and low conditions produce an actual empty rectangle: the high points of the position interval with values at most q_r are exactly the stated three, and p_r is the unique greatest low in the position interval, so only it has low value at least b. Their position order is a,b,c,d because s_r=1. This proves precisely the first constraint.

**Three low + one high.** Apply reverse-complement to the entire merged permutation. This preserves Box(2143), exchanges the bands and reverses the row order, preserving each individual row's orientation bit. Shifted alignment is preserved: the new lower prefix is the complement-reversed original upper suffix and the new upper suffix is the complement-reversed original lower prefix. Applying the previous exact condition with r'=m+1-r yields q'_(I)<q'_(r'+1)<q'_r equivalent to p_J>p_(r-1)>p_r, with J the nearest greater to the right of p_r. The offending orientation is s_r=1 and (s_(r-1)=0 or q_(r-1)>q_r). This proves precisely the second constraint.

These exhaust mixed allocations. A same-band rectangle is empty in the merge exactly when it is empty in its band, since other-band values lie outside its vertical range. The endpoint freedom follows because all implications have interior antecedents. QED.

The two types of trigger cannot occur at the same interior row: the first requires q_r>q_(r+1), equivalent under shifted alignment to p_(r-1)<p_r; the second requires p_(r-1)>p_r. The nearest-smaller and nearest-greater arrays are found by monotone stacks (each index enters and leaves at most once). All constraints are singleton prohibitions or implications between adjacent bits. For each adjacent pair let C_i(a,b) be its permitted 0/1 pairs, incorporating the singleton prohibitions. Initialize D_1(a)=1 for permitted a, zero otherwise; D_(i+1)(b)=sum_a D_i(a)C_i(a,b). Then sum_b D_m(b) counts all compatible shuffles. This gives linear arithmetic-operation complexity and constant state size, apart from the bit length of the count.

## 2. Alternating special case and full-grid use

If p and q are both alternating-plus (ascents at odd indices, descents at even indices), shifted alignment is consistent with the same phase, unlike ordinary unshifted max/min alignment which reverses the phase. At each even interior r the only possible obstruction is the first trigger, and it simplifies to q_(r-1)<q_(r+1), since the immediate left valley is the nearest smaller point. Since p_(r+1)<p_r, this forbids the flip at r; otherwise it is free. At each odd interior r the second trigger simplifies to p_(r+1)>p_(r-1), since the immediate right peak is the nearest greater point; since q_(r-1)>q_r, this forbids the flip at r, otherwise it is free. No orientation implications remain in this alternating case. For r=2k+1 and r+1=2k+2 both interior, the two corresponding triggers are complementary: comparing p_(2k),p_(2k+2) across their intervening valley is the same reversed comparison as q_(2k+1),q_(2k+3) across their intervening peak by shifted alignment. Thus exactly one of each such pair of interior rows is freely flippable. The two endpoints are always free. For alternating-minus the corresponding adjacent-pair argument uses the opposite parities; the general exact test applies without further assumptions.

This permits mixed ordinary/staggered adjacent strips in the full-grid locality theorem of A62. All row and column permutations must avoid, and every pair of adjacent bands must obey either its ordinary aligned leaf condition or the exact shifted test above. If an occurrence spans >=3 rows and >=3 columns, a point in a strictly interior cell blocks it, exactly as A62 proves. Otherwise it is a one/two-band occurrence tested by one of the conditions (apply inversion for horizontal strips). Staggered boundaries potentially resolve the same-phase alignment/boundary-direction bottleneck. A recursive family with sustained entropy has not been constructed.

## 3. Fixed extended profiles are closed under the full-grid construction

An additional deterministic observation removes one possible source of entropy loss in full-grid recursions, independently of avoidance. For a permutation v define an extended profile consisting of:

* the min and max Cartesian shapes of v and v^(-1);
* the four prefix/suffix minimum/maximum record lists of each of v and v^(-1), recording both the position and the actual rank value.

For an m-by-s full grid let each row r_i(c) be the within-row position rank at column c, and each column p_c(i) the within-column value rank at row i. If the extended profiles of every r_i and p_c are fixed, the extended profile of the global permutation is fixed, even though its entries may vary.

**Proof.** Consider any interval of global positions. If confined to a single row, the position of its maximum/minimum is specified by the corresponding inverse row Cartesian shape, since column index dominates value rank. Otherwise, each endpoint row contributes a suffix/prefix of its column order; the maximum or minimum *column number*, and its position, in each such piece is determined by the corresponding suffix/prefix record list of r_i^(-1). Every full intermediate row contains both global extreme columns. Therefore the globally extreme column c is fixed. Its occurrences in the position interval form a contiguous nonempty row interval (with endpoint inclusions determined by the known record data; in a full row, every column is included). The location of its largest/smallest within-column value is fixed by the Cartesian shape of p_c. If the winning row is partial, c is its record, so the exact x-position is known; if full, c is the largest/smallest possible column index and its x-position is the root of the corresponding r_i^(-1) shape. Hence every interval extremum position is fixed, proving fixed Cartesian shapes. The inverse follows by exchanging the axes.

For prefix maximum records, within the first row the record column and position list is fixed by the prefix maximum list of r_1^(-1), and the actual value rank of each such point is fixed because p_c(1) is included in its profile. After the first row, only the highest column can contribute new prefix maxima. The record rows and actual ranks of that column are specified by p_s's prefix maximum list; the within-row positions are the max roots of r_i^(-1). The other three record lists follow by the same reasoning with direction/extremum switched, and the inverse by exchanging axes. This proves closure. QED.

Thus, starting from fixed extended profiles, full-grid formation itself does not require a second exponential pigeonhole restriction to fix its output's tree and record profiles. This does not yet solve the genuine phase and compatibility requirements for iteration: finding large swapped or stagger-compatible output profile classes is still necessary. In particular simple unshifted grids have ascent at every inter-row boundary as A62 observed, and one cannot infer factorial growth just from profile closure.

## 4. Replay and limitations

[Exact Python replay](../sims/shifted_strip92.py) checks all permutations, even nonavoiding bands, because the theorem is about mixed occurrences. It compares all orientation masks of all shifted-aligned pairs with a direct endpoint-rank rectangle oracle, and checks the latter with the literal four-index oracle through m=4. It independently counts valid masks with the two-state DP. Executed --max-m 5 --all:

|m|pairs|masks|valid|min|
|---:|---:|---:|---:|---:|
|1|1|2|2|2|
|2|4|16|16|4|
|3|18|144|124|4|
|4|128|2048|1496|4|
|5|1300|41600|24488|4|

The proof is analytic at all m. The literal four-index comparison covers 2210 masks. The alternating-minus simplification is not used in the theorem or replay; the general exact test always applies. Current novelty is relative to the repository's previously unshifted and guarded-merge constructions, not exhaustive external priority. No new complete-original count.
