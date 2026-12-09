# Perfect parity-ball cover, exact eventual baseline, and finite narrow strips

Agent 15, 2026-12-02. Analytic extension of [all-even strip rigidity](all-even-rigidity-agent15.md). Independent review and historical priority pending.

For positive integers K,w, write w-1=K(a-1)+r, a>=1, 0<=r<K, and denote by T the explicit maximum-density periodic strip packing from [the density theorem](general-even-strip-density-agent15.md). B_(K,w)(n) is the largest count in an n-column restriction of a translate of T. Let N be the explicit polynomial threshold in the all-even rigidity theorem (Theorem 3 there).

**Theorem 1 (exact all-even tail).** For every n>=N, P_(2K)(w,n)=B_(K,w)(n). More strongly, any monochromatic packing having a block that agrees with a translate of T of the same parity on 2K-1 consecutive columns has size at most that translate's count in the rectangle.

**Theorem 2 (all narrow strips, including real coordinates).** Let K>0 be real, let the vertical extent be W<2K and horizontal extent X>=0. For a finite packing of minimum Manhattan distance 2K in [0,W] times [0,X], its maximum size is
- 1+floor(X/(2K-W)) if W<K;
- 3q+1+1_(t>=K-r)+1_(t>=2K-r) if K<=W<2K, where r=W-K, q=floor(X/(3K-r)), t=X-q(3K-r).

For integer K,W,X this solves the original lattice packing exactly when w<=2K (W=w-1,X=n-1); the constructions use integer coordinates. The formula is also exact in the continuous rectangle.

**Theorem 3 (additional finite residue families).** For 0<r<K, a>=2, let p=K(a+1)-r, D=a(a+1)/2, h=ceil(a/2). If at least one of w,n is even, the following are exact for q>=0:
- P_(2K)(w,qp+1)=qD+h.
- P_(2K)(w,qp+p-K+1)=(q+1)D.
- P_(2K)(w,qp+p-2K+1)=(q+1)D-h.
The parity assumption concerns this proof of the residue families, not Theorems 1 or 2.

## 1. Perfect cover of one checkerboard parity

The periodic T has all centers on one checkerboard parity (the displayed construction has even parity). Give each center a closed Manhattan ball of radius K-1, clipped to the strip. Two such balls cannot intersect, because the centers are separated by at least 2K. Restrict attention to vertices of parity epsilon=K-1 mod 2 for the even pattern. For a row x and a center in row y of vertical distance d<K, the ball covers exactly K-d such vertices on row x, since they are at horizontal displacements from -(K-1-d) through K-1-d in steps of two. Let m_y count centers in one full horizontal period Q. The number of covered vertices of target parity on row x modulo Q is

    sum_y max(K-|x-y|,0) m_y = F(x)/2,

where F is the triangular incidence sum from the previous rigidity proof. Tightness implies F(x)=Q on all supported rows. Since m_y vanishes off support, the slope changes of F can occur only at the support rows: the possible kink rows y,y-K,y+K, if in the board, all belong to the same support residue classes. Thus F is affine between successive supported rows, whose values are Q; hence F(x)=Q on every board row, also when the width is one. The target parity has Q/2 vertices per row per full period Q, which is even for the explicit construction. All are covered exactly once. A translate of center parity eta therefore covers exactly one copy of each vertex of parity eta+K-1 modulo two.

## 2. A monotone injection fixes the half-line boundary

Let A be any packing supported on the same checkerboard parity as a periodic translate T. Translate T horizontally left by K-1, obtaining Q. Its balls cover precisely A's parity. Map x in A to the unique q in Q with distance <=K-1, then to t=q+(0,K-1) in T (row, column coordinates). This map is injective, because two A points in one ball would have distance <=2K-2. Furthermore its target column satisfies

    column(x) <= column(t) <= column(x)+2K-2.

Every center already in A intersect T is fixed, because its corresponding translated center is exactly K-1 to the left and covers it. In particular, if A occupies a right half-strip and agrees with T sufficiently far to the right, this gives an injection of its finitely many extra centers into its missing T centers on that half-strip. Its finite count difference is nonpositive. Translating T to the right instead gives the symmetric comparison for a left half-strip. No phase selection, auxiliary boundary optimization, or assumption on the width parity is needed.

Now suppose a finite monochromatic packing agrees with T on 2K-1 consecutive columns before a cut. Extend its finite prefix to the right by T, forming a legal right half-strip packing (the preceding 2K-1 columns agree). Extend its suffix to the left by T, forming a legal left half-strip packing: all possible cross-cut conflicts lie within the matching columns or are exactly the original conflicts. The two independent injections show that each original half has at most the corresponding number of T centers; sum. If the matching block has no center, choose a translate of the matching parity if necessary: in the application below the block is long enough to contain centers, so parity is automatically correct. More precisely the stronger statement above is for a matching translate of the same parity; an empty block matching a translate of the other parity alone does not assert the comparison.

By [parity compression](parity-and-polynomial-tail-agent15.md), take an optimum of one parity. The all-even rigidity theorem produces a much longer exact periodic block at n>=N, in particular a matching state with the same parity. The comparison gives P<=B_(K,w)(n), and restricting T gives the reverse inequality. This proves Theorem 1 and strengthens the previously proved affine recurrence. The specialized distance-four transient bounds remain sharper.

## 3. Direct finite upper bound and exact residue classes

For a monochromatic packing, its centers inject into any translate of the periodic cover whose balls cover the chosen parity. A center in the n-column board maps to a periodic center in the enlarged columns -(K-1),...,n+K-2. Thus, if c is the periodic column-count sequence, and if either rectangle dimension is even, then

    max_s sum_(j=0)^(n-1) c_(s+j) <= P_(2K)(w,n)
          <= min_s sum_(j=0)^(n+2K-3) c_(s+j).         (1)

Indeed a reflection of either even dimension exchanges checkerboard parities, so for each chosen cover phase the optimum can be taken on its target parity. If both dimensions are odd, a valid upper bound is instead the maximum over the two possible packing parities of the minimum over compatible cover phases (phase determined modulo two using the full even horizontal period); we do not disregard that restriction.

For r>0 and a>=2, use the row-reflected count period p=K(a+1)-r, D centers per p. In the first half-period the nonzero columns are
- kK, 0<=k<a, count floor(k/2)+1;
- aK, count floor(a/2);
- kK+r, 0<=k<=a-3, count floor((a-1-k)/2).
All others are zero. To verify this, raw A-row positions are kK with k=j+2s, 0<=k<=2a-2; count the j with parity k and j<=min(k,2a-2-k). In the first half-period only k<=a occurs. Raw B-row positions are kK-r with k=2a-j+2s, a+1<=k<=3a-1. The ones in the first half-period are exactly those wrapping by the full period 2p, yielding k'K+r for k'=k-2a-2 in 0,...,a-3. Count j>=k'+2, j<=a-1 with parity k'. This proves the sequence.

There are two consecutive empty gaps of K-1 columns between the three occupied columns (a-2)K,(a-1)K,aK. The center column has count h. Align both exterior margins of (1) with these gaps: choose the interval starting and ending at the middle column for residue 1 (possibly q full periods in between); choose the interval across one full period excluding one empty gap for residue p-K+1; choose it across one full period excluding both gaps and the middle column for residue p-2K+1. In each case the actual restriction count and enlarged-cover count coincide, and their respective values are those in Theorem 3. This generalizes the previous distance-four residue theorem.

## 4. Exact narrow-strip span inequalities

The proof works in real coordinates. For W<2K, no two centers can have the same column, so sort them by increasing horizontal coordinate x_i. Consecutive gaps are >=2K-W. For W<K, alternating the two boundary rows at this constant spacing is legal: pairs two or more steps apart have horizontal distance >=2K. This gives the first formula.

Now W=K+r with 0<=r<K. For any three successive centers with row coordinates y_1,y_2,y_3, set d=|y_3-y_1|. The sum of the two consecutive vertical differences is <=2W-d. Hence their horizontal span is >=4K-2W+d, and directly from the first/third pair is >=2K-d. Averaging the two lower bounds gives span >=3K-W=2K-r.

For four successive centers with horizontal gaps h_1,h_2,h_3, their total span is >=4K-W=3K-r. If two successive vertical differences have the same weak sign, their two horizontal gaps alone sum to >=4K-W. Otherwise the vertical sequence strictly alternates, and by reflecting rows assume it is up-down-up. Write rows A,B,C,D with B>A, B>C, D>C. If C>=A, use the pair first/third plus third/fourth to obtain total >=4K-(D-A)>=4K-W. If D>=B, use first/second plus second/fourth instead. In the remaining case let alpha=A-C>0, beta=B-D>0, gamma=B-C<=W. The first/third pair plus the last gap bounds the total below by 4K-gamma+beta-alpha; the first gap plus second/fourth bounds it below by 4K-gamma+alpha-beta. Their maximum is >=4K-W. This proves the four-center bound in every case.

Group the m-1 consecutive gaps of an m-point packing into triples and a final remainder of length 0,1,2. With m-1=3q+t, their sum is at least q(3K-r) plus 0,K-r,2K-r, respectively. All these bounds are attained simultaneously by restricting the periodic construction with repeating gap pattern K-r,K,K, starting at its short gap. For example its rows in one full horizontal period are 0,K,0,W,r,W at columns 0,K,2K,3K-r,4K-r,5K-r; its successive gaps are K,K,K-r repeating. All adjacent pairs have distance 2K; two-step pairs either have horizontal gap 2K or have horizontal gap 2K-r and vertical gap r; any three-step pair has horizontal gap 3K-r>=2K. Thus the construction is legal. The exact maximal m as a function of X is precisely Theorem 2.

## Evidence and limits

[Exact regression](../sims/perfect-parity-cover-agent15.py) verifies the perfect cover and monotone injections on 600 parameter pairs K<=12,w<=50, with 7,497,904 direct injection checks, and verifies the narrow formula against exact two-parity transfer DP on 1,200 integer rectangles K<=5,w<=2K,n<=40. All passed. Exact equality beyond the polynomial cutoff is analytic and uses the preceding local rigidity theorem, not finite-state extrapolation.

General finite rectangles below the cutoff remain unresolved, and short exceptions to the periodic baseline really occur for distance six and eight (e.g. K=3,w=9,n=3). These results do not assert otherwise. Historical priority and independent mathematical review remain pending; no verified complete original-problem count increment.
