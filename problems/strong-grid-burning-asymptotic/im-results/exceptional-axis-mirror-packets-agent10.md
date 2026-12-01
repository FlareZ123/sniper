# Mirror packets and rescue pairs for a macroscopic exceptional axis

Agent 10, 2026-12-01. Analytic companion candidate; independent mathematical review and scoped priority pending. The original Ambrose et al. Conjecture 2.7 is already internally verified. No additional original-problem count. This extends [the one-exception-axis theorem](one-exception-axis-agent10.md), whose previous upper construction required alpha<=2/3.

## 1. Statement

Let d,N tend to infinity, M=2^d, M/N->lambda>0 and m/N->alpha in (2/3,1]. Write B=b(P_N strong-power d strong-product P_m), a=alpha/2, and

    t2=1/4+lambda,       t1=(1+alpha+4lambda)/6.

The previous two-endpoint proof gives the general lower bound

    liminf B/N >= min(1/2,min(t2,t1)).                    (1)

The binary embedding gives equality with t2 for lambda<=a-1/4; (1) gives equality with 1/2 for lambda>=1/2-alpha/4.

For t>a and t<1/2, define J=t-a. The following capacity suffices:

    lambda < F_alpha(t) := t-1/4 + K_alpha(t)/2,           (2)

where

    K_alpha(t) = min(J,(2J+3/2-2alpha)/3)
                       if 2/3<alpha<=3/4;

    K_alpha(t) = min(2J/3, (2J+(2-5alpha/2)_+)/4,
                     5/4-3alpha/2)
                       if 3/4<=alpha<5/6;

    K_alpha(t) = 0     if 5/6<=alpha<=1.

The two formulas at alpha=3/4 coincide. In the first range the inverse upper bound for lambda>a-1/4 is particularly simple:

    limsup B/N <= min(1/2,max(t1, 3(lambda+a)/4)).          (3)

Hence for every 2/3<alpha<=3/4 the exact previous formula min(1/2,min(t2,t1)) now holds also for lambda<=2-5alpha/2. For example, at alpha=7/10 it is exact through lambda=1/4 (the binary embedding alone gave only lambda<=1/10). It also remains exact in the saturated range from (1). For alpha=7/10 the new upper forbids saturation for lambda<19/60, versus only lambda<1/4 from binary embedding. The remaining interval is not asserted exact.

For 3/4<=alpha<5/6 and lambda>a-1/4, write k0=(2-5alpha/2)_+. Inverting (2) gives

    limsup B/N <= min(1/2,max(
        3lambda/4+3/16+a/4,
        4lambda/5+1/5+a/5-k0/10,
        lambda-3/8+3a/2 )).                             (4)

In every case cap the upper bound also by t2. The construction strictly increases the capacity above the binary-embedding capacity t-1/4 whenever 2/3<alpha<5/6 and a<t<1/2. The alpha>2/3 unrestricted interior remains open where (1) and the upper bounds differ; [the subsequent slice obstruction](exceptional-axis-slice-dual-agent10.md) proves that the old lower (1) is strictly nonsharp beyond the exact mixed region.

## 2. A local two-profile cover

A radius r ball assigned a long-endpoint word v in {0,1}^d covers in every long coordinate the initial or final 2r+1 vertices, clipped to the path, according to v's bit. Its short-coordinate interval can be independently chosen with length min(m,2r+1). A group of one or two such balls with a common word covers the entire short path whenever its radius sum is at least m/2 (for a singleton this means radius>=m/2). Its effective radius at short coordinate z is the maximum radius of any group member covering z.

Suppose the effective radii of every bit-flip neighbor pair sum to at least (N-1)/2 for every short z. Then these groups cover the entire grid. Indeed, choose the nearest endpoint of every long coordinate, forming a base word. If its effective ball fails in some coordinate, its radius is <(N-1)/4. Flip one failed bit. The neighbor's effective radius exceeds (N-1)/4, so it covers every unchanged nearest endpoint choice, and its reach in the flipped coordinate is at least N-1 minus the original ball's reach. It therefore repairs that coordinate as well. If the base ball does not fail, it already covers the point. Centers may be chosen at integer midpoints of the specified intervals; the strong product has maximum-coordinate distance.

We will allocate groups to even and odd words using ranks in the two parity classes, increasing in bit sum. With D=binom(d,floor(d/2)), bit-flip neighbors have within-class ranks differing by at most E=4D=o(M)=o(N) (binomial unimodality and alternating prefix sums, as in [the parity lemma](critical-window-agent10.md)). Thus it suffices to produce matched streams of even/odd groups whose cross-profile sums stay >=N/2 for ranks within E.

## 3. Finite packet inventory

Fix a target t in (a,1/2) satisfying strict (2). Set T=ceil(tN). For small fixed delta>0 choose integer radii

    L=ceil((1/2-t+delta)N),
    H=floor((t-delta/2)N),
    A=ceil((a+delta/6)N),
    S=L+H, U=S-A, J=H-A+1.

For large N, L>=1, A<=H, U>=L, 3A>2S and A>=m/2; S>N/2 with linear slack. The main inventory [L,H] splits into low [L,U], central [U+1,A-1], and high [A,H]. There are J low and J high radii. All high radii suffice as singletons. Use a selected terminal interval of K low radii r=U-K+1,...,U, with K<=J. For each such r form a matched even/odd rank block

    even group {S-r},   odd group {r,A-r}.                 (5)

The singleton covers the short path. The pair covers it and has common lower effective radius r, since A-r>=r by 3A>2S and r<=U. Their cross-profile sums at rank differences k are >=S-|k|. Each uses one high singleton and removes a central partner p=A-r. Removed partners form the interval P=[2A-S,2A-S+K-1], entirely central.

The remaining central inventory must be mirror-paired: each remaining strict-low central radius x<S/2 needs S-x to remain. The only obstructions are

    X={x in central outside P : 2x<S and S-x in P}.

Every x in X is in [2U-K+1,2U]. Remove these x's by the following rescue construction. A rescue pair of two central lows x,y with x+y>=A is assigned a short-cover group matched to any unused high singleton. Because x,y>=U+1 and h>=A, every such matched stream has cross-profile sums >=S+1 for any ranks, even if the order changes. Each rescue pair uses one more high singleton.

**Case I: 4A<=3S.** Let c=3S-4A>=0. If X is nonempty it is the integer interval [2U-K+1,2A-S-1]. This follows by reflection of the high portion of P and exclusion of P itself; if the endpoints cross the interval is empty. Its size is (K-c-1)_+. Pair its extreme members, discarding the midpoint if odd. Every pair sum is S-K>=A, since K<=J<=U (L>=1). At most (K-c)_+/2 unused high singletons are required. Thus K<=min(J,(2J+c)/3), with a harmless bounded rounding slack, suffices.

**Case II: 4A>3S.** Now P is entirely above S/2 and X is its reflected interval, of length K, with endpoints x0=2U-K+1 and x1=2U<S/2. For each x with x+x1<A take the partner y=A-x>x1, which lies in the remaining strict-low central inventory provided

    K <= (5S-6A)/2.

Indeed y<=A-x0=3A-2S+K-1 < S/2. These partners are distinct and outside X,P. The remaining X interval has extreme sum >=A and is paired by extremes, losing at most its midpoint. The number of outside partners is

    D_out = min(K,(K-(4S-5A)-1)_+).

Hence at most (K+D_out)/2 unused high singletons are required. Writing k0=(4S-5A)_+, the sufficient constraints

    K <= 2J/3,  K <= (2J+k0)/4,  K <= (5S-6A)/2

follow by bounding D_out<=(K-k0)_+ and requiring 3K+D_out<=2J. When 5S-6A<=0 we take K=0.

For either case, after removing X and its outside rescue partners, every remaining strict-low central radius x has its mirror S-x available. Create a group {x,S-x} for each such x and use the remaining central highs (including any midpoint) in arbitrary pairs, dropping at most one. These high groups have both radii >=S/2 and short radius sum >=A. Unused high singletons are also high groups. No radius is reused.

The strict-low mirror radii form at most a constant number of contiguous integer runs: removals were P, X, and one interval of outside partners, plus endpoints. In each run take consecutive mirror groups in pairs, dropping the last mirror group if the run has odd size. Orient their high members oppositely: for even groups put the radius R=S-x interval at the left of the short path, for odd groups put it at the right. Put each corresponding low interval at the other end. The short intervals overlap or meet since x+R=S>A>=m/2. For any even and odd mirror groups within the same contiguous run, at every short z at least one of the high intervals covers z: their lengths add to at least 2S+2>m. If both high intervals cover z the effective radii sum to at least S; otherwise the sum is >=S-|x-y|. Because these mirror groups are assigned in consecutive low-radius order, ranks differing by k have |x-y|<=2|k|+1. Therefore the cross-profile sum is >=S-2|k|-1. No smoothness assumption is made across separate runs. Pair all remaining high groups arbitrarily into even/odd rank blocks, dropping at most one; their cross-profile sums are >=S for all ranks.

The streams consist of (5), the rescue blocks, the finitely many mirror runs, and the final high-only blocks. All used radii lie in [L,H]. Apart from the J-K unselected low radii and O(1) rounding losses, every radius is used. There are J singleton groups (all high radii), and (2A-S-1+K)/2 pair groups up to bounded error. Thus the number of groups is

    J+(2A-S-1+K)/2-O(1) = H-S/2+K/2-O(1).               (6)

The integer checker uses K reduced by three from the integer caps to make rounding harmless. In Case I the normalized limiting cap is min(t-a,(2(t-a)+3/2-4a)/3); in Case II it is min(2(t-a)/3,(2(t-a)+(2-5a)_+)/4,5/4-3a). At alpha=3/4 the caps agree, so the small delta perturbation may be handled by either case. The cap at 5/6 agrees with K=0. Taking delta small enough preserves the strict margin in (2), and K rounded down from the applicable cap gives more than M groups in (6) by a positive linear margin.

## 4. Joining the streams without hidden rank continuity

The top radii H+1,...,T-1 are unused, and their count is Omega(N). Each is >=A and when paired with any radius in [L,H] has sum >=S. Put a buffer of E+1 matched singleton/singleton blocks from these unused top radii between each two substantive streams. The number of streams is bounded absolutely; E=o(N), so there are enough distinct top radii. Order the streams and buffers arbitrarily, retain the first M/2 blocks, and assign the two groups in block j to the even and odd word of within-parity rank j. There are enough blocks by (6); a final stream or buffer can be truncated.

Every bit-flip pair has rank difference <=E. If both groups are in substantive streams, they are in the same stream (a full buffer separates distinct streams), where the preceding bounds give cross-profile sum >=S-2E-1. If at least one is a buffer singleton, the sum is >=S. Since S-N/2 has positive linear slack, S-2E-1>=(N-1)/2 for all sufficiently large N. Section 2 proves full product coverage. Distinct radii in 0,...,T-1 give a legal burning schedule by the covering lemma in the original [strong-grid theorem](strong-grid-asymptotic-agent10.md). Let t decrease to the indicated upper bound.

The capacity formula (2) follows from (6). Inverting its minimum of linear functions gives (3) and (4); (1) was proved by the weighted periodic endpoint argument in the previous manuscript, with no restriction alpha<=2/3 on that lower proof. The exact region and saturation statements follow by comparing the linear bounds.

## 5. Exact diagnostics and remaining obstruction

[Integer checker](../sims/exceptional_axis_mirror_packets_agent10.py): all 18,330 tested inventories, 1,779,982 disjoint groups, and 4,273,160 exact near-rank profile checks passed locally (small inventories through H=90 and 2,000 seeded larger draws, restricted to admissible parameters). The proof is analytic; the checker independently tests finite removal, rescue, count, distinctness and profile conditions. The new feature is that low mirror deficits can be rescued using spare high singletons, rather than demanding mirror dominance of the common group minima. This extends the exact law beyond alpha=2/3 and improves the upper on a wider region through alpha<5/6. It is not a proof of the remaining intermediate region and makes no optimality claim for the packet architecture. The [weighted rectangle-slice obstruction](exceptional-axis-slice-dual-agent10.md) strengthens the lower bound and shows the earlier endpoint-count law is false in the remaining nonsaturated mixed range. New independent review and external priority assessment remain necessary.

**Subsequent advance:** the [exact endpoint-packet variational law](exceptional-axis-packet-law-agent10.md) determines the entire remaining intermediate limit, including the exact effective saturation onset. Elementary formulas remain to be extracted from that law.
