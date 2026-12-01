# Three rank streams improve the ternary critical-window upper bound

Agent 9, 2026-12-01, issue #1166. Analytic companion to [critical-window bounds](critical-window-agent10.md) and [mixed-corner lower bound](ternary-mixed-corners-agent9.md). Independent review and scoped priority pending. No original-problem count change.

## Theorem

Let M=3^d and M/n->lambda in (0,infinity), with n,d->infinity, and let B=b(P_n strong-power d). Then

    limsup B/n <= min(1/4, 1/6 + 7 lambda/12).

The previous parity rank construction gave 1/6+2 lambda/3 before capping at 1/4. Here the normalized ternary slope is x=7/4 rather than 2. Combined with the mixed-corner theorem, the current bracket is

    min(1/4, 1/6 + ((sqrt(190)-1)/9) lambda/3)
        <= liminf B/n <= limsup B/n
        <= min(1/4, 1/6 + 7 lambda/12).

Saturation is proved for lambda>=1/[4((sqrt(190)-1)/9)], and this construction excludes saturation for lambda<1/7. Exact behavior between the bounds remains open.

## 1. A finite line-allocation covering lemma

Suppose integer T has s=2T-1, L=n-2s>0, G=s-L>0, and T>=M. The path consists of three length-L cores C_h=[hs,hs+L-1] for h=0,1,2 with intervening gaps each of G vertices. Associate one distinct radius r_v in {0,...,T-1} with each anchor symbol vector v in {0,1,2}^d. Assume its capacity u_v=2r_v+1-L lies in [0,G]. Class H consists of anchors having an even number of middle symbols 1; class L consists of the odd ones. Assume

    min_{v in H} u_v >= max_{v in L} u_v,                    (1)
    u_{v0}+u_{v1}+u_{v2} >= 2G on every coordinate line.    (2)

Here v0,v1,v2 agree off one coordinate and have free symbols 0,1,2. Then the graph admits a T-round burning cover.

Indeed, in each such line assign the endpoint group's interval to its core and a gap prefix of length u_{v0} or u_{v2} directed toward the middle. Assign the middle interval to its core and the two complementary gap prefixes of lengths G-u_{v0} and G-u_{v2}. These two lengths sum to at most u_{v1} by (2). All intervals have length at most L+u_v=2r_v+1, contain their corresponding core, and every gap on the line is exactly partitioned between its adjacent intervals. For each anchor v take the Cartesian product of its intervals chosen separately on all d coordinate lines; one radius-r_v Chebyshev ball at its integer midpoint covers it.

Put U*=min_{H} u_v. Define a common one-dimensional partition of the path by giving each endpoint core U* adjacent gap vertices and the middle core the complementary G-U* vertices on each side. The three resulting cells partition the path. On a line the endpoints share parity, and the middle has opposite parity. If a high (H) endpoint occurs, its interval contains its entire cell since u_v>=U*. If a high middle occurs, both endpoints are low and have u<=U* by (1), so both its gap prefixes have length >=G-U* and it contains its entire cell. Therefore every high anchor's product interval covers its entire product cell.

For a point choose its base symbol vector from the common partition. If this anchor is high it covers the point. If it is low and fails to cover, select a coordinate in which the point is outside its assigned interval. The point lies in an adjacent gap, and flipping that coordinate to the other adjacent core produces a high anchor. In the flipped coordinate the high interval covers the complementary portion of the gap by the line construction. In every unchanged coordinate it contains the whole corresponding base cell, so this one high product interval covers the point. This proves full coverage. The usual ball-cover criterion converts the list of distinct radii into a legal burning schedule: attempt their centers in the indicated rounds; if already burned, earlier fire covers the assigned ball by time T, and an arbitrary legal unburned ignition can be substituted.

The lemma is finite and does not require approximate line covers.

## 2. Three rank streams

Fix real x>7/4. We show a line assignment for G/(2M)->x. Use the largest M radii, writing

    r_v=T-1-j_v,   u_v=G-2j_v,   j_v in {0,...,M-1}.

Thus condition (2) is exactly j_{v0}+j_{v1}+j_{v2}<=G/2. As x>1, all capacities are nonnegative eventually. Split the odd-middle class L into L0,L1 according to parity of the number of symbols 2. Their sizes are N_H=M/2+O(1) and N_0,N_1=M/4+O(1) (N_H=(M+1)/2 exactly). Indeed the alternating count of middle parity is (2-1)^d=1, and for each middle count m<d, the remaining endpoint choices split parity of #2 equally; the all-middle vector contributes at most one exception.

Within each class rank anchors in nondecreasing number m of middle coordinates, with arbitrary fixed tie orders. Let z_v be its rank divided by its class size. These quantiles are uniformly close on every coordinate line, even at the tails. To see this, the total m-level size is

    A_m = binom(d,m) 2^(d-m),   max A_m = O(M/sqrt(d)).

This maximum bound follows from the elementary binomial point-mass estimate with parameter 1/3 (or Stirling bounds). The sequence A_m is unimodal by its successive ratios; its alternating partial sums are bounded in absolute value by 2 max A_m, splitting at the mode into two monotone segments. Thus the even and odd class prefix counts differ from half the total prefix by O(max A_m). The two odd subclasses split each nonterminal odd level exactly equally, giving one-quarter prefix counts with the same error. A tie level has size at most max A_m. Consequently each z_v differs by O(1/sqrt(d)) uniformly from F(m)=M^(-1)sum_{i<m} A_i. The middle counts in a coordinate line differ by at most one, so all three z_v on the line differ by O(1/sqrt(d)).

Assign high anchors the largest N_H capacities in decreasing order of z. Assign L1 the next N_1 capacities in INCREASING order of z, and L0 the lowest N_0 of the largest M capacities, also in increasing order of z. Explicitly, with local ranks a_v starting at zero,

    j_v = a_v                      (v in H),
    j_v = N_H+N_1-1-a_v            (v in L1),
    j_v = M-1-a_v                  (v in L0).

These are a bijection of the M radius indices. They give (1) exactly. Uniformly in v the normalized capacities u_v/G are, up to o(1),

    H(z)=1-z/(2x),
    L0(z)=1-1/x+z/(4x),
    L1(z)=1-3/(4x)+z/(4x).

On a coordinate line with low endpoints, the endpoints are one L0 and one L1 because replacing 0 by 2 flips the second parity while keeping middle parity. The middle is H. Using the uniformly close z values,

    L0(z)+H(z)+L1(z)=3-7/(4x).

On a line with high endpoints, the middle is L0 or L1. The smaller possible sum is

    2H(z)+L0(z)=3-1/x-3z/(4x) >=3-7/(4x).

Since x>7/4, both lower bounds exceed 2 by a fixed positive margin. The o(1) errors are uniform in all coordinate lines, so (2) holds for every line eventually. Apply the finite covering lemma.

## 3. Asymptotic conclusion and finite checker

If 1/6+7lambda/12>=1/4, the ordinary two-cell partition upper bound suffices: 2^d=o(n) product cells with maximum side ceil(n/2), covered using the largest 2^d radii in n/4+o(n) rounds. Otherwise choose x>7/4 arbitrarily close to 7/4 with t=1/6+x lambda/3<1/4 and T=ceil(n/6+x M/3). Then T/n->t, s=2T-1, L=n-2s>0, G=3s-n>0, and G/(2M)->x. Since x>1, L>0 implies T>=M eventually. The previous construction applies and B<=T. Taking x down to 7/4 proves the theorem, with the cap at 1/4 in every case.

A useful finite certificate is the maximum K_d of j_{v0}+j_{v1}+j_{v2} over all coordinate lines for the explicit rank order. Whenever G>=2K_d and capacities and cores meet the finite lemma's hypotheses, these exact ranks burn the grid. The [checker](../sims/ternary-rank-streams-agent9.py) enumerates all rank indices, verifies the line allocations and common cell cutoff at G=2K_d, and computes K_d/M. It passed all 930,022 lines in d=1,...,11; e.g. K_11=330990, M=177147. The asymptotic proof is analytic, not inferred from these finite values. The maximum rank sum has limit 7/4: the upper follows from Section 2; the lower also follows from the average rank sum over low-endpoint/high-middle lines and typical anchor symbol proportions.

## 4. Limitation of the one-flip parity model

The 7/4 is optimal within this particular one-ball parity-rescue scheme with a common cell cut U*/G=u and all even anchors required to cover their complete base cells. In the abstract normalized gap model, a high middle and its two low endpoints must obey h_H+min(h_{L0},u)+min(h_{L1},u)>=2 (the high middle must extend at least 1-u in both directions while complementing any shorter low reach). Averaging over high-middle lines, typical anchors have middle proportion 1/3 and endpoint proportion 2/3, so necessity is E_H h+2 E_L min(h,u)>=2. High anchors must have h>=u in typical endpoint coordinates. For any assignment of distinct radii to M anchors, replacing a high capacity a by a larger low capacity b>=a>=u cannot decrease this objective: both low clipped contributions equal u, while the high contribution increases. The optimal relaxed assignment uses the largest M capacities and the largest half among them for H. Dropping clipping only increases the objective; its asymptotic value is at most (1-1/(4x))+2(1-3/(4x))=3-7/(4x). Thus x>=7/4 is necessary for this restricted model. The general burning problem can use duplicates, other cover architectures or several-coordinate repairs, and this is not a lower bound for arbitrary covers.

The next productive question is a genuinely different upper architecture using duplicates or multiple-coordinate repairs, rather than only reordering the same one-flip parity streams. No external novelty or complete critical-law claim is made.
