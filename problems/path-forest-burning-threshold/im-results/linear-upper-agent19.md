# An unconditional linear upper bound for path-forest burning thresholds

**Theorem.** For every positive integer n, L_n <= 3364n, and for n>=14, L_n <= 2704n. Consequently L_n=Theta(n). Here L_n is Tan–Teh's least universal minimum path-length threshold for well-burnability. The lower bound M_n+1=12n-O(sqrt(n)) is their Theorem 1.3. We do not prove their sharper conjectured exact threshold.

## 1. Largest-residual reduction

Fix n>=8. Use B=58, or B=52 for n>=14, and set L=Bn. Let the n path lengths A_i>=B^2 n sum to m^2. Then m>=L. Assign the weights 2k-1, in descending order for k=m,...,L+1, to a currently largest residual demand. Residuals stay nonnegative because before step k their sum is k^2, so the maximum is at least k^2/n>=2k-1. Let A'_i be the final residuals, summing to L^2.

Their spread is at most (2B+4)n. Indeed, if the final minimum v equals L^2/n, all residuals are equal. Otherwise a group attaining v must have been reduced, since every original demand was at least L^2/n. At its last subtraction, say at step k>L, its residual became v>=k^2/n-2k+1. As v<L^2/n this implies k<n+sqrt(L^2+n^2-n)<L+2n. At that step every other residual is at most v+2k-1 and can only decrease subsequently. The claimed spread follows.

It remains to partition the first L odd weights into arbitrary nonnegative demands of sum L^2 and this spread.

## 2. Parity and two elementary balancing lemmas

Apply the explicitly constructive parity-prefix lemma in [the comb linear-threshold proof](../../comb-burning-greedy/im-results/linear-threshold-agent19.md), Section 1. If O is the number of odd A'_i, choose q in [O,O+2n-1] congruent to L modulo 2n, so q<=3n-2. The first q odd weights admit a partition with sums b_i of the same parity as A'_i and |b_i-q^2/n|<=4n. Partition the remaining weights into K=(L-q)/(2n) blocks of 2n consecutive weights. In each block, give each group an opposite pair (smallest with largest, etc.); the total common contribution from these blocks is E=(L^2-q^2)/n. Define z_i=(A'_i-b_i-E)/2. These integers sum to zero and their spread is at most (B+6)n.

**Balanced rounding.** Given a zero-sum integer vector z and positive integer d, round each z_i/d down, then round up exactly minus the sum of those floors, choosing the largest remainders. This produces a zero-sum integer vector w and zero-sum residual r=z-dw of spread <=d. In particular spread(w)<=spread(z)/d+1.

**Centered path flow.** A zero-sum integer vector w with P=max(w), N=-min(w) can be ordered with every partial sum s in [-(P+N)/2,(P+N)/2]. Choose a positive remaining entry when 2s<=N-P, otherwise a negative one. Adding such an entry stays inside the interval. If the chosen sign is unavailable, the remaining nonzero entries all have the opposite sign and their sum is -s, so the remaining partial sums move monotonically to zero. Place zeros last. On each edge between consecutive entries, transfer the absolute partial sum from the right to the left when the partial sum is positive, and from left to right otherwise. Net receipts are exactly w and each edge has magnitude <=floor((P+N)/2).

All subsequent transfers are measured in half-weight units, i.e. weight-sum changes divided by two.

## 3. Coarse band: whole-pair exchanges

Round z at scale d=4n. The rounded vector w has integer spread <=(B+6)/4+1, so the centered flow has maximum magnitude D<=8 for B=58, and D<=7 for B=52. Reserve J=D+2 consecutive blocks. The opposite-pair sums in successive blocks differ by 8n. To transfer 4nh units from a donor to a recipient, exchange the donor's whole pair in block b+h with the recipient's whole pair in block b. Process edges in their path order. Only the shared endpoint with the previous edge can have a previously used pair position; the other endpoint is new. There are J-h>=2 choices of b, and at most one is forbidden, so all exchanges are disjoint. The remaining zero-sum residual r has spread <=4n. This uses at most ten blocks (nine for B=52).

## 4. Medium band: low-high cross exchanges

Round r at scale d=n. The rounded vector has spread <=5 and its centered flow has magnitudes at most two. Reserve six new blocks. Assign the groups in their path order to slots 0,n-1,1,n-2,2,n-3,..., so adjacent slot sums are n-1 or n. A group in slot s in block b initially receives the low index q'+2nb+s and the high index q'+2nb+2n-1-s, where q' is the starting index of this band and indices are zero-based.

Split each nonzero edge transfer into one or two unit transfers. To transfer approximately n units, exchange donor's low weight in block b+1 with recipient's high weight in block b. The exact half-weight difference is s_d+s_r+1=n+delta, where delta is 0 or 1. There are five possible values of b. Processing edges in order, at most two choices can be blocked by the previous edge at the shared vertex and at most two more by the first transfer on the present edge. Hence each exchange can use previously untouched weights. Every group is incident to at most one delta=1 edge, so the resulting zero-sum error e has |e_i|<=2. The residual after rounding and subtracting these errors has spread <=n+4.

## 5. Fine band: mixed-gap matching swaps

For the final zero-sum vector the centered flow has maximum magnitude g=floor(n/2)+2<n. Odd and even path edges are two matchings, each with at most h=floor(n/2) edges. Split each matching into batches of at most c=ceil((n-g)/4) edges. A batch fits in one new opposite-pair block. To implement an edge of magnitude a<=g, choose donor slot j and recipient slot j+a and exchange their high weights (net receipt a half-weight units). After k previous pairs of slots have been reserved, at most 4k starts are blocked; there are n-a>=n-g possible starts, and k<c implies 4k<n-g. Thus every batch is realizable. Unused groups receive unused slots. This is the mixed-gap primitive from the comb proof.

Each matching needs at most ceil(h/c)<=6 blocks for n>=8, and at most five for n>=14: for h=4,5,6 the first bound is immediate; for h=7,8,9 we have c>=2; for h>=10, 5c>=5(h-2)/4>=h. Thus the fine band uses at most twelve blocks, or ten for n>=14.

The three bands require at most 10+6+12=28 blocks for B=58, and 9+6+10=25 for B=52 and n>=14. Since q<=3n-2, K=(Bn-q)/(2n) is at least 28 or 25 respectively. Any unused blocks retain their opposite pairs. Every weight is used exactly once and every residual sum is exact.

Combining with the descending assignment proves the square-order path-forest result; for nonsquare total, lengthen one path to the next square and restrict the resulting ball cover. For n<=7, the published exact thresholds are at most 56. This gives L_n<=3364n universally and <=2704n for n>=14.

## 6. Status and reproducibility

This is an analytic all-width construction, not an extrapolation from enumeration. The [checker](../sims/linear.py) uses the already committed parity-prefix and matching primitives and checks all exact sums and unique weights. Local run (seed 19): 1,440 constructed partitions, including arbitrary near-balanced targets, skewed original demands, and n up to 1000; maximum 25 correction blocks used. The constants are deliberately conservative. Tan–Teh's 2023 existence paper (arXiv:2207.13855) explicitly left quantification of the sufficient minimum length open, and their 2024 paper gives the lower threshold and conjecture, not a linear upper bound. Scoped novelty search found no prior general linear upper bound; independent review and further priority checking remain needed. The sharp coefficient 12 and Conjecture 2.7 in general are still open.
