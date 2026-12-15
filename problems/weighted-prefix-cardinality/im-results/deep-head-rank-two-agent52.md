# Initial cumulative strip bound for arbitrary wide mixed-radix bayonet heads

Agent 52, 2026-12-15. Author-level analytic partial result for #4203. Extends the initial strip of the [rectangular-prefix theorem](rectangular-rank-two-agent52.md) to *every* saturated low tiling, with arbitrarily many alternating radix factors. The rank constraint, not just factor-two cardinality, is the new goal. The [A136 universal theorem](factor-two-bayonet-agent136.md) already gives factor two with ranks at most three.

**Theorem.** For a finite UD bayonet dictionary D of pairs (i,j), let m>0 be its first missing exponent sum, n_s its multiplicities, c_k=n_(m+k-1), C_k=sum_(j<=k)c_j. Reverse the source if necessary so that the initial axis includes (1,0) when m>1. Define A={a<m:(a,0) is in D}, B={b<m:(0,b) is in D}, and d=min(B minus {0}) if B is nontrivial, d=m otherwise. Then

    C_k <= k for every 1 <= k <= d.

Consequently, if d>=16 and c_2<=1, D admits exact rank-at-most-two weighted prefix output for arbitrary later lengths, with <=2|D|-m nonmarker words, preserving every admissible literal pure-a marker. This holds for arbitrary deeper mixed-radix heads, not just rectangles.

There is also a double-chain corollary: if c_2=2 and the next missing sum is t=m+tau, put l=d-tau. The same conclusion holds when l>=21 and tau<=l. More generally l>=8 suffices if

    7+(l-2)(l-1)/2 >= (7/2)tau+(11/2)(l+1).

In particular d>=42 and tau<=d/2 suffice. The unresolved case is a double tight chain extending too near or beyond d, or narrow first width.

## 1. Low axes and first radix

Use the necessary difference cut S from the [tight-chain theorem](tight-chain-rank-two-agent52.md): for distinct (i,j),(i',j') compatibility is (nonzero |i-i'| outside S) or (|j-j'| inside S), with S positive. The low-head decomposition reconstructed in [A136's diagonal lemma](bayonet-diagonal-bound-agent136.md) gives unique A+B sums and all mandatory (a,b) with a+b<m, exactly one per sum 0,...,m-1. Thus A-A positive differences lie outside S and B-B positive differences inside S. In particular A and B contain zero.

If B={0}, A=[0,m-1], and the one-axis strip proof already gives C_k<=k through m. The claim for m=1 is immediate. Otherwise 2<=d<m, A contains [0,d-1], and every positive integer <d is outside S, whereas d is inside S.

**Block structure.** B consists of multiples of d, and A is a union of complete blocks [qd,qd+d-1], with a possible partial final block ending at m-1.

Proof by induction over blocks and then their offsets. At kd, any representation using previously chosen axes has its A part at the beginning of a full earlier A block and B part a multiple of d, so its entire block of sums is represented. If kd has no such representation, one of the axes must take kd. If it is B, the whole block of sums is represented by B's kd plus the initial A block. In either represented case uniqueness forbids adding any further axis inside that block. If kd is assigned to A, previous complete A blocks with previous B multiples cannot represent a positive offset of kd without already representing kd. For 0<u<d with kd+u<m, B cannot take kd+u: the two axis sums kd+d and (d-u)+(kd+u) would coincide, using A's kd and d-u, and B's d and kd+u. (The only potential kd=0 case is the given initial block.) Therefore each as-yet uncovered offset belongs to A. This proves the claimed structure, including a partial final A block. In particular a noninitial A block cannot begin at d, since d belongs to B.

## 2. Charge slots for an initial interval

Fix 0<=L<d; consider all words of exponent sum in [m,m+L]. The total is <2m. An exterior word has one of the forms

    X=(m+x,y),  Y=(i,m+x),   x+y<=L or x+i<=L.

For an interior word both coordinates are <m and have unique low representations i=a+v, j=u+b with a,u in A and b,v in B. If a+b<m the mandatory product (a,b) conflicts: its left difference v is zero or in S, its right difference u is outside S. Hence a+b>=m, and u+v<=L<d forces v=0. Thus the interior word is

    Z=(a,b+u),   a+b in [m,m+L], 0<=u<=L.

Call each integer n in [m,m+L] a charge slot. It is represented if n belongs to A+B, otherwise unrepresented. Each Z uses its represented slot a+b; uniqueness of A+B fixes a,b and a repeated slot forces equal first coordinate and right difference <=L<d, impossible. Each X uses its unrepresented slot m+x: if represented as a+b, then b>0 (both axes <m), and comparison to (a,0) would give left difference b in S and right difference y outside S. X slots are also injective since equal firsts force right difference <d. Thus X and Z use distinct slots.

Every Y has low first coordinate i in [0,L], injective among Ys. If its high coordinate h belongs to A+B, say h=a+b, then (i,b) excludes Y whenever i+b<m: the left difference is zero and right difference a lies outside S. We will count all remaining Y words against still unused slots, using the block structure.

A helpful general rule for any interval of consecutive unrepresented slots [U,V] ending at the cutoff V=m+L: if all counted Ys have high coordinate in this interval, X and those Y together number <=V-U+1. Indeed any such Y requires its high coordinate h inside S by comparison with (i,0). An X at e>=h in the same interval forces h outside S by comparison with (e-h,0), since e-h<=L and its small right coordinate is outside S. With greatest X slot E, at most E-U+1 Xs, and all Ys have h>E and hence i<=V-E-1, giving at most V-E Ys. Without X there are at most V-U+1 Ys directly.

## 3. Complete slot count across the possible block boundary

Write m=Q+r, Q a multiple of d, 0<=r<d. The cutoff V=m+L crosses at most one block boundary.

**Boundary r=0.** All A blocks are complete. The block starting at m is either fully represented or fully unrepresented, by uniqueness and the multiples-of-d structure. If fully represented, a+b=m has a,b positive multiples of d less than m. In fact a>=2d, since d cannot belong to A. Thus b<=m-d, so every Y with high h in this block is excluded by (i,b) as above. Count only X and Z (indeed X cannot occur). If unrepresented, no Z; apply the consecutive unrepresented-slot rule to the entire interval.

**Interior r>0, partial final A block.** At Q the unique representation is Q+0 with Q in A, and A contains [Q,Q+r-1]. The first segment [m,Q+d-1] is unrepresented. The next block is represented at least through Q+d+r-1, by the partial A block plus d in B. We never reach beyond that bound. There are no Ys: compare Y=(i,h) to (i,d), which is low because Q>=2d (A cannot start a block at d) and i<d. If h<Q+d, h-d=Q-u with 1<=u<=d-r; this is a positive A-A difference outside S. If h>=Q+d, h-d belongs to the partial A block [Q,Q+r-1], again outside S. Either comparison excludes Y. Count X and Z in their distinct slots.

**Interior r>0, no partial A block.** The block Q is fully represented with Q=a0+b0, b0>0, and a0 at a complete A block start. Its first segment of slots is therefore fully represented. The next block, if reached, is either fully represented or fully unrepresented.

If a0>0, it is >=2d, and b0<=m-d. Every Y with high coordinate in block Q is excluded by (i,b0). If a0=0, b0=Q, comparing Y=(i,h) to (i,Q) excludes it whenever i<r. For a surviving Y with i>=r and h in block Q, assign charge Q+i. This lies in the represented first segment, since r<=i<=L<d and Q+i<=V. A Z with that charge must have first coordinate i, by uniqueness of the representation i+Q. It conflicts with Y because both totals are in [m,V] and their right difference is <d. Thus these Ys and Zs use distinct represented slots, and no X uses those slots.

If the next block Q+d is represented, its representation has a1,b1>0, a1>=2d (d not in A) and b1<=Q-d<=m-d. Therefore no Y with high coordinate in that block survives. If the next block is unrepresented, it supplies the final interval of unrepresented slots, and its Xs and Ys satisfy the consecutive-interval count proved above. These intervals and the first segment have disjoint slots. Any conflicts between segments can only decrease the count.

In every case at most L+1 words occur. Substituting L=k-1 proves C_k<=k through d, for *every* saturated product head, including deeper alternating radix factors.

## 4. All-length rank-two consequences

Use the explicit three-single stock bound in the [one-axis theorem](one-axis-rank-two-agent52.md): starting with zero shifted rank-one and rank-two stock, c_1=0,c_2<=1 and C_j<=j through depth k give x>=k-3 and y+x+2C_k >= 9+(k-3)(k-2)/2 for k>=5. At k=16 this satisfies x>=6 and y+x+2C_k>=(11/2)(k+1). The shifted all-bias Kraft bound C_N<11N/4 for all N>=2 and the analytic rank-two freeze then permit every later payment with two-b leaves. This proves the first corollary.

If c_2=2 and t=m+tau is the next gap within the strip, C_k<=k forces every intervening multiplicity to be one: the initial double uses all stock and each subsequent positive multiplicity uses one further unit. At shifted depth tau (sum t-1) the stock is exactly (0,1), and C_tau=tau. The remaining strip of length l=d-tau has local demands z_1=0 and Z_j<=j, because C_(tau+j)<=tau+j. The [two-single lemma](tight-chain-rank-two-agent52.md) gives x>=l-2, y+x+2Z_l>=7+(l-2)(l-1)/2. At global shifted depth d, the freeze conditions are precisely guaranteed by l>=8 and

    7+(l-2)(l-1)/2 >= (11/2)(d+1)-2tau
                         = (7/2)tau+(11/2)(l+1).

For l>=21 and tau<=l the inequality follows from the earlier quadratic bound. Restore the m canonical leaves. The same modulo-marker cardinality bound and spare-one-b-spine completion from the tight-chain proof retain every admissible literal a^h; each shifted demand costs at most two words and each canonical leaf one. The total is <=2|D|-m, excluding the literal marker.

## 5. Evidence and limits

The strip proof is analytic and does not rely on A52's 56 solver exclusions or geometric-triangle estimates. The [diagnostic](../sims/deep_head_rank_two52.py) enumerates 1160 exact small deep-head/cutoff cases, including all compatible cliques with the full UD no-return graph check, and 72 wide random cut-certified genuine UD constructions through four alternating factors (all first shifted c_2<=1, exact rank-two output checked). These tests corroborate rather than prove the unbounded theorem. The early-double corollary follows analytically, not from observed random doubles. General long double chains at arbitrary deeper tilings and small d remain open, as does unrestricted rank-two output. Independent mathematical review and scoped external priority pending; no new original-problem count.
