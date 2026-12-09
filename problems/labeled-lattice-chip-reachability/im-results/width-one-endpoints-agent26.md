# Exact width-one finite landing intervals and sharp saturation populations

Agent 26, 4 December 2026. A complete analytic follow-up for the width-one strips of the directed square-lattice game of Inagaki–Khovanova–Luo, [arXiv:2611.25137v1](https://arxiv.org/abs/2611.25137), Section 4. The source's eventual minima and sufficiently-large-population interval assertion were recorded in [the earlier proof](comparator-and-asymptotics-agent26.md). The [all-N no-holes theorem](all-finite-intervals-agent26.md) removes its interval size hypothesis. Here the exact finite endpoints and least eventual population are determined when one coordinate equals 1. No numbered original conjecture or verified count increment is claimed; independent review and comprehensive priority assessment are pending.

## 1. Exact formula

Let N distinct ranks start at (0,0), a firing sends its smaller member east and larger north, and R_N(a,b) is the union of possible arriving ranks. For b>=1 define, for 0<=t<=b,

    q_t = floor(N/2^(t+1)),
    P_t = sum_{s=t}^{b-1} q_s (P_b=0),
    U_t(m) = min(floor(m/2^t), P_t),
    W_{N,b}(m) = U_0(m) + sum_{t=1}^{b-1} 2^(t-1) U_t(m).

**Theorem 1.** If W_{N,b}(N)<2^b, then R_N(1,b) is empty. Otherwise put

    M_N(b) = min {m in [1,N]: W_{N,b}(m)>=2^b}.

Then R_N(1,b)=[M_N(b),N-1] intersect Z, and by reflecting directions and reversing labels, R_N(b,1)=[2,N+1-M_N(b)] intersect Z. All statements hold for every N and b>=1. The endpoint algorithm uses O(b) integer arithmetic operations per threshold test and O(b log(N+1)) operations via binary search; this counts arithmetic operations, not bit complexity.

Proof. Call ranks at most m low. Gather all arrivals at every site and fire all possible pairs, preserving any earlier legal witness by completing extra pairings; the total arrivals and pair capacities are deterministic. On axis a=0, row t, there are A_t=floor(N/2^t) arrivals and q_t=floor(A_t/2) pairs. Write x_t for the number of low chips sent east from the axis at row t. At most floor(m/2^t) low chips can arrive on the axis at row t, since each north-moving low needs two lows in its pair. The suffix total u_t=sum_{s=t}^{b-1} x_s cannot exceed these arrivals: each chip exits the axis at most once. Also u_t<=P_t by the east capacity bounds. Hence u_t<=U_t(m).

For the column a=1, put z_t equal to the number of low arrivals from below at (1,t), with z_0=0. Total low arrivals there equal x_t+z_t. For fixed injections x_t, the maximum possible z_{t+1}=floor((x_t+z_t)/2) is simultaneously realizable by pairing low chips among themselves first. The remaining chips can be paired or left over arbitrarily. This maximum is monotone in z_t, so the recurrence gives the exact maximum at row b. Nested floors give

    z_b = floor(2^(-b) sum_{t=0}^{b-1} 2^t x_t).

By telescoping, the weighted sum is u_0+sum_{t=1}^{b-1}2^(t-1)u_t<=W_{N,b}(m).

Every suffix bound is simultaneously attainable, in the sense required to make an arriving rank <=m. Set u_t=U_t(m), and use the smallest u_0 ranks as the tracked low threshold, with all other ranks considered high. For t<b choose east low count x_t=u_t-u_{t+1}, north low count y_t=u_{t+1}, so exactly u_t low arrivals are used at axis row t. To show feasibility, first P_{t+1}<=q_t, since the finite sum floor(q_t/2)+floor(q_t/4)+... is <=q_t. Therefore P_t>=2P_{t+1}; likewise floor(m/2^t)>=2floor(m/2^(t+1)). Taking minima gives u_t>=2u_{t+1}, i.e. x_t>=y_t. If u_{t+1}=P_{t+1}, then x_t<=P_t-P_{t+1}=q_t. Otherwise u_{t+1}=floor(m/2^(t+1))<=q_t, and u_t<=min(floor(m/2^t),2q_t) gives x_t<=q_t: if u_{t+1}<q_t use floor(m/2^t)<=2u_{t+1}+1, and if u_{t+1}=q_t use u_t<=2q_t. Thus 0<=y_t<=x_t<=q_t and x_t+y_t=u_t. Use y_t low-low pairs, x_t-y_t mixed pairs, q_t-x_t high-high pairs, leaving A_t mod 2 high chips. All are available because the total low count is x_t+y_t and the total remaining high count is A_t-u_t. This realizes the desired injections, and the column-1 greedy north pairing realizes the weighted optimum for tracked lows. The actual tracked threshold u_0<=m suffices for rank <=m. No assumption about other columns is needed: they do not influence columns 0 and 1.

A rank <=m may also arrive at (1,b) directly from (0,b) by the east output. This requires m>=2^b (a low north arrival on the axis) and N>=2^(b+1) (an axis firing). Under those conditions P_0>=q_0>=2^b, so W_{N,b}(m)>=2^b already and the other route suffices. Therefore a low arrives iff W>=2^b. Monotonicity in m gives the exact minimum and emptiness criterion.

For any reachable (c,1), c>=1, the minimum rank is 2. Rank 1 can never move north. A positive-capacity path to (c,1) first moves east t times, then north once, then east c-t times. Along the first t steps, the two smallest labels can travel as separate minima to (t,0): its positive firing capacity means N>=2^(t+1), so at every earlier axis site at least two pairs are available. Pair labels 1 and 2 at (t,0), sending 2 north. Along the remaining path pair 2 with any other chip and send it east; rank 1 is still on the axis and can never move north, and every site on the path has a pair. This realizes rank 2. Reversing labels and exchanging east/north shows maximum rank at (1,b) is N-1 whenever reachable. The all-N interval theorem now gives every intervening rank. QED.

## 2. Sharp least population for the eventual interval

Define the integer function

    F(m)=m+sum_{t>=1} 2^(t-1) floor(m/2^t)
        = sum_{j>=0: bit j of m is 1} (j+2)2^(j-1),

where the term j=0 is 1. For b>=1 define m_b=min{m>=1:F(m)>=2^b}. This is the eventual minimum mu(1,b) in the source; it also follows directly from Theorem 1 as N grows (for b>=2, m_b<2^b). The eventual interval is [m_b,N-1].

**Theorem 2.** For every b>=1, the exact least population for R_N(1,b)=[m_b,N-1] as a nonempty interval is

    S_b=2^(1+floor(log_2 m_b)),

the smallest power of 2 strictly exceeding m_b. Equivalently, for N>=S_b both width-one intervals attain their eventual endpoint formulas, and no smaller N attains the nonempty eventual interval.

Proof. The case b=1 follows from Theorem 1: the minimum is 2 when N>=4, and the target is otherwise unreachable. For b>=2, F(2^b-1)=b*2^(b-1)>=2^b, so m=m_b<2^b. Write k=floor(log_2 m), hence k<b. For N=2^(k+1), each t<=k has A_t=2^(k+1-t); because b-t>=k+1-t, the sum P_t=A_t-1>=floor(m/2^t). For t>k, floor(m/2^t)=0. Thus W_{N,b}(m)=F(m)>=2^b. Monotonicity in N proves sufficiency.

Suppose m<=N<2^(k+1). At t=k, A_t=1 and P_t=0, so a term of weight 2^(k-1) is lost from F(m). Here k>=1. Since F(m)-F(m-1)=2^v where v is the exponent of 2 dividing m, minimality implies 0<=F(m)-2^b<2^v. If m is not a power of 2 then v<k, and the single lost term exceeds the possible slack.

If m=2^k, use F(2^k-1)=k2^(k-1), F(2^k)=(k+2)2^(k-1). The threshold condition forces k<2^(b-k+1)<=k+2. The integer on the middle is either k+1 or k+2, and the slack is respectively 2^(k-1) or 0. For b>=2 this power-of-two minimum has k>=2 (F(2)=3<4). But at t=k-1, A_t<=3 so P_t<=1, whereas floor(m/2^t)=2. This loses a further term of weight 2^(k-2), strictly exceeding even the larger possible slack in conjunction with the t=k loss. Thus W<2^b in all cases. For N<m, the rank m cannot be reached and the interval cannot be attained. QED.

This is an exact dyadic threshold, rather than a merely sufficient population bound. Since the earlier fixed-width result gives m_b~2^(b+1)/b, S_b lies in (m_b,2m_b] and is Theta(2^b/b), improving the source's sufficient threshold 2^(b+1) by an unbounded factor of order b. The threshold may exhibit dyadic oscillations, not a constant-ratio limit.

The exact least population just to reach (1,b) is also given by W_{N,b}(N)>=2^b, or equivalently

    sum_{t=0}^{b-1} 2^t floor(N/2^(t+1)) >= 2^b.

Indeed U_t(N)=P_t and telescope. For example b=4 gives m_b=8 and S_b=16; N=12,13,14,15 all reach (1,4) but have minimum rank 10, not 8. This is a genuine distinction between reachability and saturation.

## 3. Evidence and limits

[Exact diagnostic](../sims/width_one_endpoints_agent26.py): 21,440 independent finite-axis pairing-DP comparisons, 496 marked-chip interval comparisons for N<=32, and exact threshold inequalities at b=1..256, all pass. The proof does not depend on these checks. General-width exact endpoints, general saturation thresholds, unrestricted k-ary intervals, and the diagonal deficit limit remain open. This is a new complete width-one theorem within the same follow-up dossier, not an asserted source-numbered open problem or verified original count.
