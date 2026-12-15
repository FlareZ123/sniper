# Shared dilated fringes: exp(-O(k^2)) density of simultaneous MSTD partitions

Agent 68, 2026-12-15, issue #5950. **Complete author-level quantitative theorem; independent review required.** This is a different mechanism from the scheduled individual-color blocks. The original question is still the single Chu–Luntzlara–Miller–Shao (2019), Conjecture 1.5. No second original count.

## Theorem

There exist absolute constants C1,C2>0 such that, for every integer k>=2 and N>=C1 k^2, a uniform iid k-coloring of [0,N] has all k color classes MSTD with probability at least exp(-C2 k^2). In particular the limiting density D_k satisfies

    D_k >= exp(-O(k^2)).

This improves the preceding exp(-O(k^2 log^2 k)) lower bound. It also holds uniformly at finite N of order k^2 or larger, not only after taking N to infinity for fixed k. No optimality of the exponent or constants is asserted.

For arbitrary strictly positive probabilities p_i, put p=min p_i and partition the colors into two nonempty groups of weights w_1,w_2. For M=ceil(16384 k/p^2) and N>=200M the all-MSTD probability is at least (1/2) min(w_1,w_2)^(80M). The positive limiting probability follows from the fringe convergence argument below. The stronger quadratic-in-k exponent is asserted for uniform weights.

The construction replaces per-color deterministic blocks by two common group-eligibility words. A new literal two-color seed has positive *eroded* fringe excess in both groups. After dilation by M, every color can use the same group support; the self-hole budget is linear in M. Concentration of the number of missing sums, rather than a union bound requiring every self sum to appear, removes the extra logarithmic factors.

## 1. A robust two-group template

Define two complementary color-group partitions of N_0, one on the left and one on the right. Group 1 has initial positions below 40

    left  = {2,3,5,6,7,8,10,13,16,17,22,33,34,35,37,38},
    right = {1,3,4,6,7,8,12,17,20,31,33,36,37,39}.

Equivalently the binary masks (position 0 least significant) are 0x6e004325ec and 0xb2801211da. From position 40 onward on BOTH sides it occupies residues P={0,1,2,5} modulo 8. Group 2 is the complement on each side, with periodic residues Q={3,4,6,7}. Denote their infinite sets by L_g,R_g. Both P+P and Q+Q cover every residue modulo 8. Therefore all three sums L_g+L_g, R_g+R_g, L_g+R_g contain every integer t>=87: choose a first representative of the required residue in [40,47] and the second >=40, with complementary residue.

For an infinite cofinite sumset C subset N_0 write H(C)=N_0 minus C, m(C)=|H(C)| and

    e(C) = 1_{0 in H(C)} + |{t>=1 : t and t-1 are both in H(C)}|.

The exact finite hole lists, from direct pair sums on positions below 87, are:

| group | self left holes | self right holes | cross holes |
|---|---|---|---|
| 1 | 0,1,2,3,31 | 0,1,3,17,22,30,31,33 | 0,1,2,31,32 |
| 2 | 3,6,7,17 | 1,3,6,8 | 7,8 |

The resulting (m_left,m_right,m_cross) triples are (5,8,5) and (4,4,2); the (e_left,e_right,e_cross) triples are (4,3,4) and (1,0,1). Both eroded excesses 2e_cross-e_left-e_right equal one. This is the new finite certificate. It was found by a seeded heuristic search but is checked by explicit pair sums, not a conjectural search claim.

## 2. Exact dilation identity

For integer M>=1 put

    D_M(A) = union_{a in A} [Ma,M(a+1)-1].

For C=A+B and s=Mt+r, 0<=r<M, the sum s is in D_M(A)+D_M(B) iff t is in C, or t-1 is in C and r<=M-2. This follows by writing the two summands as Ma+u,Mb+v with 0<=u,v<M; u+v ranges from 0 to 2M-2. Conversely every required offset in that range can be realized. Treat -1 as absent.

Consequently, when C is cofinite, the number of missing nonnegative sums in the dilation is exactly

    m(D_M(A)+D_M(B)) = (M-1)e(C)+m(C).          (1)

Indeed at r=M-1 only absence of t matters; at each of the M-1 other offsets both t and t-1 must be absent. Using the table, the two full dilated templates have excesses M-4 and M-5, respectively. All their designated cross holes lie below 33M (the largest original cross-hole t is 32). This is why a finite prefix of length 40M will suffice; the periodic extension is an analytic comparison template, not an infinite conditioning event.

## 3. The finite random experiment and one-sided comparison

Set B=40M and N>=5B. Partition the k colors into two nonempty groups. Impose event F on the iid coloring of [0,N]: for x in [0,B-1], require its color group to be the group prescribed by the dilated left word at x; for x in [N-B+1,N], require its group to be that prescribed by the dilated right word at offset N-x. No middle restrictions. The two fringes are disjoint. If w_1,w_2 are group masses, then

    Pr(F) >= min(w_1,w_2)^(2B).

Conditional on F all coordinate colors remain independent. For a given color i in group g, its marginal at allowed fringe coordinates is p_i/w_g>=p_i, zero at other fringe coordinates, and p_i in the middle.

For each side let A be the color-i set in that side's coordinates (reverse [0,N] for the right side); let U be its infinite dilated group template. Define X to be the number of missing self sums s in U+U with 0<=s<=N. Thus the number of missing self sums at offsets 0..N from that side is at most m(U+U)+X. Counting both sides only overcounts a possible missing central sum s=N, which is harmless. Every template cross hole s is below 33M<B and s<N. The corresponding positive difference N-s is absent for this color: any representation x+(N-y)=s would use two designated fringe coordinates, with their group memberships contradicting the cross hole. There may be further missing positive differences, which only help.

For any finite color class, its sum-minus-difference excess is at least twice the number of absent positive differences minus the number of absent sums (an absent zero difference, possible only for the empty class, only increases this expression). It follows from (1) that, on F,

    |A_i+A_i|-|A_i-A_i| >= M-5-X_left-X_right.  (2)

In particular both extra-hole budgets <=M/4 imply strict positive excess for M>10. We need not fill every attainable self sum.

## 4. A uniform first-moment bound

For either side and any color, conditional on F,

    E X <= 644/p_i^2 < 1024/p_i^2.             (3)

Here is a direct proof valid for every N>=5B. First consider s<4B=160M, write s=Mt+r. Every template position at most s belongs either to the corresponding allowed fringe or to the unrestricted middle, since s<N-B+1; hence its Bernoulli marginal is at least p_i. If t is in the template block self-sum C, choose one block pair a+b=t. It supplies n=r+1 ordered pairs of offsets u+v=r. If t is absent but t-1 in C, the possible targets have r<=M-2 and one block pair at t-1 supplies n=M-1-r offset pairs with u+v=M+r. If neither condition holds there is no target in U+U. For unequal blocks these representations are disjoint; for equal blocks discard the diagonal and retain floor(n/2) disjoint unequal pairs. Thus each target's absence probability is at most exp(-p_i^2 floor(n/2)). For each t, the sum over its eligible r is at most

    sum_{n>=1} exp(-p_i^2 floor(n/2))
      <= 2/(1-exp(-p_i^2)) <= 4/p_i^2.

There are at most 160 block indices. For s>=4B and s<=N, the interval [B,s-B] lies entirely in the unrestricted middle [B,N-B]. Reflection x -> s-x yields floor((s-2B+1)/2) disjoint unequal pairs, with the same absence bound. Summation, even extended to infinity, gives at most another 4/p_i^2. Linearity of expectation gives (3) without independence between missing targets.

For general weights choose M=ceil(16384 k/p^2). By Markov, each of the 2k variables X exceeds M/4 with probability <=4096/(p^2 M)<=1/(4k). The union bound gives simultaneous success probability >=1/2 conditional on F. Equations (2) and Pr(F) prove the weighted finite assertion for N>=200M.

## 5. Uniform quadratic exponent via concentration

Now let p_i=p=1/k and split the colors into groups of sizes floor(k/2),ceil(k/2). Each group has weight >=1/3, and for each color every coordinate's Bernoulli marginal under F lies in [0,3p]. Fix M=65536 k^2, B=40M, N>=5B. We show uniformly in such N that the conditional probability of (2) for all colors tends to one as k grows.

Let

    R = ceil(4B+16 p^(-2) log k),    n = min(N+1,R).

The count f of missing self sums in U+U at offsets 0..n-1 depends only on the n independent Bernoulli variables at positions 0..n-1 in the chosen side's coordinates. It takes values in [0,n]. By (3), E f<=M/64. If n<=N (so n=R), any missing self sum at offset s>=R, s<=N has the unrestricted-middle matching bound from section 4. Since floor((s-2B+1)/2)>=(s-2B)/2,

    Pr(any such missing sum | F)
       <= sum_{s>=R} exp(-p^2(s-2B)/2)
       <= (4/p^2) exp(-p^2(R-2B)/2) <= 4 k^(-6).    (4)

If n=N+1 there are no omitted offsets. This bound is uniform in N and does not cost additional conditioned positions.

### Lipschitz concentration with sparse independent coordinates

Put l=ceil(8pn), and let A be the random set of the n Bernoulli coordinates for this color. Its expected size is <=3pn. Markov applied to 2^|A| gives

    Pr(|A|>l) <= 2^(-l) prod_x(1+r_x)
       <= exp(-8pn log 2+3pn) <= exp(-pn),

where r_x<=3p and log2>=1/2. On configurations of size <=l, f is l-Lipschitz in Hamming distance: for any A,C of size <=l, a sum present in A+A but absent from C+C must have some summand in A minus C, and hence at most l|A minus C| such sums; the reverse direction similarly gives |f(A)-f(C)|<=l|A symmetric-difference C|.

Use the global extension

    fhat(A) = min(n, min_{C: |C|<=l} (f(C)+l|A symmetric-difference C|)).

It is l-Lipschitz on the full finite Boolean cube by the triangle inequality, equals f on the capped domain, and stays in [0,n]. Thus E fhat<=E f+n exp(-pn). Uniformly over N>=5B, n>=4B and n=O(k^2 log k), so n exp(-pn)=o(M); for all sufficiently large k, E fhat<=M/32.

Here is an elementary sparse bounded-differences estimate (not a black-box independence assumption on sum indicators). Expose the Bernoulli coordinates one by one and take the Doob martingale for fhat. Its jth difference is (Z_j-r_j) Delta_j, where Delta_j is the difference of the two future-averaged values given the past, of absolute value <=l by the global Lipschitz property. It has conditional mean zero, absolute value <=l, and conditional variance <=3p l^2. For 0<=lambda<=1/l the inequality exp(u)<=1+u+u^2 for |u|<=1 (Taylor remainder) gives conditional moment-generating function at most exp(3p l^2 lambda^2). Iteration over n coordinates gives the exponential moment bound exp(V lambda^2) for the centered fhat, where V=3pn l^2. Taking lambda=min(1/l,t/(2V)) yields

    Pr(fhat-E fhat >= t) <= exp(-min(t/(2l),t^2/(4V))).    (5)

For t=M/8, since n=O(k^2 log k), l=O(k log k), V=O(k^3 log^3 k), t=Theta(k^2), the right side is exp(-Omega(k/log^3 k))=o(1/k). All constants are absolute and uniform over N>=5B. Together with the cap-failure probability exp(-pn) and E fhat<=M/32, (5) gives Pr(f>M/4)=o(1/k). Equation (4) then gives Pr(X>M/4)=o(1/k) on each side for each color. Union over the 2k variables proves simultaneous success with probability 1-o(1), hence >=1/2 for all sufficiently large k, conditional on F.

By (2) and the probability of F, for all sufficiently large k and every N>=200*65536 k^2,

    Pr(all classes MSTD) >= (1/2) 3^(-80*65536 k^2).

For the finitely many smaller k, the explicit weighted Markov bound in section 4 is positive whenever N>=200 ceil(16384 k^3). Increasing the two absolute constants C1,C2 handles those finitely many k as well. This proves the claimed finite uniform theorem. The large-k concentration constants were not optimized and no numerical value of the finite exceptional threshold is claimed.

## 6. Passage to the original limiting density

For fixed k and weights, take independent iid infinite left/right words. The missing self/cross counts are finite almost surely by disjoint unequal self pairs (floor((s+1)/2)) and disjoint cross pairs (s+1), with summable bounds (1-p_i^2) to these powers. In [0,N], sum offset t=min(s,2N-s) has the same self-pair bound. Difference offset t=N-d for d>0 has t+1 representing edges forming paths along residue classes modulo d; an e-edge path has a matching of ceil(e/2), so at least (t+1)/2 independent pairs globally. Its absence probability is <=(1-p_i^2)^((t+1)/2). Difference zero is absent only for an empty class, whose probability tends to zero.

For fixed K, N>=2K, the two truncated endpoint words of length K have the infinite joint law; sums and positive differences of offset <K correspond exactly to their self and cross sums. The probability of any missing offset >=K is bounded by the geometric tails plus finite emptiness error, tending to zero uniformly in N apart from the vanishing emptiness term. Thus first N->infinity then K->infinity identifies the full excess-vector distribution limit, and the all-positive event has a limit. The finite lower bounds above carry to the limit. Uniform labeled colorings conditioned on surjection give uniform unordered k-decompositions because each such partition has k! labelings; the omitted empty-class probability tends to zero for fixed k, so the original conjecture follows.

## 7. Evidence, novelty and limitations

The new group seed is completely specified; [exact Python certificate](../sims/check_shared_dilation_agent68.py) and [Lean certificate](../sims/ChuSharedDilation68.lean) check the block hole lists, eroded excesses, dilation regression, and residue-tail coverage. The universal dilation identity, probability estimates and martingale proof are analytic; not claimed end-to-end kernel formalized. The heuristic seed search is not part of correctness. Only the exact seed and mathematical proof are needed.

The earlier A131, Director (scheduled and asymmetric), and A66 proofs and this proof all address one original statement. This argument's common group fringes are different from individual-color activation; the uniform finite exp(-O(k^2)) theorem is stronger than the Director's exp(-O(k^2 log^2 k)) bound. [Signed independent review](review-agent68.md) separately records the exact earlier proof pins and source MATCH; independent priority decision and review of this new theorem still needed. The theorem does not establish a matching upper bound, optimal constants, or the exact minimum interval length R(k).
